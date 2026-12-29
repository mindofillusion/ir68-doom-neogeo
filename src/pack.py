from pathlib import Path
import struct
def fixed():
    # Police originale 5 x 7, un index FIX par code ASCII.
    glyphs={
      'A':'0e11111f111111','B':'1e11111e11111e','C':'0f10101010100f','D':'1e11111111111e',
      'E':'1f10101e10101f','F':'1f10101e101010','G':'0f10101711110f','H':'1111111f111111',
      'I':'0e04040404040e','J':'0702020212120c','K':'11121418141211','L':'1010101010101f',
      'M':'111b1515111111','N':'11191513111111','O':'0e11111111110e','P':'1e11111e101010',
      'Q':'0e11111115120d','R':'1e11111e141211','S':'0f10100e01011e','T':'1f040404040404',
      'U':'1111111111110e','V':'111111110a0a04','W':'1111111515150a','X':'11110a040a1111',
      'Y':'11110a04040404','Z':'1f01020408101f','0':'0e11131519110e','1':'040c040404040e',
      '2':'0e11010204081f','3':'1e01010e01011e','4':'02060a121f0202','5':'1f101e0101011e',
      '6':'0e10101e11110e','7':'1f010204080808','8':'0e11110e11110e','9':'0e11110f01010e',
      '/':'01010204081010','+':'0004041f040400','>':'00100804081000','-':'0000001f000000',
      '#':'1f1f1f1f1f1f1f',':':'00040000000400','.':'00000000000c0c'}
    out=bytearray(131072)
    for c,rows in glyphs.items():
        for y,b in enumerate(bytes.fromhex(rows)):
            for x in range(1,6):
                if b&(32>>x):
                    out[ord(c)*32+[16,24,0,8][x//2]+y]|=1<<(4*(x&1))
    return out
s=fixed()
for j in range(32*32,128*32):
 s[j]=0x99+s[j]
if len(Path("start.bin").read_bytes())>4096:raise ValueError("Démarrage trop long")
p=bytearray((Path('start.bin').read_bytes().ljust(4096,b'\0')+Path('rust.bin').read_bytes()).ljust(1048576,b'\0'))
if len(Path('rust.bin').read_bytes())>0xf000:raise ValueError('P1')
for row in range(128):
 height=8*(row%64)+(1 if row<64 else 7)
 for y in range(84):
  t=min(32767,(height*round(60*256/abs(y-41.5)))>>6)
  struct.pack_into('>HH',p,0x10000+336*row+4*y,t,min(255,t>>4))
for z in range(4096):struct.pack_into('>H',p,0x1e000+2*z,z*64//15)
p[::2],p[1::2]=p[1::2],p[::2]
parts=[p,s,Path('mute.bin').read_bytes().ljust(131072,b'\0'),bytes(1048576),b'',bytes(1048576)]
h=bytearray(4096)
struct.pack_into('<4s10I',h,0,b'NEO\1',*map(len,parts),2026,1,0,0x729)
h[44:56]=b'IR68 SECTORS'
h[77:81]=b'IR68'
Path('Viewer.neo').write_bytes(h+b''.join(parts))

