#![no_std]
#[cfg(feature="standalone")] mod portable;
#[cfg(feature="standalone")] use portable as ir68_2d;
#[cfg(feature="standalone")] use portable as ir68_portal;
// IR68 • lecteur interactif de secteurs PC • 68000, aucune vue précalculée
use core::ptr::{read_volatile as rd,write_volatile as wr};
use ir68_2d::input::Profile;
use ir68_portal::coverage::{cell_16,DepthColumns};
// Les abscisses des rayons sont fournies par ir68_portal et lues
// par le noyau de surface à profondeur constante.
#[no_mangle]
#[unsafe(link_section=".slope17")]
pub static IR68_SLOPES: [i16; 80] =
    match ir68_portal::affine::slopes::<80>(-4029,102) {
        Some(table) => table, None => panic!("pente hors plage"),
    };
#[no_mangle]
pub static IR68_SHIFTS24: [u8; 256] = ir68_portal::determinant::shifts24();
const MASK:i32=0x100300;
const QUEUE:i32=0x100400;
#[inline(always)] unsafe fn out(a:i32,v:i32){wr(a as *mut i32,v)}
#[path="kernels.rs"] mod fixed;
use fixed::ir68_wide;
const BASE:i32=0x20000;
const BUF:i32=0x102000;
const ST:i32=0x100208;
const S:i32=0x21000;
extern "C" {fn ratio(n:i32,d:i32,k:i32)->i32;}
#[inline(always)] unsafe fn h(a:i32)->i32{rd(a as *const u16) as i32}
#[inline(always)] unsafe fn i(a:i32)->i32{rd(a as *const i16) as i32}
#[inline(always)] unsafe fn ptr(a:i32)->i32{rd(a as *const i32)}
#[inline(always)] unsafe fn b(a:i32)->i32{rd(a as *const u8) as i32}
#[inline(always)] unsafe fn put(a:i32,v:i32){wr(a as *mut u16,v as u16)}
#[inline(always)] unsafe fn pix(a:i32,v:i32){wr(a as *mut u8,v as u8)}
#[inline(always)] unsafe fn pet(){pix(0x300001,0)}
#[inline(always)] fn mul(a:i32,b:i32)->i32{ir68_wide(a as i16,b as i16)}
#[inline(always)] unsafe fn sector(n:i32)->i32{S+(n<<5)}
#[inline(always)] unsafe fn start(){
 put(ST+2,i(BASE+4));put(ST+4,i(BASE+6));put(ST+6,h(BASE+8));put(ST+8,h(BASE+10));
}
// Charger 16 groupes de quatre teintes. Le changement est validé au prochain
// échange de pages. Appel depuis le fil du jeu avant le rendu, une fois la page
// précédente présentée. Le format source contient 16 mots par palette.
#[inline(never)]
#[no_mangle]
pub unsafe extern "C" fn ir68_stage_palette(base:i32) {
 while h(ST+114)!=0 {pet()}
 let mut i=0;
 while i<16 {
    let src=base+(i<<5)+2;
    let dst=0x104e00+(i<<3);
    put(dst,h(src)); put(dst+2,h(src+2));
    put(dst+4,h(src+4)); put(dst+6,h(src+6));
    i+=1;
 }
 put(ST+118,1);
}
#[no_mangle]
pub unsafe extern "C" fn ir68_init(){
 if ptr(BASE)!=0x49523638 {put(ST,0xbad);return}
 ir68_stage_palette(0x2b000);

 put(0x401ffe,0);put(ST+116,0);put(ST,0x6844);start();objects_reset();
}
extern "C" {
 fn render6(rays:i32);
 fn clear_columns();
 fn filter11(list:i32, cx:i32, cy:i32, x:i32, y:i32)->i32;
 fn publish();
}
// Déplacement indépendant sur les deux axes. Ouvertures gérées dans walk.
extern "C" { fn walk(x:i32, y:i32); }
static PROFILE:Profile=Profile::preset(0);
#[no_mangle]
pub unsafe extern "C" fn ir68_frame(){
 if h(ST)!=0x6844{return}
 let pad=!b(0x300000);
 let key=PROFILE.remap(pad&63)&63;
 let lateral=pad&64!=0 && key&12!=0;
 // La dernière page reste présentée jusqu'à la reprise manuelle.
 if h(FIN)!=0 && key&32==0 {return}
 if h(SPAWN)==0 && h(ST+116)!=0 && key==0 && h(ST+32)==0 && (h(ST+118)==0 || h(ST+114)!=0){return}
 let now=h(0x100200);
 put(ST+12,key);put(ST+22,0);
 if key&32!=0{start();objects_reset()}
 let switch=pad&128;
 if switch!=0 && h(BUTTON)==0 && h(GOT)!=0 {put(MODE,h(MODE)^1)}
 put(BUTTON,switch);
 if h(FLASH)>0 {put(FLASH,h(FLASH)-1)}
 let angle=(h(ST+6)+if lateral{0}else if key&4!=0{4}else if key&8!=0{-4}else{0})&255;
 put(ST+6,angle);
 let cx=i(0x2a000+(angle<<2));let cy=i(0x2a002+(angle<<2));
 if key&3!=0{
    let step=if key&1!=0{15}else{-15};
    walk(i(ST+2)+((mul(step,cx)+2048)>>12),i(ST+4));
    walk(i(ST+2),i(ST+4)+((mul(step,cy)+2048)>>12));
 }
 if lateral {
    let step=if key&8!=0{15}else{-15};
    walk(i(ST+2)+((mul(step,cy)+2048)>>12),i(ST+4));
    walk(i(ST+2),i(ST+4)-((mul(step,cx)+2048)>>12));
 }
 wr((ST+44) as *mut i32,0x105200);
 put(ST+14,1);
 let rays=0xb000+mul(angle,80);
 put(ST+60,(((-i(ST+4))&63)<<7)|(i(ST+2)&63));
 clear_columns();
 let end=objects(cx,cy,key);let end=guards(end,cx,cy,h(ST+32)!=0);
 render6(rays);
 compose(end);
 if h(HP)==0 {put(FIN,2)}
 else if h(ACT+70)!=0 {put(FIN,1)}
 put(ST+14,2);publish();put(ST+14,0);
 put(ST+18,h(0x100200)-now);
 put(ST+116,1);put(ST+10,h(ST+10)+1);
}

