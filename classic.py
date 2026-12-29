"""Conversion locale d'un fichier fourni par le joueur."""
import struct as S, math, hashlib
w=wad.read_bytes()
if hashlib.sha256(w).hexdigest()!='77cd3852b5f7114ec64a07a1b1ef1f734736a13bbd186477c9111a7dd8c55f82':
 raise ValueError("Version WAD non prise en charge. Consulter le README.")
def require(ok,reason):
 if not ok: raise ValueError(reason)
def load(raw,label):
 require(len(raw)>=12,'header')
 kind,n,d=S.unpack_from('<4sII',raw)
 require(kind in (b'IWAD',b'PWAD') and n<=32767 and d>=12 and d+n*16<=len(raw),'directory')
 dr=[]
 for i in range(n):
  off,size,key=S.unpack_from('<II8s',raw,d+16*i)
  require(not size or (off>=12 and off+size<=len(raw)),'bounds')
  dr.append((key.rstrip(b'\0'),off,size))
 pos=next((i for i,e in enumerate(dr) if e[0]==label.encode()),-1)
 require(pos>=0 and pos+10<n,'map')
 data={}
 for j,k in enumerate('THINGS LINEDEFS SIDEDEFS VERTEXES SEGS SSECTORS NODES SECTORS REJECT BLOCKMAP'.split(),1):
  key,o,s=dr[pos+j];require(key==k.encode(),'order '+k)
  data[k]=raw[o:o+s]
 return data
d=load(w,'E1M1')
def rows(n,fmt):return list(S.iter_unpack('<'+fmt,d[n]))
v=rows('VERTEXES','hh');lines=rows('LINEDEFS','7H');sides=rows('SIDEDEFS','hh8s8s8sH');sec=rows('SECTORS','hh8s8shhh')
def name(s):return s.split(b'\0')[0].decode('ascii').upper()
n,off=S.unpack_from('<II',w,4)
idx={}
for i in range(n):
 a,l,b=S.unpack_from('<II8s',w,off+i*16)
 idx[b.rstrip(b'\0').upper()]=(a,l)
def lump(k):
 a,l=idx[k.encode()]
 assert a+l<=len(w)
 return w[a:a+l]
pal=lump('PLAYPAL')
pn=lump('PNAMES')
tx=lump('TEXTURE1')
defs={}
for i in range(S.unpack_from('<I',tx)[0]):
 pos=S.unpack_from('<I',tx,4+i*4)[0]
 key,width,height,m=S.unpack_from('<8s4xHH4xH',tx,pos)
 defs[name(key)]=(width,height,[S.unpack_from('<hhH4x',tx,pos+22+10*j) for j in range(m)])
def wall(k):
 width,height,parts=defs[k]
 assert width&(width-1)==0 and 0<height<=128
 im=bytearray(width*height)
 for ox,oy,num in parts:
  b=lump(name(pn[4+8*num:12+8*num]))
  pw,ph=S.unpack_from('<HH',b)
  for xx in range(pw):
   x=xx+ox
   if x<0 or x>=width:continue
   at=S.unpack_from('<I',b,8+4*xx)[0]
   while b[at]!=255:
    top,ln=b[at:at+2]
    for j in range(ln):
     y=top+j+oy
     if 0<=y<height:im[y*width+x]=b[at+3+j]
    at+=4+ln
 return width,height,im
# Palette de 4 encres opaques sur chacun des 16 bancs FIX.
groups=[(1,1,1),(1.11,1,.85),(1.28,.97,.72),(.85,.96,1.18),(.66,1.15,.66),(.89,1.08,.69),
  (1.69,.67,.40),(1.8,.4,.35),(.19,.36,2.1),(.5,1.13,1.18),(1.26,1.04,.36),(1,.81,1.3),
  (.88,1.04,.99),(1.22,.91,.85),(.8,.85,1.2),(1.4,1.1,.68)]
def rgb(c):
 r,g,b=pal[3*c:3*c+3]
 l=max((r*3+g*6+b)/10,0.44*max(r,g,b))
 if l<8:return 0,0
 q=min(range(16),key=lambda j:sum((v-l*f)**2 for v,f in zip((r,g,b),groups[j])))
 return q,l
colors=[rgb(i) for i in range(256)]
def pixel(c,x,y):
 q,l=colors[c]
 level=min(3,max(0,int((l-6)/58+(.40 if (x+y)%2==0 else .64))))
 return (q<<4)+level
def neo(rgb):
 r,g,b=(max(0,min(31,round(a/8))) for a in rgb)
 return ((r&1)<<14)|((g&1)<<13)|((b&1)<<12)|((r>>1)<<8)|((g>>1)<<4)|(b>>1)
data=bytearray(65536)
def put(o,fmt,*args):S.pack_into('>'+fmt,data,o,*args)
for q,group in enumerate(groups):
 for i,lev in enumerate([10,60,120,190]):
  put(0xb000+q*32+2+i*2,'H',neo([lev*f for f in group]))
for i in range(256):
 a=i*math.pi/128
 put(0xa000+4*i,'hh',round(math.cos(a)*4096),round(math.sin(a)*4096))
for y in range(84):
 put(0xa400+2*y,'H',round(60*256/abs(y-41.5)))
