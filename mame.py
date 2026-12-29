"""Emballer une cartouche IR68 R24 au format de liste de logiciels MAME."""

import argparse
import hashlib
import io
from pathlib import Path
import struct
import xml.etree.ElementTree as ET
import zipfile
import zlib

MIB = 1 << 20
HEADER = 4096
SIZES = (8 * MIB, 131072, 131072, MIB, 0, 2 * MIB)
CARTS = {
    "b48bda792dbd1b54ec4ba3bbae22e0e176f227ebb2e2c5abafb6fbdcd66d8e42":
        ("gal68", "Galerie 68 (IR68 R24)"),
    "31458c5ee47e09efed4dc09ced2d81a68744eed7e55cdd2903f3ebdc187b7d23":
        ("ir68e1m1", "IR68 - E1M1 (R24)"),
}


def archive(files, compression):
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w") as out:
        for name, data in files.items():
            entry = zipfile.ZipInfo(name, date_time=(2026, 12, 29, 0, 0, 0))
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            out.writestr(entry, data, compress_type=compression)
    return buf.getvalue()


def package(cart):
    if (len(cart) != HEADER + sum(SIZES) or cart[:4] != b"NEO\x01"
            or struct.unpack_from("<6I", cart, 4) != SIZES):
        raise ValueError("Format ou taille de cartouche incorrects")
    identity = CARTS.get(hashlib.sha256(cart).hexdigest())
    if identity is None:
        raise ValueError("Cette image ne correspond à aucune des deux ROM R24 de référence")
    name, title = identity
    root = ET.Element("softwarelist", name="neogeo", description="Neo Geo - IR68 R24")
    game = ET.SubElement(root, "software", name=name)
    for field, text in (("description", title), ("year", "2026"), ("publisher", "IR68")):
        ET.SubElement(game, field).text = text
    ET.SubElement(game, "sharedfeat", name="compatibility", value="MVS")
    part = ET.SubElement(game, "part", name="cart", interface="neo_cart")
    files = {}

    def add(area, ident, data, offset=0, **flags):
        filename = f"{name}-{ident}.{ident}"
        files[filename] = data
        ET.SubElement(area, "rom", name=filename, size=hex(len(data)), offset=hex(offset),
                      crc=f"{zlib.crc32(data):08x}", sha1=hashlib.sha1(data).hexdigest(),
                      **flags)

    pos = HEADER
    for region, ident, size in zip(
        ("maincpu", "fixed", "audiocpu", "ymsnd:adpcma", "ymsnd:adpcmb", "sprites"),
        ("p", "s1", "m1", "v1", "v2", "c"), SIZES
    ):
        if not size:
            continue
        data = cart[pos:pos + size]
        pos += size
        area = ET.SubElement(part, "dataarea", name=region, size=hex(size))
        if region == "maincpu":
            # La ROM .neo stocke déjà les mots du 68000 dans l'ordre des fichiers P.
            area.attrib.update(width="16", endianness="big")
            for i in range(size // MIB):
                add(area, f"p{i+1}", data[i*MIB:(i+1)*MIB], i*MIB,
                    loadflag="load16_word_swap")
        elif region == "sprites":
            # MAME entrelace à nouveau les deux puces C, octet par octet.
            for i in range(2):
                add(area, f"c{i+1}", data[i::2], i, loadflag="load16_byte")
        else:
            add(area, ident, data)

    ET.indent(root)
    xml = (b'<?xml version="1.0" encoding="UTF-8"?>\n'
           b'<!DOCTYPE softwarelist SYSTEM "softwarelist.dtd">\n'
           + ET.tostring(root, encoding="utf-8") + b"\n")
    return archive({name + ".zip": archive(files, zipfile.ZIP_DEFLATED),
                    "neogeo.xml": xml}, zipfile.ZIP_STORED)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rom", type=Path, help="Fichier .neo de référence")
    parser.add_argument("--output", required=True, type=Path, help="Nouvelle archive ZIP")
    args = parser.parse_args()
    try:
        payload = package(args.rom.read_bytes())
        with args.output.open("xb") as out:
            out.write(payload)
    except (OSError, ValueError) as error:
        parser.error(str(error))
    print(args.output.name, hashlib.sha256(payload).hexdigest())


if __name__ == "__main__":
    main()
