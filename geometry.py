from pathlib import Path
NORMALS19=((128,-32),(-128,96),(248,0),(168,32),(136,64),(-128,-96),(-128,-32),(0,-248),(-64,128),(64,128),(-40,-288),(-608,0),(64,-40),(224,96),(-280,-40),(-64,-136),(-496,0),(-248,-96))
import sys
def weapon_pixels(patch):
 """Convertir une pose 320 × 168 en pixels opaques de la grille 80 × 84."""
 import struct
 w,h,ox,oy=struct.unpack_from('>HHhh',patch)
 if not (4<=w<=128 and 2<=h<=160 and len(patch)>=8+w*h):
  raise ValueError("Pose d’arme invalide")
 left=(-ox)>>2
 top=(-oy)>>1
 du=(w<<8)//(w>>2)
 dv=(h<<8)//(h>>1)
 pixels={}
 for x in range(max(0,left),min(left+(w>>2),80)):
  base=8+(((x-left)*du)>>8)*h
  for y in range(max(0,top),min(84,top+(h>>1))):
   colour=patch[base+(((y-top)*dv)>>8)]
   if colour!=255:pixels[x,y]=colour
 return pixels

def extend(cart,assets,shotgun):
 import struct
 # Chaque milieu de triplet SCB1 laisse les bits 2 et 3 libres.
 # La transparence 255 ne peut apparaître que sur les objets non copiés.
 def clean(b):
  if any(c&12 for c in b):raise ValueError("intensité non canonique")
 clean(assets[0x10000:0x93800])
 pics={struct.unpack_from('>I',assets,i)[0] for i in range(32,52,4)}
 pics.update(struct.unpack_from('>I',assets,0xd008+i*16)[0] for i in range(struct.unpack_from('>H',assets,26)[0]))
 for start in pics:
  a=start-0x20000
  w,h=struct.unpack_from('>HH',assets,a)
  if not (0<w<=128 and 0<h<=128):raise ValueError('dimensions de sprite')
  clean(c for c in assets[a+8:a+8+w*h] if c!=255)
 # Produits scalaires du format Q12. Ni position, ni niveau, ni texel.
 from math import cos,sin,pi
 p=bytearray(cart[4096:4096+0x100000])
 p[::2],p[1::2]=p[1::2],p[::2]
 assert not any(p[0xc400:0x10000]) and not any(p[0x21b00:0x22f00])
 rays=[]
 for a in range(0,256,4):
  x=round(4096*cos(a*pi/128));y=round(4096*sin(a*pi/128))
  assert (x,y)==struct.unpack_from('>hh',assets,0xa000+4*a)
  for k in range(-79*51,80*51,102):
   dx=x+(y*k>>12);dy=y-(x*k>>12)
   struct.pack_into('>hh',p,(0x21b00 if a<64 else 0xb000)+len(rays)*4,dx,dy)
   rays.append((dx,dy))
 assert len(assets)<=0xa0000
 for n in range(128):
  h=(n-64)*8-1
  p[0xc0000+n*2048:0xc0800+n*2048]=bytes([42]+[max(0,min(84,42-int(h*60/z))) for z in range(1,2048)])

 # Masques de troncature de la coordonnée U sur les axes réductibles.
 for n in range(256):
  struct.pack_into('>H',p,0x1da04+2*n,65536-(1<<n.bit_length()))
 for n in range(0,len(rays),80):
  assert all(x*v-y*u<0 for (x,y),(u,v) in zip(rays[n:n+79],rays[n+1:n+80]))
 # Quantification directionnelle indépendante des positions et de la carte.
 # Valeurs en 1/8192 tour. La colonne proposée est vérifiée en Q12.
 from math import atan,atan2
 unit=4096/pi
 angles=[atan((4029-102*i)/4096)*unit for i in range(80)]
 for i in range(257):
  v=round(atan(min(1,(i+0.5)/256))*unit)
  struct.pack_into('>H',p,0x1d800+2*i,v)
 for t in range(-2048,2048):
  i=min(range(80),key=lambda i:abs(angles[i]-t))
  # Au-delà de 5 unités, les marges Q12 et atan ne peuvent
  # plus inverser le signe. Conserver le déterminant près du seuil.
  p[0x1c800+t+2048]=i if abs(angles[i]-t)<=5 else 128+i+int(angles[i]>t)
 # Erreur de la pente < 2,55 unités, arrondi de la table <= 0,5.
 # Contrôler chaque rayon entier, y compris les décalages de la base Q12.
 for j,(x,y) in enumerate(rays):
  i=j%80
  d=(atan2(y,x)*unit-(j//80)*128+4096)%8192-4096
  assert abs(d-angles[i])<1.5
  if i:assert angles[i-1]-angles[i]>15
 bank=bytearray(6*1048576)
 # Produits Q12 rangés par paires, indépendants du WAD et de la pose.
 # Une fenêtre de 42 décalages par rayon peut accueillir plusieurs
 # intervalles. Le moteur vérifie les DEUX bornes avant de les lire.
 # Les lignes non couvertes sont calculées en arithmétique entière.
 slots=[[(41,42,84)],[(49,42,84)],[(57,42,84)],[(25,42,84)],
        [(33,42,84)],[(79,0,30),(175,0,12)],[(31,0,42)],[(191,0,42)],
        [(47,0,42)],[(39,0,42)],[(167,0,18),(95,0,24)],
        [(159,0,27),(87,0,15)],
        [(17,42,84)]]
 from array import array
 iz=0
 for i,slot in enumerate(slots):
  origin=(i%2)*430080
  terms=[]
  for h,lo,hi in slot:
   assert (42<=lo<hi<=84 if h%8==1 else 0<=lo<hi<=42)
   zp=0x1a800+iz*84 if iz<12 else 0x1de00+(iz-12)*84
   iz+=1
   assert zp+84<=0x1ad00 or 0x1de00<=zp<0x1e000-84
   pointer=(0x30000 if i==12 else 0x200000+origin)+2*(len(terms)-lo)
   if len(slot)>1:
    pointer|=0x80000000
    struct.pack_into('>BB',p,0x1c000+8*h,lo,hi)
   struct.pack_into('>IHH',p,0x1b800+8*h,pointer,((0 if h%8==1 else 4) if i==12 else i//2),zp-0x10000)
   ts=[min(32767,(h*round(60*256/abs(y-41.5)))>>6) for y in range(84)]
   p[zp:zp+84]=bytes(min(255,t>>4) for t in ts)
   terms.extend(ts[lo:hi])
  assert len(terms)==42
  out=array('H',((((-((dy*t)>>14))&63)<<7)|(((dx*t)>>14)&63) for dx,dy in rays for t in terms))
  if sys.byteorder=='little':out.byteswap()
  d=(i//2)*1048576+origin
  if i==12:other=out.tobytes()
  else:bank[d:d+430080]=out.tobytes()
 # Les tables par hauteur et les texels d'origine se partagent la fenêtre.
 # Sélectionner les textures effectivement possibles pour chaque hauteur d'œil.
 from collections import Counter
 sectors=[struct.unpack_from('>hhII',p,0x21000+j*32) for j in range(88)]
 eyes={r[0]+41 for r in sectors}
 for b in range(6):
  cnt=Counter()
  for h in (r[0] for slot in slots[b*2:b*2+2] for r in slot):
   c=int(h%8!=1)
   cnt.update(r[2+c] for r in sectors if r[2+c] and (r[c]-h if c else r[c]+h) in eyes)
  if b in (0,4):
   for h,_,_ in slots[12]:
    c=int(h%8!=1)
    if 4*c==b:
     for r in sectors:
      if r[2+c] and (r[c]-h if c else r[c]+h) in eyes:
       assert r[2+c] in cnt
  assert len(cnt)<=23
  cursor=0xd2000
  for k,(tex,_) in enumerate(cnt.most_common()):
   copies=2 if k<23-len(cnt) else 1
   off=b*1048576+cursor
   for y in range(64):
    start=tex-0x20000+64*y
    bank[off+128*y:off+128*y+128]=bytes(assets[start:start+64])*2
   if copies==2:bank[off+8192:off+16384]=bank[off:off+8192]
   idx=(tex-0x9e800)//4096
   struct.pack_into('>I',p,0xbe100+128*b+4*idx,((idx+(128 if copies==1 else 0))<<24)+0x200000+cursor)
   cursor+=8192*copies
  assert cursor<=1048576
 assert len(assets)<=0x9a000
 # L'index de fin de liste sur 16 bits doit rester positif pour ADDA.W.
 assert struct.unpack_from('>H',p,0x2000c)[0]==88
 assert 0x105200+sum(12*struct.unpack_from('>H',p,0x21010+j*32)[0] for j in range(88))<0x108000
 # Toutes les positions accessibles sont à l'intérieur de cette boîte de sommets.
 pts=[struct.unpack_from('>hh',p,e) for j in range(88) for start,cnt in [struct.unpack_from('>IH',p,0x2100c+32*j)] for e in range(start,start+32*cnt,32)]
 # Pour les arêtes axiales, delta brut = 2^14 * distance / rayon.
 # Le point d'impact se trouve dans le rectangle si les signes des deux sommets
 # sont opposés. Vérifier la marge sans racines et sans arithmétique flottante.
 assert all(-768<=x<=3808 and -4864<=y<=-2048 for x,y in pts)
 assert max(u*u+v*v for u,v in rays)<=5800**2
 m=min(u*u+v*v for u,v in rays)
 assert (4576**2+2816**2)*16384**2<30000**2*m
 span=max(max(v)-min(v) for v in zip(*pts))
 bound=max(span,max(max(abs(x),abs(y)) for x,y in rays))
 for j in range(88):
  at=0x21000+j*32
  floor,ceil=struct.unpack_from('>hh',p,at)
  assert floor%8==ceil%8==0
  struct.pack_into('>ii',p,at+20,floor*256,ceil*256)
  struct.pack_into('>I',p,at+28,0x10dd00+j*56)
  first,n=struct.unpack_from('>IH',p,at+12)
  assert 0x21000+88*32<=first<=0x2a000 and first+n*32<=0x2a000
  for e in range(first,first+n*32,32):
   nxt=struct.unpack_from('>h',p,e+8)[0]
   dx,dy,neighbor,length=struct.unpack_from('>hhhH',p,e+4)
   assert -768<=struct.unpack_from('>h',p,e)[0]+dx<=3808 and -4864<=struct.unpack_from('>h',p,e+2)[0]+dy<=-2048
   special=(dx==0 or dy==0) and length==abs(dx or dy) and length and (length//(length&-length))*bound<=65535
   if special:
    assert bound*length<1<<24 and length<=65535
    assert length%(1<<((bound*length)>>16).bit_length())==0
   tag=(78 if dx>0 else 102 if dx<0 else 104 if dy>0 else 76) if special else 0
   struct.pack_into('>H',p,e+26,tag)
   if not tag and (dx,dy) in NORMALS19:
    p[e+26]=2*(1+NORMALS19.index((dx,dy)))
   dst=0x21000+32*nxt if nxt>=0 else 0
   struct.pack_into('>I',p,e+28,dst)
   for k in range(2):
    same=dst and p[at+2*k:at+2*k+2]==p[dst+2*k:dst+2*k+2] and p[at+4+4*k:at+8+4*k]==p[dst+4+4*k:dst+8+4*k]
    # Marquer aussi le besoin de dessiner une contremarche ou un linteau.
    diff=struct.unpack_from('>h',p,dst+2*k)[0]-struct.unpack_from('>h',p,at+2*k)[0] if dst else 0
    p[e+24+k]=int(bool(same)) | (128 if (diff<0 if k else diff>0) else 0)
 for j in range(88):
  for field in [0x21004+j*32,0x21008+j*32]:
   texture=struct.unpack_from('>I',p,field)[0]
   if texture:
    assert 0x9e800<=texture<=0xb2800 and not (texture-0x9e800)%4096
    attr=(texture-0x9e800)//4096
    struct.pack_into('>I',p,field,(attr<<24)+texture)
 for z in range(2048):struct.pack_into('>I',p,0xba000+4*z,0x200000+84*z)
 # Alphabet matériel inchangé. Ni tuile ni combinaison de couleurs générée ici.
 import zipfile
 with zipfile.ZipFile(Path(__file__).with_name("alphabet.zip")) as z:c=z.read("C.bin")
 assert len(c)==2097152
 cart[-1048576:]=c
 struct.pack_into('<I',cart,24,len(c))
 # Pas verticaux exacts et copies cycliques des colonnes des textures.
 w=bytearray(1048576)
 for z in range(2048):
  step=z*64//15
  w[z*84:z*84+84]=bytes((((y-42)*step+(step>>1))>>8)&127 for y in range(84))
 last=2048*84
 for j in range(1,128):
  src,mask,high=struct.unpack_from('>IHH',p,0x2a600+j*8)
  if not src:continue
  assert 0x20000<=src and src+(mask+1)*128<=0x20000+len(assets)
  if j==23:
   assert src==struct.unpack_from('>I',p,0x20010)[0] and mask==255
   continue
  assert last+256*(mask+1)<=len(w)
  struct.pack_into('>I',p,0x1ad00+4*j,0x200000+last)
  for u in range(mask+1):
   col=p[src+128*u:src+128*(u+1)]
   w[last:last+256]=col*2
   last+=256
 # Une seule banque pour les colonnes de murs. L'ancien tableau
 # reste accessible via les descripteurs pour les distances lointaines.
 sky=struct.unpack_from('>I',p,0x20010)[0]
 assert last+32768<=len(w)
 w[last:last+32768]=p[sky:sky+32768]
 struct.pack_into('>I',p,0x20010,0x200000+last)
 for j in range(1,128):
  src=struct.unpack_from('>I',p,0x2a600+j*8)[0]
  if not src:continue
  col=struct.unpack_from('>I',p,0x1ad00+4*j)[0] if j!=23 else 0x200000+last
  assert 0x200000<=col<0x300000
  struct.pack_into('>I',p,0x2a600+j*8,col)
 assert len(other)==430080
 p[0x30000:0x9e800]=other+bytes(0x6e800-len(other))
 # Les ouvertures sont fixes dans ce moteur. Ne garder que les
 # obstacles par secteur. +18 est l'offset de la liste de collisions.
 start_collide=0x99000
 assert start_collide==0x30000+len(other)
 cursor=start_collide
 for j in range(88):
  at=0x21000+j*32
  floor,ceil,_,_,first,n=struct.unpack_from('>hhIIIH',p,at)
  struct.pack_into('>H',p,at+18,cursor-start_collide)
  count_at=cursor;cursor+=2
  for e in range(first,first+32*n,32):
   x,y,dx,dy,adj,length=struct.unpack_from('>hhhhhH',p,e)
   if adj>=0 and not p[e+23]&1:
    f,c=struct.unpack_from('>hh',p,0x21000+32*adj)
    bottom=max(floor,f)
    if bottom-floor<=24 and min(ceil,c)-bottom>=56:continue
   struct.pack_into('>hHhHhhhhi',p,cursor,x+min(dx,0)-15,abs(dx)+30,
       y+min(dy,0)-15,abs(dy)+30,x,y,dx,dy,-16*length)
   cursor+=20
  struct.pack_into('>h',p,count_at,(cursor-count_at-2)//20-1)
 assert cursor<=0x9e800
 assert all(-16300<q<16300 for point in pts for q in point)
 # Paramètres fixes d’ancrage, sans coordonnée de caméra.
 records={}
 for j in range(88):
  at=0x21000+j*32
  floor,ceil,_,_,first,n=struct.unpack_from('>hhIIIH',p,at)
  for e in range(first,first+32*n,32):
   nxt=struct.unpack_from('>I',p,e+28)[0]
   voff,upper,lower,solid,flags=struct.unpack_from('>hHHHH',p,e+14)
   for field,tex in ([(16,upper),(18,lower)] if nxt else [(20,solid)]):
    assert tex<128
    start=struct.unpack_from('>I',p,0x1ad00+4*tex)[0] if tex else 0
    mask,h=struct.unpack_from('>HH',p,0x2a604+8*tex)
    anchor=ceil
    if field==16 and not flags&8:anchor=struct.unpack_from('>h',p,nxt+2)[0]+h
    if field==18 and not flags&16:anchor=struct.unpack_from('>h',p,nxt)[0]
    if field==20 and flags&16:anchor=floor+h
    assert mask<=255
    key=(start,(mask<<8)|127,(anchor+voff)&65535,tex)
    off=records.setdefault(key,len(records)*10)
    assert off+10<=8192
    struct.pack_into('>IHHH',p,0xbc000+off,*key)
    struct.pack_into('>H',p,e+field,off)
   # Champ 16 réservé au linteau, adresse directe de la marche ou du mur plein.
   struct.pack_into('>I',p,e+18,0xbc000+off)
 xs,ys=zip(*pts)
 corners=[(a,b) for a in (min(xs),max(xs)) for b in (min(ys),max(ys))]
 # Une réduction exacte du déterminant reste possible pour toute
 # la surface lorsque les deux composantes admettent le même facteur.
 # L'ancien numéro de voisin est déjà remplacé par le lien à +28.
 for j in range(88):
  first,n=struct.unpack_from('>IH',p,0x2100c+32*j)
  for e in range(first,first+32*n,32):
   x,y,dx,dy=struct.unpack_from('>hhhh',p,e)
   k=0
   if not p[e+27] and dx and dy:
    maximum=max(max(abs(dx*v-dy*u) for u,v in rays),
                max(abs(dx*(y-b)-dy*(x-a)) for a,b in corners))
    k=(maximum>>16).bit_length()
    if (dx|dy)&((1<<k)-1):k=0
   struct.pack_into('>H',p,e+8,k)
 # Une réduction par dénominateur entier, indépendante de la caméra.
 # La hauteur projetée ne peut atteindre les deux zones réservées.
 assert all(abs(q)<6144 for ray in rays for q in ray)
 for f,c,*_ in sectors:
  for eye in eyes:
   for altitude in (f,c):
    addr=0xe0100+256*(altitude-eye)
    assert 0xcc000<=addr and addr+2048<=0xf7000
 lengths=(256,64,32,128,192,96,224,320,160,288,24,16,512,48)
 masks={}
 for i,L in enumerate(lengths):
  pos=0xc0000+6144*i if i<8 else 0xf7000+6144*(i-8)
  masks[L]=pos
  for d in range(6144):
   k=((d*L)>>16).bit_length()
   assert k<=8
   p[pos+d]=(-1<<k)&255
 for j in range(88):
  first,n=struct.unpack_from('>IH',p,0x2100c+32*j)
  for e in range(first,first+32*n,32):
   L=struct.unpack_from('>H',p,e+10)[0]
   if p[e+27] and L in masks:
    struct.pack_into('>I',p,e+8,0x80000000|masks[L])
 # Correspondance entre bloc courant en RAM et fiche immuable.
 assert not any(p[0x2b200:0x2bc00])
 for j in range(88):
  struct.pack_into('>I',p,0x2b200+28*j,0x21000+j*32)
 # Paires d'arêtes du même secteur. La table ne connaît ni pose ni rayon.
 # Le signe du demi-plan établit un ordre strict si l'une des deux
 # intersections est exacte et si l'autre reste au-delà de la marge
 # de réduction, même pour la plus grande distance admise.
 index=0x2d500
 data=0x2dc00
 assert not any(p[index:0x30000])
 def front(e,f):
  if not p[e+27] and not struct.unpack_from('>H',p,e+8)[0]:return False
  x,y,dx,dy=struct.unpack_from('>hhhh',p,e)
  a,b,u,v=struct.unpack_from('>hhhh',p,f)
  k=0 if p[f+27] or struct.unpack_from('>H',p,f+8)[0] else (max(max(abs(u*ry-v*rx) for rx,ry in rays),max(abs(u*(b-q)-v*(a-r)) for r,q in corners))>>16).bit_length()
  # D max / 16384 pour le départage entier, plus deux troncatures.
  gap=(bound*(abs(u)+abs(v))+16383)//16384+3*((1<<k)-1)
  lo=min(u*(b-yy)-v*(a-xx) for xx,yy in ((x,y),(x+dx,y+dy)))
  return lo>gap
 for j in range(88):
  first,n=struct.unpack_from('>IH',p,0x2100c+32*j)
  assert (first&31)==0
  for e in range(first,first+32*n,32):
   row=index+((e-0x23000)>>4)
   assert index<=row<0x2dc00 and data+n<=0x30000
   struct.pack_into('>H',p,row,(data-0x20000)-(first-0x20000)//32)
   for f in range(first,first+32*n,32):
    p[data]=1 if front(e,f) else 255 if front(f,e) else 0
    data+=1
 # Indices de sommets uniquement. Les bornes projetées sont en RAM, par rendu.
 vertices={}
 for j in range(88):
  first,n=struct.unpack_from('>IH',p,0x2100c+32*j)
  for e in range(first,first+32*n,32):
   x,y,dx,dy=struct.unpack_from('>hhhh',p,e)
   a=vertices.setdefault((x,y),len(vertices)*2)
   b=vertices.setdefault((x+dx,y+dy),len(vertices)*2)
   struct.pack_into('>H',p,e+14,a)
   if p[e+24]<128 and p[e+25]<128 and struct.unpack_from('>I',p,e+28)[0]:
    p[e+28]=0x80
   struct.pack_into('>H',p,e+22,b|(p[e+23]&1)|(0x8000 if 1 in p[e+24:e+26] else 0))
 assert len(vertices)<=416
 bank.extend(w)
 assert 0x105200+sum(12*struct.unpack_from('>H',p,0x21010+j*32)[0] for j in range(88))<=0x107100
 # Lien direct aux blocs RAM. Garder le drapeau sans paroi dans
 # l'octet haut de l'adresse, comme pour le lien cartouche.
 for j in range(88):
  first,n=struct.unpack_from('>IH',p,0x2100c+32*j)
  for e in range(first,first+32*n,32):
   nxt=struct.unpack_from('>I',p,e+28)[0]
   if nxt:
    loc=nxt&0xffffff
    assert 0x21000<=loc<0x21b00 and not loc%32
    struct.pack_into('>I',p,e+28,(nxt&0xff000000)|struct.unpack_from('>I',p,loc+28)[0])
 # Un index de segments opaques par paire, sans code SCB ni couleur physique.
 idle,fire,flash=(weapon_pixels(memoryview(p)[struct.unpack_from('>I',p,0x20020+4*i)[0]:])
                  for i in range(3))
 # Deux poses par arme. La seconde table laisse libres les tables de sol.
 arms=(idle,fire | flash,*shotgun)
 assert len(arms)==4 and all(arms)
 assert not any(p[0xbf800:0xbf8a0]) and not any(p[0xbfc00:0xbfca0])
 at=0xbe500
 for i,pixels in enumerate(arms):
  table=(0xbe000 if i<2 else 0xbf800)+80*(i%2)
  for x in range(0,80,2):
   data=bytearray()
   for k in (x,x+1):
    tail=84
    while tail and (k,tail-1) in pixels:tail-=1
    assert tail>0
    p[table+1024+k]=tail
    y=0
    while y<84:
     if (k,y) not in pixels:y+=1;continue
     first=y
     while (k,y) in pixels:y+=1
     data.extend(struct.pack('>HH',128*(k-x)+first,2*(84-y+first)))
     data.extend(pixels[k,t] for t in range(first,y))
     if len(data)%2:data.append(0)
   if data:
    data.extend(bytes((255,255)))
    assert at+len(data)<=0xbf800
    struct.pack_into('>H',p,table+x,at-0xbe000)
    p[at:at+len(data)]=data;at+=len(data)
 # Les objets sont rangés dans les cellules dont le carré élargi peut les toucher.
 count=struct.unpack_from('>H',p,0x2001a)[0]
 assert count<255
 assert 0x100400+28*count<=0x100c00
 assert 0x100c00+2*88+6*sum(struct.unpack_from('>H',p,0x21010+j*32)[0] for j in range(88))<=0x102000
 assert 0x105200+16*(count+1)<0x107100
 p[0x1dc10:0x1dc11+count]=bytes(range(count))+b'\xff'
 assert all(abs(n)<16384 for k in range(count) for n in struct.unpack_from('>hh',p,0x2d000+16*k))
 assert all(abs(n)<16384 for pt in pts for n in pt)
 points=[struct.unpack_from('>hh',p,0x2d000+16*k) for k in range(count)]
 cursor=0x1b200
 for cy in range(-8,8):
  for cx in range(-8,8):
   ids=bytes(k for k,(x,y) in enumerate(points) if abs((x>>10)-cx)<=1 and abs((y>>10)-cy)<=1)+bytes([255])
   assert cursor+len(ids)<=0x1b800
   struct.pack_into('>H',p,0x1b000+2*((cy+8)*16+cx+8),cursor-0x10000)
   p[cursor:cursor+len(ids)]=ids
   cursor+=len(ids)
 p.extend(bank)
 p[::2],p[1::2]=p[1::2],p[::2]
 cart[4096:4096+0x100000]=p
 struct.pack_into('<I',cart,4,len(p))


