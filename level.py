import struct
def get(a,s):return struct.unpack_from('>'+s,p,a)
def put(a,s,*args):struct.pack_into('>'+s,p,a,*args)
def sec(i):return 0x21000+i*32
def bsp(x,y):
 j=get(0x20018,'H')[0]
 while j<32768:
  a,b,u,v,r,l=get(0x2c000+j*16,'hhhhHH')
  j=r if (y-b)*u-(x-a)*v<=0 else l
 return j&32767
edges={}
def init():
 for i in range(88):
  a,n=get(sec(i)+12,'IH')
  edges[i]=list(range(a,a+32*n,32))
init()
mobs=[(x,y,k,bsp(x,y)) for x,y,ang,k,flags in struct.iter_unpack('<5h',things) if flags&2 and not flags&16 and k in (3004,9,3001,3002,3003,3005,3006,58,16,7)]
