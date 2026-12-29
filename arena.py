"""Galerie 68. Trois salles et six drones, construits sans fichier de jeu."""
from pathlib import Path
import math,struct,runpy
from axes import axes
from actors import actors

def drone(kind,letter):
 w,h=24,48
 data=bytearray(struct.pack('>HHhh',w,h,12,h))
 for x in range(w):
  for y in range(h):
   a=abs(2*x-23)
   t=y-('ABCDAB'.index(letter) if letter in 'ABCD' else 0)
   ink=255
   if 5<=t<=33 and a<=min(21,8+2*(t-5),8+2*(33-t)):
    ink=(kind<<4)+(1 if a>13 else 2)
    if t in (11,23,24):ink=0x31
    if 13<=t<=19 and a<14:ink=0x73 if letter=='F' else 0x02 if a<5 else 0x01
   if 27<t<40 and 7<=a<=12:ink=0x32
   if 35<t<44 and a<6:ink=0x93 if t%2 else 0x21
   if 12<t<32 and a>18:ink=0x02 if t%4 else 0x03
   if letter=='F' and (x==12 or t==16) and abs(t-16)+a<18:ink=3
   data.append(ink)
 return data

def arena(base,compile_map,readcpu):
 data=bytearray(630624)
 def put(i,f,*v):struct.pack_into('>'+f,data,i,*v)
 def neo(r,g,b):
  return (r&1)<<14|(g&1)<<13|(b&1)<<12|(r>>1)<<8|(g>>1)<<4|(b>>1)
 palette=[(30,31,31),(6,26,27),(31,16,5),(12,17,26),(10,28,12),(30,26,9),
          (31,8,7),(31,3,7),(15,12,31),(6,24,31),(30,24,14),(30,12,23),
          (20,16,19),(10,22,25),(19,30,27),(25,18,30)]
 for q,rgb in enumerate(palette):
  for i,l in enumerate([2,10,20,31]):put(0xb002+32*q+2*i,'H',neo(*(c*l//31 for c in rgb)))
 for i in range(256):
  a=i*math.pi/128
  put(0xa000+4*i,'hh',round(math.cos(a)*4096),round(math.sin(a)*4096))
 for y in range(84):put(0xa400+2*y,'H',round(60*256/abs(y-41.5)))
 put(0,'IhhHHHHIIHH',0x49523638,3500,-4740,128,29,88,12,0x50000,len(data),1,0)
 # Huit cartouches et fusil disponible dès le départ de la démo.
 put(52,'HH',8,1)
 # Une seule séparation binaire par jonction.
 for i,(x,r,l) in enumerate([(3072,32768+30,32768+70),(3328,32768+29,0)]):
  put(0xc000+16*i,'hhhhHH',x,0,0,256,r,l)
 rooms=[70,30,29]
 for j in range(88):
  k=rooms.index(j) if j in rooms else 1
  x=2816+256*k
  # Les fiches inactives utilisent les arêtes d'une pièce fermée.
  e=0x3000+128*j
  put(0x1000+32*j,'hhIIIH',0,80,0x9e800,0x9f800,0x20000+e,4)
  for n,(a,b,dx,dy) in enumerate([(x,-4864,0,256),(x,-4608,256,0),(x+256,-4608,0,-256),(x+256,-4864,-256,0)]):
   nxt=-1
   if j in rooms:
    if n==0 and k:nxt=rooms[k-1]
    if n==2 and k<2:nxt=rooms[k+1]
   put(e+32*n,'hhhhhHhh4H',a,b,dx,dy,nxt,256,0,0,0,0,k+1,0)
 for k in range(3):
  put(0xa608+8*k,'IHH',0x30000+8192*k,63,128)
  for u in range(64):
   for y in range(128):
    v=y%64
    light=1+int(4<=u<=59 and 5<=v<=58)
    if u%16==0 or v%16==0:light=0
    if 9<=v<=11 or 53<=v<=55:light=3
    if k==0 and 20<v<44 and abs(u-32-abs(v-32))<=3:light=3
    data[0x10000+k*8192+128*u+y]=([4,2,9][k]<<4)+light
 for j in range(2):
  for x in range(64):
   for y in range(64):
    data[0x7e800+4096*j+y*64+x]=0x30+int(x%32!=0 and y%32!=0)+int(j and x%32<5)
 # Canon et viseur du prototype.
 for i in range(5):
  start=0x93a00+0x1000*i
  put(32+4*i,'I',0x20000+start)
  put(start,'HHhh',64,40,-128,-128)
  for x in range(64):
   for y in range(40):
    a=abs(x-32)
    value=255
    if i<2 and a<8+y//2 and y>6:value=0x31+int(a<9)+int(a<3)
    if i==2 and y<12 and a<12-y:value=0x23
    data[start+8+40*x+y]=value
 from shotgun import poses
 cart=compile_map(base,data,poses())
 q=readcpu(cart)
 def setq(i,f,*v):struct.pack_into('>'+f,q,i,*v)
 for k,j in enumerate(rooms):
  x=2816+256*k
  setq(0x29600+8*j,'hhhh',x,x+256,-4864,-4608)
  for m in rooms:
   q[0x29000+16*j+(m>>3)]|=1<<(m&7)
 q[0x28c00:0x28c20]=q[0x21000:0x21020]
 setq(0x20200,'H',6)
 kinds=[2,4,2,4,2,4]
 for j,(x,y) in enumerate([(3412,-4740),(3340,-4800),(3240,-4688),(3150,-4740),(3020,-4800),(2940,-4700)]):
  setq(0x20202+j*8,'hhhh',x,y,0,kinds[j])
 q[::2],q[1::2]=q[1::2],q[::2]
 cart[4096:4096+len(q)]=q
 runpy.run_path(str(Path(__file__).with_name('planes.py')),init_globals={'cart':cart})
 axes(cart)
 actors(cart,kinds,{(k,l):drone(k,l) for k in set(kinds) for l in 'ABCDEF'})
 return cart
