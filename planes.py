"""Adaptation de constantes de projection MC68000. Toute coordonnée est calculée sans texel, carte de visibilité ou position du joueur."""
import struct,sys
from array import array
from collections import Counter

MB=1<<20
p=bytearray(cart[4096:4096+8*MB])
p[::2],p[1::2]=p[1::2],p[::2]
def get(i,f):return struct.unpack_from('>'+f,p,i)
def put(i,f,*vals):struct.pack_into('>'+f,p,i,*vals)
rays=[get((0x21b00 if j<1280 else 0xb000)+4*j,'hh') for j in range(5120)]
assert max(x*x+y*y for x,y in rays)<=5800**2
assert not any(p[0x20b00:0x21000])
sectors=[get(0x21000+32*j,'hhII') for j in range(88)]
assert get(0x28c00,'hhII') in sectors
eyes={v[0]+41 for v in sectors}|{145}
slots=[[[41,42,84]],[[17,42,84]],[[65,42,84]],[[25,42,84]],[[183,0,24],[111,0,18]],[[159,0,27],[87,0,15]],[[31,0,42]],[[55,0,42]],[[47,0,42]],[[39,0,42]],[],[],[]]
fold={5:[(33,43,84),(79,0,33),(169,56,84),(153,58,84),(105,68,84),(49,44,84)],6:[(97,44,84),(57,44,84)]}
p[0x1b800:0x1c800]=bytes(4096)
p[0xbe100:0xbe400]=bytes(768)
seen=set()
for j,items in enumerate(slots):
 if not items:continue
 origin=(j%2)*430080
 terms=[]
 for h,lo,hi in items:
  assert h not in seen and 0<h<256
  assert (42<=lo<hi<=84 if h%8==1 else h%8==7 and 0<=lo<hi<=42)
  i=len(seen);seen.add(h)
  zp=0x1a800+i*84 if i<12 else (0x1de00+(i-12)*84 if i<18 else 0x20b00+(i-18)*84)
  assert zp+84<=0x21000 and -32768<=zp-0x20000<=32767
  ptr=(0x30000 if j==12 else 0x200000+origin)+2*(len(terms)-lo)
  if hi-lo<42:
   ptr|=0x80000000
   put(0x1c000+8*h,'BB',lo,hi)
  put(0x1b800+8*h,'IHH',ptr,((0 if h%8==1 else 4) if j==12 else j//2),(zp-0x20000)&65535)
  ts=[min(32767,(h*round(60*256/abs(y-41.5)))>>6) for y in range(84)]
  p[zp:zp+84]=bytes(min(255,t>>4) for t in ts)
  terms.extend(ts[lo:hi])
 assert len(terms)<=42
 terms.extend([0]*(42-len(terms)))
 out=array('H',((((-((dy*t)>>14))&63)<<7)|(((dx*t)>>14)&63) for dx,dy in rays for t in terms))
 if sys.byteorder=='little':out.byteswap()
 dest=0x30000 if j==12 else MB*(1+j//2)+origin
 p[dest:dest+430080]=out.tobytes()
for b in range(6):
 if b in fold:continue
 cnt=Counter()
 for h in [h for slot in slots[b*2:b*2+2] for h,_,_ in slot]+[h for h,_,_ in slots[12] if (0 if h%8==1 else 4)==b]:
  k=int(h%8!=1)
  cnt.update(r[2+k]&0xffffff for r in sectors if r[2+k] and (r[k]-h if k else r[k]+h) in eyes)
 assert len(cnt)<=23,(b,len(cnt))
 at=0xd2000
 for k,(tex,_) in enumerate(cnt.most_common()):
  idx=(tex-0x9e800)//4096
  assert 0<=idx<24
  copies=2 if k<23-len(cnt) else 1
  base=MB*(b+1)+at
  data=b''.join(bytes(p[t:t+64])*2 for t in range(tex,tex+4096,64))
  p[base:base+8192*copies]=data*copies
  put(0xbe100+128*b+4*idx,'I',((idx+(128 if copies==1 else 0))<<24)+0x200000+at)
  at+=8192*copies
 print('banque',b,len(cnt),'libre',MB-at,flush=True)
 assert at<=MB
for x in range(80):put(0x20e00+2*x,'H',x*368)
canon=[(a%256) for a in range(-96,33,4)]
for a in range(0,256,4):
 mirror=a not in canon
 first=80*canon.index((64-a)%256 if mirror else a)
 put(0x20d00+a,'I',((first+79)*162|0x80000000) if mirror else first*162)
 put(0x20f00+a,'I',((first+79)*368|0x80000000) if mirror else first*368)
 for x in range(80):
  dx,dy=rays[20*a+x]
  ex,ey=rays[20*canon[first//80]+(79-x if mirror else x)]
  if mirror:assert ex-dy in (0,-1) and ey-dx in (0,1),(a,x,ex,ey,dx,dy)
  else:assert (ex,ey)==(dx,dy)
def packed(a,x,t):
 dx,dy=rays[a*20+x]
 u=(dx*t)>>14
 v=-((dy*t)>>14)
 if a in (32,160):return (u&63)+256*(v&63)
 ex,ey=rays[((64-a)%256)*20+79-x]
 du=((ey*t)>>14)-u
 dv=-((ex*t)>>14)-v
 assert 0<=du<=2 and 0<=dv<=2
 # Vérifier le décodage entier avant tout échantillonnage.
 w=(u&63)+(du<<6)+((v&63)<<8)+(dv<<14)
 r=(w&0x3f3f)+((w>>6)&0x0303)
 assert (-r)&63==(-((ey*t)>>14))&63 and (-(r>>8))&63==((ex*t)>>14)&63
 return (u&63)+(du<<6)+((v&63)<<8)+(dv<<14)
for b,items in fold.items():
 assert b==6 or (not slots[2*b] and not slots[2*b+1] and b not in (0,4))
 terms=[]
 for h,lo,hi in items:
  assert h not in seen and 0<h<256 and 0<=lo<hi<=84
  i=len(seen);seen.add(h)
  zp=0x1a800+i*84 if i<12 else (0x1de00+(i-12)*84 if i<18 else 0x20b00+(i-18)*84)
  assert zp+84<=0x20d00
  ts=[min(32767,(h*round(60*256/abs(y-41.5)))>>6) for y in range(84)]
  p[zp:zp+84]=bytes(min(255,t>>4) for t in ts)
  put(0x1c000+8*h,'BBHHH',lo,hi,512+2*(len(terms)-lo)+(32768 if b==6 else 0),5,(zp-0x20000)&65535)
  terms.extend(ts[lo:hi])
 print('pli',b,len(terms),len(seen),flush=True)
 n=81 if b==6 else 184
 assert len(terms)<=n
 terms.extend([0]*(n-len(terms)))
 out=array('H',(packed(a,x,t) for a in canon for x in range(80) for t in terms))
 if sys.byteorder=='little':out.byteswap()
 if b==6:
  assert len(out)*2<=430080
  p[0x30000:0x99000]=out.tobytes().ljust(430080,b'\0')
  continue
 dest=MB*(b+1)
 assert len(out)*2<=0xf0000
 p[dest:dest+MB]=out.tobytes().ljust(MB,b'\0')
 for x in range(64):
  for y in range(64):
   o=(y<<9)+2*x
   put(dest+0xf0000+o,'H',y*64+x)
   put(dest+0xf8000+o,'H',((-x)&63)*64+((-y)&63))
assert len(p)==8*MB
p[::2],p[1::2]=p[1::2],p[::2]
cart[4096:4096+8*MB]=p