// Profondeur par échantillon, pas de quatre unités de carte.
const ZBUF:i32=0x108800;
const STATE:i32=0x105100;
#[inline(never)]
unsafe fn objects_reset(){
 let mut j=0;
 while j<h(BASE+26){pix(STATE+j,0);j+=1}
 let mut q=0;while q<96{out(ACT+q,0);q+=4} put(HP,100);put(ST+28,50);put(ST+30,0);put(ST+32,0);put(ST+34,0);put(ST+36,0);
 // Inventaire de départ du niveau, deux mots consécutifs SHELL et GOT.
 out(SHELL,ptr(BASE+52));
}
extern "C" {
 fn keyed13(src:i32,dst:i32,stride:i32,nx:i32,ny:i32,dep:i32,u:i32,v:i32,du:i32,dv:i32);
}
#[inline(never)]
unsafe fn sprite(src:i32,left:i32,top:i32,z:i32,w:i32,height:i32){
 let x=left.max(0);let stop=(left+w).min(80);
 let first=top.max(0);let end=(top+height).min(84);
 if x>=stop || first>=end{return}
 let stride=h(src+2);
 let du=ratio(h(src),w,256);let dv=ratio(stride,height,256);
 let u=mul(x-left,du);
 let v0=mul(first-top,dv);
 let dep=(z>>2).min(255);
 keyed13(src+8,BUF+(x<<7)+first,stride,stop-x,end-first,dep,u,v0,du,dv);
}
#[inline(never)]
unsafe fn nearby(cx:i32,cy:i32)->i32{
 // La grille contient exclusivement des indices d'objets, dans l'ordre initial.
 let px=i(ST+2);let py=i(ST+4);
 let list=match cell_16(px,py) {
  Some(cell)=>0x10000+h(0x1b000+((cell as i32)<<1)),
  None=>0x1dc10,
 };
 // La liste de secteurs n'est pas encore remplie. Ce même espace est libre.
 filter11(list,cx,cy,px,py)
}
#[inline(always)]
unsafe fn add_item(addr:i32,amount:i32,cap:i32)->bool{
 let old=h(addr);
 if old>=cap{return false}
 put(addr,(old+amount).min(cap));true
}
#[inline(never)]
unsafe fn collect(kind:i32)->bool{
 match kind {
   2014=>add_item(HP,1,200),
   2015=>add_item(SHIELD,1,200),
   2011=>add_item(HP,10,100),
   2012=>add_item(HP,25,100),
   2018=>add_item(SHIELD,100,100),
   2019=>add_item(SHIELD,200,200),
   2007=>add_item(ST+28,10,200),
   2048=>add_item(ST+28,50,200),
   2008=>add_item(SHELL,4,50),
   2049=>add_item(SHELL,20,50),
   2001=>{put(GOT,1);add_item(SHELL,8,50);true},
   _=>false,
 }
}
#[inline(never)]
unsafe fn pick(a:i32,kind:i32,delta:i32)->bool{
 if delta<16 || delta>65 || kind==2035 || kind==2028 || kind==48 || kind==35{return false}
 if !collect(kind){return false}
 pix(a,1);put(ST+30,h(ST+30)+1);
 true
}
#[inline(never)]
unsafe fn objects(cx:i32,cy:i32,key:i32)->i32{
 let mut next=QUEUE;
 let mask=&mut *(MASK as *mut DepthColumns<80>);
 let eye=i(sector(h(ST+8)))+41;
 let mut base=nearby(cx,cy);
 let fire=key&16!=0 && h(ST+32)==0;
 if fire {
   mask.include(40,41);
   let gun=h(MODE);
   let ammo=if gun!=0{SHELL}else{ST+28};
   let stock=h(ammo);
   if stock>0{put(ammo,stock-1);put(POWER,gun+1)}else{put(POWER,0)}
   put(ST+32,1)
 }else{put(ST+32,0)}
 loop{

   let index=ptr(base);
   if index<0{break}
   let z=ptr(base+8);let side=ptr(base+12);
   let a=STATE+index;let state=b(a);
   let thing=0x2d000+(index<<4);
   let meta=ptr(thing+4);
   let kind=meta&65535;
   let delta=eye-(meta>>16);
   // Garder le test juste avant la branche. LLVM 19 ne sait pas
   // sauvegarder le CCR au milieu des autres lectures volatiles.
   let close=ptr(base+4)!=0;
   base+=16;
   if close && pick(a,kind,delta){continue}
   if close && (z<8 || z>1023){continue}
   if close && side.abs()>z+60{continue}
   let mut pic=ptr(thing+8);
   if state>1{
     pic=ptr(BASE+if state==2{44}else{48});
     pix(a,if state==2{3}else{1});
   }
   let w=ratio(h(pic),z,40).max(1);let ht=ratio(h(pic+2),z,60).max(1);
   let left=40+scale(side-i(pic+4),z,40);
   let top=42+scale(delta-i(pic+6),z,60);
   let check=fire && state==0 && kind==2035 && side.abs()<=12;
   if check || (left<80 && left+w>0 && top<84 && top+ht>0){
     mask.include(left,left+w);
     out(next,pic);out(next+4,left);out(next+8,top);out(next+12,z);
     out(next+16,w);out(next+20,ht);out(next+24,if check{index}else{255});
     next+=28;
   }
 }
 next
}
#[inline(never)]
unsafe fn compose(end:i32){
 let mut next=QUEUE;
 let mut target=255;let mut near=1024;
 while next<end{
    let z=ptr(next+12);
    let id=ptr(next+24);
    if id!=255 && (id<192 || attack(next,id,z)) && z<near
       && (h(POWER)!=0 || z<=72) && ((z>>2)<=b(ZBUF+(40<<7)+42)){
        target=id;near=z
    }
    let src=ptr(next);
    if id>=192 && id<198 {put(0x2ffff0,src>>24)}
    sprite(src&0xffffff,ptr(next+4),ptr(next+8),z,ptr(next+16),ptr(next+20));
    next+=28;
 }
 if target!=255{hurt(target)}
 // Les segments opaques de l’arme sont appliqués par paire avant émission.
}
#[inline(never)]
unsafe fn scale(v:i32,z:i32,k:i32)->i32{
 let d=ratio(v.abs(),z,k);
 if v<0{-d}else{d}
}