textures={}; flats={}
for k in sorted({name(b) for q in sides for b in q[2:5]}|{'SKY1'}):
 if k=='-':continue
 width,height,img=wall(k)
 ptr=len(data)+0x20000
 textures[k]=(ptr,width-1,height)
 for x in range(width):
  for y in range(128):data.append(pixel(img[(y%height)*width+x],x,y))
for k in sorted({name(b) for q in sec for b in q[2:4]}):
 if k=='F_SKY1':flats[k]=0;continue
 b=lump(k);assert len(b)==4096
 flats[k]=len(data)+0x20000
 data.extend(pixel(c,i&63,i>>6) for i,c in enumerate(b))
# Une fiche par texture.
for i,(k,(a,mask,h)) in enumerate(textures.items(),1):put(0xa600+i*8,'IHH',a,mask,h)
def ti(b):
 k=name(b)
 return 0 if k=='-' else list(textures).index(k)+1
sx,sy,sa,_,_=next(r for r in rows('THINGS','5h') if r[3]==1)
edges=[[] for q in sec]
for lid,(a,b,flags,act,tag,l,r) in enumerate(lines):
 for i,j,ia,ib in [(l,r,a,b),(r,l,b,a)]:
  if i==65535:continue
  xo,yo,up,dn,mid,zone=sides[i]
  other=sides[j][-1] if j!=65535 else 65535
  if other==zone: continue
  x,y=v[ia];xx,yy=v[ib];dx=xx-x;dy=yy-y
  if not dx and not dy:continue
  edges[zone].append((x,y,dx,dy,other,round(math.hypot(dx,dy)),xo,yo,ti(up),ti(dn),ti(mid),flags,lid,act))
def where(x,y):
 for i,elist in enumerate(edges):
  if sum(1 for a,b,dx,dy,*_ in elist if (b>y)!=(b+dy>y) and x<a+dx*(y-b)/dy)%2:return i
 raise ValueError((x,y))
start=where(sx,sy)
where0=0x3000
for i,(f,c,fl,ce,light,special,tag) in enumerate(sec):
 put(0x1000+32*i,'hhIIIHHhH',f,c,flats[name(fl)],flats[name(ce)],0x20000+where0,len(edges[i]),light,special,tag)
 for e in edges[i]:
  put(where0,'hhhhHHhh6H',*e)
  where0+=32
assert where0<=0xa000 and len(data)<=0xe0000
put(0,'IhhHHHHII',0x49523638,sx,sy,round(sa*256/360)&255,start,len(sec),len(lines),textures['SKY1'][0],len(data))
print('start',sx,sy,sa,start,'counts',len(sec),len(lines),sum(map(len,edges)),len(textures),len(flats),'bytes',len(data))
# Arbre spatial des nœuds PC, feuille remplacée par son numéro de secteur.
ss=rows('SSECTORS','HH');segs=rows('SEGS','6H');nodes=rows('NODES','12h2H')
def child(q):
 if q<32768:return q
 seg=segs[ss[q-32768][1]]
 return 32768+sides[lines[seg[3]][5+seg[4]]][-1]
put(24,'H',len(nodes)-1)
for j,r in enumerate(nodes):
 put(0xc000+16*j,'hhhhHH',*r[:4],child(r[12]),child(r[13]))
assert len(nodes)<=1024
# Ressources graphiques issues du WAD fourni. Aucun écran préassemblé.
mapping={2014:'BON1A0',2015:'BON2A0',2035:'BAR1A0',2001:'SHOTA0',2007:'CLIPA0',2011:'STIMA0',2012:'MEDIA0',2018:'ARM1A0',2019:'ARM2A0',2048:'AMMOA0',2049:'SBOXA0',2008:'SHELA0',2028:'COLUA0',48:'ELECA0',35:'CBRAA0'}
def decode_patch(key):
 pic=lump(key)
 width,height,left,top=S.unpack_from('<hhhh',pic)
 assert width<=128 and height<=160
 pix=bytearray([255])*(width*height)
 for x in range(width):
  p=S.unpack_from('<I',pic,8+4*x)[0]
  while pic[p]!=255:
   y,n=pic[p:p+2]
   for j in range(n):
    assert y+j<height
    pix[x*height+y+j]=pixel(pic[p+3+j],x,y+j)
   p+=4+n
 return S.pack('>HHhh',width,height,left,top)+pix

def sprite(key):
 if len(data)&1:data.append(0)
 loc=0x20000+len(data)
 data.extend(decode_patch(key))
 return loc
gfx={k:sprite(v) for k,v in mapping.items() if v.encode() in idx}
items=[]
for x,y,a,k,flags in rows('THINGS','5h'):
 if not flags&2 or flags&16 or k not in gfx:continue
 items.append((x,y,sec[where(x,y)][0],k,gfx[k]))
assert len(items)<120
put(26,'H',len(items))
for j,obj in enumerate(items):put(0xd000+j*16,'hhhHI',*obj)
for j,k in enumerate(['PISGA0','PISGB0','PISFA0','BEXPA0','BEXPC0']):
 put(32+4*j,'I',sprite(k))
print('sprites',len(items),len(gfx),'bytes',len(data))
assert len(data)<0xe0000
put(20,'I',len(data))
