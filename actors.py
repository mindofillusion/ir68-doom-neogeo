"""Paquet de poses frontales en colonnes, avec transparence et ancrage par les pieds."""
import struct
def actors(cart,kinds,frames):
 p=bytearray(cart[4096:4096+(8<<20)])
 p[::2],p[1::2]=p[1::2],p[::2]
 # Deux fins de banques laissées par les textures de sol du moteur.
 free=[[1,0xfa000],[0,0xfe000]]
 pointers={}
 for key,data in sorted(frames.items(),key=lambda kv:-len(kv[1])):
  for area in free:
   bank,off=area
   end=off+len(data)
   if end>0x100000:continue
   loc=((bank+1)<<20)+off
   assert not any(p[loc:loc+len(data)])
   p[loc:loc+len(data)]=data
   pointers[key]=(bank<<24)+0x200000+off
   area[1]=(end+1)&~1
   break
  else:raise ValueError("Banques des acteurs saturées")
 for j,kind in enumerate(kinds):
  for phase in range(32):
   letter='F' if phase in (0,1) else 'E' if phase>=29 else 'ABCD'[(phase>>2)&3]
   struct.pack_into('>I',p,0x20400+128*j+4*phase,pointers[kind,letter])
 print("Acteurs",kinds,"poses",len(pointers),"octets disponibles",sum(0x100000-f[1] for f in free))
 p[::2],p[1::2]=p[1::2],p[::2]
 cart[4096:4096+len(p)]=p
