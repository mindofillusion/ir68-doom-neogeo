"""Assemblage local du POC IR68. Python 3.10+ avec bibliothèque standard."""
import argparse,runpy,struct,sys,hashlib,zipfile
from pathlib import Path
from geometry import extend
from axes import axes
from actors import actors

ROOT=Path(__file__).resolve().parent
def readcpu(b):
 q=bytearray(b[4096:4096+1048576])
 q[::2],q[1::2]=q[1::2],q[::2]
 return q
def compile_map(base,data,shotgun):
 cart=bytearray(base)
 assert len(data)==630624
 cart[4096+0x20000:4096+0x20000+len(data):2]=data[1::2]
 cart[4096+0x20001:4096+0x20000+len(data):2]=data[::2]
 extend(cart,data,shotgun)
 return cart

def local(base,wad):
 env=runpy.run_path(str(ROOT/'classic.py'),init_globals={'wad':wad})
 data=env['data']
 # SHOTA0 désigne l'objet au sol. L'arme tenue et la flamme sont deux
 # images indépendantes, avec leurs propres ancrages dans la vue du joueur.
 from geometry import weapon_pixels
 gun,flash=(weapon_pixels(env['decode_patch'](key)) for key in ('SHTGA0','SHTFA0'))
 shotgun=(gun,gun | flash)
 before=readcpu(compile_map(base,data,shotgun))
 p=bytearray(0x20000)+data
 lvl=runpy.run_path(str(ROOT/'level.py'),init_globals={'p':p,'things':env['d']['THINGS']})
 for i,h in [(2,88),(4,72),(26,72),(69,48),(83,48),(85,48)]:
  struct.pack_into('>h',p,0x21002+32*i,h)
 for i,h in [(55,-48),(87,-48),(14,0)]:struct.pack_into('>h',p,0x21000+32*i,h)
 cart=compile_map(base,p[0x20000:],shotgun)
 runpy.run_path(str(ROOT/'links.py'),init_globals={**{k:lvl[k] for k in ('mobs','get','sec','edges')},'q':readcpu(cart),'r19':before,'cart':cart})
 runpy.run_path(str(ROOT/'planes.py'),init_globals={'cart':cart})
 axes(cart)
 kinds=[k for x,y,k,s in lvl['mobs']]
 assert len(kinds)==6 and set(kinds)=={3004,3001}
 frames={}
 for k,prefix in [(3004,'POSS'),(3001,'TROO')]:
  for letter in 'ABCDEF':
   key=prefix+letter+'1'
   addr=env['sprite'](key)-0x20000
   frames[k,letter]=data[addr:]
 actors(cart,kinds,frames)
 return cart

def main():
 ap=argparse.ArgumentParser(description=__doc__)
 ap.add_argument('--wad',type=Path,help="Fichier local compatible, optionnel")
 ap.add_argument('--output',type=Path,required=True,help="Nouvelle cartouche .neo")
 ap.add_argument('--program',type=Path,help="Programme recompilé sans données")
 opts=ap.parse_args()
 if not __debug__:ap.error("Les contrôles Python doivent être actifs")
 if opts.output.exists():ap.error("Le fichier de destination existe déjà")
 if opts.program:base=opts.program.read_bytes()
 else:
  with zipfile.ZipFile(ROOT/'program.zip') as z:base=z.read('Viewer.neo')
 if opts.wad:
  cart=local(base,opts.wad)
 else:
  from arena import arena
  cart=arena(base,compile_map,readcpu)
 assert len(cart)==11800576
 with opts.output.open('xb') as f:f.write(cart)
 print(opts.output.name,hashlib.sha256(cart).hexdigest())
if __name__=='__main__':main()

