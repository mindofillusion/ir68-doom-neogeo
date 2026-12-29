# Complément de projection des quatre axes, sans lecture de pixels.
from struct import pack_into,unpack_from
def axes(cart):
 p=bytearray(cart[4096:4096+(8<<20)])
 p[::2],p[1::2]=p[1::2],p[::2]
 def put(pos,f,*args):pack_into(">"+f,p,pos,*args)
 def ray(a,x):return unpack_from(">hh",p,(0x21b00 if a<64 else 0xb000)+4*(20*a+x))
 p[0x20280:0x20400]=bytes(0x180)
 assert not any(p[0x28700:0x28c00]+p[0x28c20:0x28d20])
 coeff=[]
 for i,(h,lo,hi) in enumerate([(127,0,20),(73,62,84),(9,44,68),(103,0,30)]):
  t=[min(32767,(h*round(60*256/abs(y-41.5)))>>6) for y in range(84)]
  zp=0x20280+i*84
  p[zp:zp+84]=bytes(min(255,v>>4) for v in t)
  at=0x28c20+(h&248)
  assert not any(p[at:at+8])
  put(at,'HBBhH',h*8,lo,hi,(len(coeff)-lo)*2,zp-0x20000)
  coeff.extend(t[lo:hi])
 assert len(coeff)==96
 for a in range(0,256,64):
  for x in range(80):
   mirror=a in (64,128)
   ca=(64-a)%256 if mirror else a
   cx=79-x if mirror else x
   dx,dy=ray(ca,cx)
   assert ray(a,x)==((dy,dx) if mirror else (dx,dy))
   index=(80 if ca else 0)+cx
   off=512*(index//2)+128+192*(index&1)
   put(0x28700+5*a+x*4,'I',0x2f0000+off)
   if mirror:continue
   pos=0x6f0000+off
   assert not any(p[pos:pos+192])
   for j,t in enumerate(coeff):put(pos+2*j,'H',(((dx*t)>>14)&63)|((-((dy*t)>>14)&63)<<8))
 p[::2],p[1::2]=p[1::2],p[::2]
 cart[4096:4096+len(p)]=p

