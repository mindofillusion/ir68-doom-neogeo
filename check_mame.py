"""Contrôle du paquet publié et des poses locales de la R24."""
import hashlib
import io
import struct
import sys
import xml.etree.ElementTree as ET
import zipfile
import zlib
from pathlib import Path


def check_cart(path):
    rom = path.read_bytes()
    with zipfile.ZipFile(path.with_name(path.stem+"-MAME.zip")) as outer:
        xml = ET.fromstring(outer.read("neogeo.xml"))
        name = xml.find("software").attrib["name"] + ".zip"
        assert set(outer.namelist()) == {"neogeo.xml", name}
        with zipfile.ZipFile(io.BytesIO(outer.read(name))) as cart:
            nodes = xml.findall(".//rom")
            assert len(nodes) == len(cart.infolist()) == 13
            result = bytearray()
            for area in xml.iter("dataarea"):
                buf = bytearray(int(area.attrib["size"], 0))
                for node in area:
                    data = cart.read(node.attrib["name"])
                    assert int(node.attrib["crc"],16) == zlib.crc32(data)
                    assert node.attrib["sha1"] == hashlib.sha1(data).hexdigest()
                    start = int(node.attrib["offset"],0)
                    assert int(node.attrib["size"],0) == len(data)
                    step = 2 if area.attrib["name"] == "sprites" else 1
                    buf[start:start+step*len(data):step] = data
                result.extend(buf)
            assert result == rom[4096:]
    print(name, "13 composants, contenu identique au .neo")
    p = bytearray(rom[4096:4096+1048576])
    p[::2],p[1::2] = p[1::2],p[::2]
    return p


def check_pose(p,table):
    pixels = {}
    for pair in range(0,80,2):
        delta = struct.unpack_from(">H",p,table+pair)[0]
        if not delta:
            continue
        a = 0xbe000 + delta
        assert 0xbe500 <= a < 0xbf800
        while p[a:a+2] != b"\xff\xff":
            off,skip = struct.unpack_from(">HH",p,a)
            x,y = pair+off//128, off%128
            length = 84-skip//2
            assert 0 < length <= 84-y and x-pair < 2
            a += 4
            for i,c in enumerate(p[a:a+length]):
                assert (x,y+i) not in pixels and c!=255
                pixels[x,y+i] = c
            a += length + (length%2)
    for x in range(80):
        y = 84
        while (x,y-1) in pixels:
            y -= 1
        assert p[table+1024+x] == y
    return pixels


if __name__ == "__main__":
    for filename in sys.argv[1:]:
        data = check_cart(Path(filename))
        poses = [check_pose(data,a) for a in (0xbe000,0xbe050,0xbf800,0xbf850)]
        assert all(poses) and len({frozenset(p.items()) for p in poses})==4
        print("Pixels opaques par pose",*[len(p) for p in poses])
