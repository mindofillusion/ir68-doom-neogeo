import struct
n=6
assert not any(q[0x20100:0x21000])
assert not any(q[0x28200:0x28700])
struct.pack_into(">H",q,0x20200,n)
for j,(x,y,k,s) in enumerate(mobs):
 struct.pack_into('>hhhh',q,0x20202+j*8,x,y,struct.unpack_from('>h',q,sec(s))[0],k)
doors=(2,4,26,69,83,85)
m=0
for i in doors:
 pts=[get(e,'hh') for e in edges[i]]
 u,v=[(min(r)+max(r))//2 for r in zip(*pts)]
 for j in range(88):
  for e in edges[j]:
   if get(e+8,'h')[0]!=i:continue
   m+=1
   assert m<32
   struct.pack_into(">hh",q,0x20100+4*m,u,v)
   off=0x28200+m*32
   q[off:off+32]=q[e:e+32]
   # Matériau du linteau de la porte fermée issu de la R19.
   start=0xbc000+struct.unpack_from(">H",r19,e+16)[0]
   dst=0x20a00+m*10
   q[dst:dst+10]=r19[start:start+10]
   print(j,i,hex(e),u,v,hex(struct.unpack_from(">I",q,dst)[0]))
   if not any(q[dst:dst+4]):
    q[dst:dst+10]=next(r19[r:r+10] for r in range(0xbc000,0xbdf00,10) if any(r19[r:r+4]))
   struct.pack_into(">I",q,off+18,dst)
   struct.pack_into(">HI",q,off+24,0,struct.unpack_from(">H",q,e+26)[0]<<16)
   q[off+28:off+32]=bytes(4)
   assert not q[e+22]&124
   q[e+22]|=4*m
print('portes',m)
assert not any(q[0x28700:0x29a00])
def read(a,s):return struct.unpack_from('>'+s,q,a)
def write(a,s,*args):struct.pack_into('>'+s,q,a,*args)
# Correspondances entre chambres et bornes des feuilles du BSP.
for i,ls in edges.items():
 xs,ys=zip(*(get(e,'hh') for e in ls))
 write(0x29600+8*i,'hhhh',min(xs),max(xs),min(ys),max(ys))
 f,c=read(sec(i),'hh')
 for e in ls:
  j=get(e+8,'h')[0]
  if j<0 or get(e+22,'H')[0]&1:continue
  t,d=read(sec(j),'hh')
  if (max(t,f)-f<=24 and min(c,d)-max(t,f)>=56) or (i,j)==(87,58):
   q[0x29000+16*i+j//8]|=1<<(j%8)
# Bas du monte-charge dans les tables fixes. L'autre position est reprise
# dans la même carte avant abaissement. Les ports changent avec la hauteur.
dest=0x28c00
q[dest:dest+32]=q[sec(87):sec(87)+32]
write(dest,'h',104)
write(dest+20,'i',104*256)
assert read(sec(58),'hhII')==read(dest,'hhII')
# Retirer la collision avec le côté haut uniquement depuis la cabine.
a=0x99000+read(sec(87)+18,'H')[0]
ls=[q[a+2+b*20:a+2+(b+1)*20] for b in range(read(a,'h')[0]+1)]
keep=[z for z in ls if struct.unpack_from('>hhhh',z,8)!=(3584,-3840,0,-64)]
assert len(keep)+1==len(ls)
write(a,'h',len(keep)-1)
q[a+2:a+2+20*len(keep)]=b''.join(keep)
m=16
for i in [54,58,87]:
 for e in edges[i]:
  j=get(e+8,'h')[0]
  if not (i==87 and j in [54,58] or j==87):continue
  off=0x28200+32*m
  q[off:off+32]=r19[e:e+32]
  desc=0x20a00+10*m
  old=struct.unpack_from('>I',r19,e+18)[0]
  q[desc:desc+10]=r19[old:old+10]
  write(off+18,'I',desc)
  old=0xbc000+struct.unpack_from('>H',r19,e+16)[0]
  d=0x20a00+10*(m+4)
  q[d:d+10]=r19[old:old+10]
  # Les décalages de linteaux sont relatifs à la table 0xbc000.
  if r19[e+25]&128:
   slot=0xbdf00+10*m-160
   assert not any(q[slot:slot+10])
   q[slot:slot+10]=r19[old:old+10]
   write(off+16,'H',slot-0xbc000)
  q[e+22]|=4*m
  m+=1
assert m==20
q[::2],q[1::2]=q[1::2],q[::2]
cart[4096:4096+len(q)]=q