// E1M1. Six adversaires sur les positions du niveau.
// Etat individuel, tir instantané, protection par profondeur et retour de tir.
const ACT:i32=0x104900;
const HP:i32=ACT+74;
const SHIELD:i32=ACT+76;
const FIN:i32=ACT+78;
const KILLS:i32=ACT+80;
const SHELL:i32=ACT+82;
const GOT:i32=ACT+84;
const MODE:i32=ACT+86;
const BUTTON:i32=ACT+88;
const FLASH:i32=ACT+90;
const POWER:i32=ACT+92;
const SPAWN:i32=0x20200;
#[inline(never)]
#[unsafe(link_section=".kernels")]
unsafe fn guards(mut next:i32,cx:i32,cy:i32,_fire:bool)->i32{
 let count=h(SPAWN).min(6);
 let px=i(ST+2);let py=i(ST+4);let mut j=0;
 let mask=&mut *(MASK as *mut DepthColumns<80>);
 let eye=i(sector(h(ST+8)))+41;

 let mut seen=0;
 while j<count{
  let a=ACT+(j<<3);let base=SPAWN+2+(j<<3);
  let id=192+j;
  j+=1;
  let mut dx=i(base)-px;let dy=i(base+2)-py;
  if dx.abs()>1023 || dy.abs()>1023 || h(a)>=2 {continue}
  let phase=h(a+2)+1;
  put(a+2,phase);
  let mut patrol=i(a+4);
  patrol+=1-((phase&16)>>3);
  put(a+4,patrol);
  dx+=patrol;
  let z=(mul(dx,cx)+mul(dy,cy))>>12;
  if z<8 || z>1023 {continue}
  let side=(mul(dx,cy)-mul(dy,cx))>>12;
  if side.abs()>z+16 {continue}
  let left=40+scale(side-12,z,40);
  let width=ratio(24,z,40).max(1);
  let height=ratio(48,z,60).max(1);
  let top=42+scale(eye-i(base+4)-48,z,60);
  if left>=80 || left+width<=0 || top>=84 || top+height<=0 {continue}
  seen+=1;
  mask.include(left,left+width);
  // Séquences de pointeurs par acteur. Le Z et le rectangle de tir sont inchangés.
  let pose=ptr(0x20400+((j-1)<<7)+((phase&31)<<2));
  // Conserver le volume de combat et le point de contrôle de profondeur.
  let box_addr=0x104a80+((j-1)<<5);
  out(box_addr+4,left);out(box_addr+8,top);out(box_addr+16,width);out(box_addr+20,height);
  put(0x2ffff0,pose>>24);
  let frame=pose&0xffffff;
  let left=40+scale(side-i(frame+4),z,40);
  let top=42+scale(eye-i(base+4)-i(frame+6),z,60);
  let width=ratio(h(frame),z,40).max(1);
  let height=ratio(h(frame+2),z,60).max(1);
  if left<80 && left+width>0 {mask.include(left,left+width)}
  out(next,pose);out(next+4,left);out(next+8,top);out(next+12,z);
  out(next+16,width);out(next+20,height);
  out(next+24,id);
  next+=28;
 }
 put(ACT+64,seen);
 if h(ST+8)==70 && px<2968 && py< -4720 && py> -4816 {put(ACT+70,1)}
 next
}
#[inline(never)]
#[unsafe(link_section=".kernels")]
unsafe fn hurt(id:i32){
 if id>=192{
   let a=ACT+((id-192)<<3);
   let wounds=h(a)+if h(POWER)==2{2}else{1};
   if wounds>=2{put(KILLS,h(KILLS)+1)}
   put(a,wounds);
   put(ACT+66,h(ACT+66)+1);
 }else{pix(STATE+id,2)}
 put(ST+34,h(ST+34)+1)
}
#[inline(never)]
#[unsafe(link_section=".kernels")]
unsafe fn attack(_q:i32,id:i32,z:i32)->bool{
 let q=0x104a80+((id-192)<<5);
 let x=ptr(q+4);let y=ptr(q+8);
 let w=ptr(q+16);let v=ptr(q+20);
 let u=x+(w>>1);let t=y+(v>>1);
 let a=ACT+((id-192)<<3);
 if u>=0 && u<80 && t>=0 && t<84 && z<=512 && h(a+2)&31==0 {
  if (z>>2)<=b(ZBUF+(u<<7)+t){
   put(ACT+68,h(ACT+68)+1);
   let armor=h(SHIELD);
   let blocked=armor.min(3);
   put(SHIELD,armor-blocked);
   put(HP,(h(HP)+blocked-8).max(0));
   put(FLASH,5)
  }
 }
 h(ST+32)!=0 && x<=40 && x+w>40 && y<=42 && y+v>42
}

