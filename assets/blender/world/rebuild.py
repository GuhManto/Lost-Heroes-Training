from pathlib import Path
ROOT=str(Path(__file__).resolve().parents[3])
KIT="Vale"
"""Kit 09A.1. Blender 5.3. Executar com ROOT apontando para a raiz do projeto."""
import bpy, math, random, json, os
from mathutils import Vector as V, Matrix
from math import sin,cos,pi,tau
from pathlib import Path
root=Path(ROOT)
art=root/'assets/blender/world'
out=root/'assets/exports/world'
tex=root/'assets/textures/world'
for path in (art,out,tex): path.mkdir(parents=True,exist_ok=True)
old=bpy.context.window.scene
scene=bpy.data.scenes.new('LHT_09A1')
bpy.context.window.scene=scene
rng=random.Random(93)
R=rng.uniform
pick=rng.choice
# Terra, madeira, telhas quentes, ardósia, folhagem, granito, metais e flores
colors="""38272b 533334 704332 905138 af6840 cd8551 e9a960 f9dc96
fff1ca e9c897 d8a477 b88060 685356 422938 2d4052 4d6c78
873441 a44139 bc4835 cf583b dc7043 e9814a 7a372e f4ae54
25405c 34587a 426c89 488297 589ba6 23686e 2c9187 5ec1a0
163e3d 205647 257054 338355 438e4f 64a849 80bb56 9cc950
3b673b 567d39 729142 92ab4c b4ca54 cfde63 f9db64 ffa63e
434453 555664 676978 797d85 8c928f a5a696 bab8a5 dad1b8
fae5be f7bd59 ee943d d85b45 fd9b91 fff3da 9ce7ea 47cbd2
24565f 187789 269ea9 5cd6dd 98fff2 543c79 8b6ed9 d6a9ff
453634 5e524f 827465 9a866b bba386 d6bf95 e0ceaa f8e8c5
70894c 80a455 98b759 638354 517646 496956 417055 54956c
754930 9b6143 b08052 bf9565 936642 a98455 657a82 829497""".split()
def palette():
 path=tex/'Vale.png'
 if not path.exists():
  img=bpy.data.images.new('Vale',width=128,height=192,alpha=False)
  pixels=[]
  for y in range(192):
   for x in range(128):
    c=bytes.fromhex(colors[y//16*8+x//16])
    pixels.extend([k/255 for k in c]+[1])
  img.pixels.foreach_set(pixels)
  img.filepath_raw=str(path); img.file_format='PNG'; img.save()
 img=bpy.data.images.load(str(path)); img.pack()
 m=bpy.data.materials.new('Vale'); m.use_nodes=True
 tr=m.node_tree; node=tr.nodes.new('ShaderNodeTexImage'); node.image=img;tr.nodes.active=node
 tr.links.new(node.outputs['Color'],tr.nodes.get('Principled BSDF').inputs['Base Color'])
 return m
mat=palette()
manifest={}
def begin():
 global verts,faces,paints
 verts=[];faces=[];paints=[]
def face(idx,c):
 faces.append(idx);paints.append(pick(c) if type(c)==list else c)
def rings(rows,c):
 i=len(verts);n=len(rows[0])
 for row in rows: verts.extend(row)
 face(list(range(i+n-1,i-1,-1)),c)
 for j in range(len(rows)-1):
  for k in range(n):
   a=i+j*n+k;b=i+j*n+(k+1)%n
   face([a,b,b+n,a+n],c)
 a=i+n*(len(rows)-1);face(list(range(a,a+n)),c)
def rod(p,q,r,c,s=None,n=7):
 p=V(p);q=V(q);u=(q-p).normalized();a=u.orthogonal().normalized();b=u.cross(a)
 rings([[v+t*(cos(i*tau/n)*a+sin(i*tau/n)*b) for i in range(n)] for v,t in [(p,r),(q,s or r)]],c)
def post(x,y,z,h,r,c,t=None,n=8):rod((x,y,z),(x,y,z+h),r,c,t,n)
def box(p,w,d,h,c,ang=0,axis='Z'):
 rot=Matrix.Rotation(ang,3,axis)
 rings([[V(p)+rot@V((i*w/2,j*d/2,z)) for i,j in [(-1,-1),(1,-1),(1,1),(-1,1)]] for z in (-h/2,h/2)],c)
def beam(a,b,r,c):
 u=V(b)-V(a);m=u.normalized();x=m.orthogonal().normalized();y=m.cross(x)
 rings([[V(p)+(x*i+y*j)*r/2 for i,j in [(-1,-1),(1,-1),(1,1),(-1,1)]] for p in (a,b)],c)
def blob(x,y,z,w,d,h,c,n=7,stone=False):
 start=R(0,6);rr=[R(.81,1.13) for _ in range(n)];rows=[]
 for k,(rad,dy) in enumerate([(.77 if stone else .5,-.92),(1,-.16),(.81,.59),(.42,.88)]):
  row=[]
  for j in range(n):
   a=start+tau*j/n+.16*k;sc=rad*rr[j]*R(.88,1.12)
   row.append((x+w*sc*cos(a),y+d*sc*sin(a),z+h*(dy+R(-.12,.12))))
  rows.append(row)
 rings(rows,c)
def end(name,p,cat):
 me=bpy.data.meshes.new(name);me.from_pydata(verts,[],faces);me.update()
 uv=me.uv_layers.new(name='ValeUV')
 for poly,c in zip(me.polygons,paints):
  for j,k in enumerate(poly.loop_indices):
   a=tau*j/len(poly.vertices)
   uv.data[k].uv=((c%8+.5+.17*cos(a))/8,(c//8+.5+.17*sin(a))/12)
 ob=bpy.data.objects.new(name,me);scene.collection.objects.link(ob);me.materials.append(mat);ob.location=p
 lo=[min(v[i] for v in verts) for i in range(3)];hi=[max(v[i] for v in verts) for i in range(3)]
 manifest[name]=dict(family=cat,vertices=len(verts),triangles=sum(len(f)-2 for f in faces),center=[round((l+h)/2,5) for l,h in zip(lo,hi)],size=[round(h-l,5) for l,h in zip(lo,hi)],material='Vale',atlas='Vale.png',meshParts=1,collide=False)
 begin()
begin()
def hut(n):
 w=10;d=8;h=[10,12,9,11][n];ridge=[-1,1,0,-2][n];top=h+[7,8,5.6,7][n];roof=[[17,18,18,19,20],[24,25,26,26,27],[25,26,27,28],[16,17,19,20]][n];wall=[9,8,10,9][n]
 box((0,0,h/2),20,16,h,wall)
 for a in [-1,1]:
  y=a*8.06
  # gable with half timber fan
  rings([[(-10,b,h),(10,b,h),(ridge,b,top)] for b in [y+.14,y-.14]],wall)
  for x in [-9.8,-4,4,9.8]:box((x,y,h*.5),.56,.5,h,1)
  for z in [1.7,h-.2]:box((0,y,z),20.8,.65,.55,2)
  for x in [-9,-4,0,4,9]:
   beam((x,y*1.03,h),(ridge,y*1.03,top-.4),.36,2)
  for j in range(9):box((-8.9+2.22*j,y,.78),2.17,.75,R(1.38,1.7),pick([50,51,74,75]))
  x=a*10
  for z in [1.7,h-.2]:box((x,0,z),.57,16.2,.55,2)
  for j in [-5,0,5]:box((x,j,h/2),.44,.5,h,2)
  for j in [-2.5,2.5]:
   box((x,j,5.5),.45,3,3.7,1);box((x*1.028,j,5.5),.18,2.55,3.15,57)
   box((x*1.042,j,5.5),.22,.24,3.3,2);box((x*1.042,j,5.7),.22,2.7,.22,2)
  for b in [-1,1]:beam((a*9.6,b*8.38,h-3.4),(a*6.7,b*8.38,h-.5),.45,2)
  span=11.65-ridge*a
  for j in range(6):
   def tile(t,y,lift):return (ridge+a*span*t,y,top-(top-h+1.1)*t+lift+.56*t**4+(t-j/6)*1.21)
   count=10 if j%2 else 9
   for k in range(count):
    y=-9.85+k*19.7/count; dy=19.7/count
    t=j/6; b=(j+1)/6+R(.01,.032)
    points=[(t,y),(b-.012,y),(b,y+.24),(b,y+dy-.24),(b-.012,y+dy),(t,y+dy)]
    if a<0:points.reverse()
    rings([[tile(m,l,v) for m,l in points] for v in (-.32,.06)],pick(roof))
  for side in [-9.86,9.86]:beam(tile(0,side,.09),tile(1.04,side,.25),.48,1)
  beam(tile(1,-9.95,-.24),tile(1,9.95,-.24),.6,2)
 rod((ridge,-10.4,top),(ridge,10.4,top),.51,16 if n in [0,3] else 24,n=8)
 x=-6 if n%2 else 6
 box((x,3,top-1.3),2.5,2.4,7.4,74)
 for i in range(3):box((x,3,top+1.4+i*.55),2.7+i*.2,2.7+i*.2,.45,[50,54,2][i])
 for i in range(4):box((x+R(-.85,.85),1.77,top+R(-1,1)),.82,.15,.39,52)
 dx=[0,-2,1,-1][n]
 for x in [-6.6,6.6]:
  box((x,-8.44,5),3.6,.44,4.5,1)
  box((x,-8.7,5),3.03,.14,3.95,57)
  for y in [-.55,.55]:box((x+y,-8.81,5),.18,.18,4.1,2)
  box((x,-8.83,5.5),3.3,.18,.24,2)
  box((x,-8.88,2.76),4.2,1,.48,3)
  for k in range(4):
   blob(x-1.38+.9*k,-9,3.15,.59,.48,.49,36,5)
   blob(x-1.38+.9*k,-9.25,3.52,.25,.24,.25,pick([61,59,46]),4)
 for i in range(6):box((dx-1.85+i*.74,-8.32,3.1),.71,.52,6.2,pick([3,4,88]))
 for a in [-1,1]:box((dx+a*2.4,-8.56,3.35),.52,.6,6.7,1)
 for z in [1.4,5.1]:box((dx,-8.67,z),4.6,.18,.32,2)
 box((dx,-8.62,6.65),5.6,.7,.7,2)
 box((dx,-9.1,7.34),6.3,2.5,.45,roof[2],.32,'X')
 post(dx+1.45,-8.84,3.18,.42,.29,57)
 if n in [1,3]:
  box((0,-8.45,h-1.3),19,.7,1.7,3)
  for i in range(-4,5):box((i*2.2,-8.88,h-1.24),.42,.36,2,1)
 if n==2:
  for x in [-8.5,8.5]:post(x,-10,0,7,.32,2)
  box((0,-9.6,7.4),19,3.7,.5,26,.26,'X')
def tree(n):
 # buttress roots, curved taper, split boughs, overlapping leaf clusters
 H=[13,16,12,12.6][n];lean=[1,-.6,2.4,-1.4][n];r=[1.2,1,1.18,1.68][n]
 bark=[1,2,2,3,88]; pal=[[35,36,37],[33,34,35],[41,42,43],[32,33,34]][n]
 for i in range(6):
  a=i*tau/6;rod((0,0,2),(cos(a)*r*2,sin(a)*r*2,.12),r*.62,bark,.22,5)
 p=(0,0,-.2)
 for j in range(1,5):
  q=(lean*(j/4)**2+.3*sin(j*1.8),sin(j)*.55,H*j/4)
  rod(p,q,r*(1.32-j*.17),bark,r*(1.19-j*.17));p=q
 for i in range(5 if n!=3 else 7):
  a=i*2.4+n;d=R(3.4,5.1)*[1,.72,.93,1.25][n];x=d*cos(a)+lean;y=d*sin(a);z=H+R(-2,2)
  b=(x*.72,y*.78,z-2.45)
  rod((lean*.4,0,H*.5),b,.63,bark,.46,6);rod(b,(x,y,z+.75),.51,bark,.22,5)
  rod(b,(x+1,y-1,z+.4),.38,2,.15,5)
  size=R(3.4,4.55)
  blob(x,y,z+1,size,size*.9,size*.85,[pal[0],pal[1],pal[1]],7)
  blob(x+.6,y,z+3,size*.74,size*.83,size*.66,[pal[1],pal[2],pal[2]],6)
 blob(lean,0,H+4.3,5.3,4.8,4.2+(n==1)*2.8,[pal[1],pal[2]],8)
 if n==3:
  for i in range(4):blob(-2+i*.6,-1,1.4+i*.32,.56,.52,.25,74,5)
def rock(k):
 for j in range(3 if k!=2 else 5):
  x,y=(0,0) if j==0 else (R(-3.6,3.6),R(-2.75,2.7))
  h=(4 if k==0 else 6 if k==1 else 9) * (1 if j==0 else R(.34,.83))
  w=4.7 if j==0 else 2.6
  blob(x,y,h*.33,w,w*.91,h*.63,[49,50,50,51,52,94] if k!=1 else [72,73,74,75],7,True)
  if k!=1:blob(x,y,h*.79,w*.78,w*.72,h*.18,[40,41,42,80],6,True)
def plant(k):
 if k==0:
  for i in range(5):blob(R(-1.8,1.8),R(-1,1),.67,R(.9,1.6),.98,R(.7,1.32),[35,36,37],6)
 for i in range([16,10,14,12][k]):
  a=i*2.4; x=cos(a)*R(.25,2.5);y=sin(a)*R(.25,1.6); h=R(.55,1.45)
  if k==0 and i%3==0:
   post(x,y,0,2,.05,35,n=4)
   for j in range(5):rod((x,y,1.92),(x+.32*cos(j*1.257),y+.32*sin(j*1.257),2.1),.1,61 if i%2 else 60,.17,4)
   post(x,y,1.9,.34,.15,46,n=5)
  elif k==2 and i%4==0:
   post(x,y,0,h,.13,56)
   blob(x,y,h,.54,.54,.35,[17,18,19],6)
  elif k==1:
   for j in range(4):
    f=j/4
    for sign in [-1,1]:
     b=a+sign*.78
     rod((x*f,y*f,f*h),(x*f+.72*cos(b),y*f+.72*sin(b),h*f+.5),.18,pick([36,37,38]),.025,3)
  else:
   rod((x,y,-.1),(x+.52*cos(a),y+.52*sin(a),h),.24,pick([37,38,42,43]),.02,3)
def keg():
 rings([[(1.36*t*cos(i*pi/6),1.36*t*sin(i*pi/6),z) for i in range(12)] for t,z in [(.86,0),(1,1.5),(.86,3)]],[3,4,5,88,89])
 for z,r in [(.25,1.26),(1.48,1.42),(2.65,1.26)]:post(0,0,z,.18,r,48,n=12)
 post(0,0,3,.04,1,90,n=12)
 for x in [-.5,0,.5]:box((x,0,3.05),.04,1.7,.03,2)
def pilot():
 hut(0);end('Hearth',(0,0,0),'village')
 tree(0);end('Linden',(-20,0,0),'nature')
 rock(0);end('Shale',(19,0,0),'nature')
 plant(0);end('Bloom',(-12,-9,0),'nature')
 keg();end('Cask',(11,-9,0),'props')
pilot()

# Arquitetura e vegetação
for i,name in enumerate(['Gable','Smithy','Lodge'],1):
 hut(i);end(name,((i-2)*31,29,0),'village')
for i,name in enumerate(['Fir','Birch','Elder'],1):
 tree(i);end(name,(-53,(i-2)*24,0),'nature')
for i,name in enumerate(['Ochre','Ridge'],1):
 rock(i);end(name,(36,15*i-16,0),'nature')
for i,name in enumerate(['Fern','Caps','Grass'],1):
 plant(i);end(name,(-32+i*6,-18,0),'nature')
for i in range(9):
 blob(R(-2.7,2.7),R(-1,1),.01,R(.29,.82),R(.35,.66),R(.12,.38),[74,75,76,77],5,True)
end('Pebbles',(9,-16,0),'nature')
for k,name in enumerate(['Log','Stump']):
 a,b=((-4,0,1),(4,0,1.15)) if not k else ((0,0,-.3),(0,0,2.45))
 rod(a,b,1.24,[1,2,3,88],1,9)
 for i,r in enumerate([.91,.65,.42,.26]):
  rod(b,V(b)+(V(b)-V(a)).normalized()*(.03+i*.012),r,[6,4,90,5][i],r,10)
 for j in range(4):
  t=j*pi/2
  if k:rod((0,0,1.65),(2*cos(t),2*sin(t),.08),.56,2,.25,5)
  else:blob(-2+j,0,2.03,.95,.78,.29,[40,41,42],5)
 if not k:rod((-1,0,1),(-2,-1,3.1),.53,2,.31)
 end(name,(21+k*8,-15,0),'forest')
def gem(x,y,z,r,h,c=67):
 post(x,y,z,h*.25,.05,c,r,6);post(x,y,z+h*.25,h*.49,r,c,r,6);post(x,y,z+h*.74,h*.26,r,c,.02,6)
def arc(r,h,b,deep,c):
 for i in range(17):
  a=i*pi/17+.003;t=(i+1)*pi/17-.003
  rings([[(d*cos(v),y,h+d*sin(v)) for v,d in [(a,r),(t,r),(t,r+b),(a,r+b)]] for y in (-deep/2,deep/2)],pick(c))
def tile(r1,r2,z,n,pal):
 for i in range(n):
  a=i*tau/n+.002;t=(i+1)*tau/n-.002
  rings([[(r*cos(v),r*sin(v),y) for v,r in [(a,r1),(a,r2),(t,r2),(t,r1)]] for y in (z-.17,z)],pick(pal))
for i in range(10):tile(4+i*2.04,6+i*2.04,.163,12+i*5,[76,77,78,78,54])
end('Piazza',(78,45,0),'village')
for z,h,r,c,t in [(0,.48,7,52,6.6),(.45,.5,5.55,53,5.9),(.9,.56,5.84,66,5.84),(1.4,1,1.9,54,1),(2.3,.42,1.36,57,1.36),(2.7,1.1,1,53,2.8),(3.78,.34,2.93,55,2.89),(4.12,.1,2.7,67,2.7),(4.2,.5,.86,57,.63)]:post(0,0,z,h,r,c,t,16)
for i in range(16):
 a=i*pi/8
 box((5.61*cos(a),5.61*sin(a),1.31),.94,2.21,.72,pick([54,55,55]),a)
 if i%2==0:
  p=(2.55*cos(a),2.55*sin(a),4.18)
  for j in range(1,6):
   q=((2.55+j*.36)*cos(a),(2.55+j*.36)*sin(a),4.18+.22*j-.16*j*j)
   rod(p,q,.133,67,n=5);p=q
  blob(*p,.49,.45,.22,62,5)
gem(0,0,4.7,1.23,4.2,[66,67,68])
end('Spring',(0,-28,0),'village')
for z,r,c in [(0,11.55,49),(.24,10,57),(.47,9.55,69)]:post(0,0,z,.24,r,c,n=28)
tile(7.6,8,.74,24,[57]);tile(5.2,5.44,.74,24,[71])
for i in range(8):
 a=i*pi/4
 for d in [0,1]:
  u=a+d*pi/8
  box((6.45*cos(u),6.45*sin(u),.77),.95,.95,.08,57 if d else 71,u+pi/4)
for x in [-8,0,8]:
 y=7 if not x else 3
 for z,r,h,c,t in [(0,2,1.4,48,1.65),(1.35,1.58,4.4,69,1.15),(5.75,1.21,.66,57,1.62)]:post(x,y,z,h,r,c,t)
 gem(x,y,6.39,1.13,5,[70,71,71])
arc(8,5,1.15,1.5,[49,50,69]);arc(9.15,5,.27,1.56,[57])
# recuar arco para o eixo dos pedestais
for i in range(len(verts)-34*8,len(verts)):verts[i]=V(verts[i])+V((0,3,0))
gem(0,3,11,1.16,5,57)
end('Orrery',(30,-37,0),'village')
for x in [-7,7]:
 post(x,0,0,9,.57,3);post(x,0,7,.3,.68,57)
 beam((x,0,5.6),(.65*x,0,8.9),.5,2)
box((0,2,1.6),15,4,3.2,2)
for i in range(15):box((i-7,-.06,1.6),.965,.2,3.1,pick([3,4,5]))
for j in range(9):
 x=(j-4)*1.94;c=56 if j%2 else 18
 for d in [-1,1]:
  for i in range(4):box((x,d*(i+.5)*1.45,9.9-i*.6+.06*i*i),1.95,1.64,.21,c,-d*(.43-.09*i),'X')
  box((x,d*5.79,7.96),1.92,.2,1.46,c)
  rod((x,d*5.68,7.22),(x,d*5.92,7.22),.94,c,n=10)
for x,c in [(-5,46),(-2,37),(1,18),(4,47)]:
 box((x,1,3.4),2.85,2,.66,5)
 for j in range(7):blob(x+R(-1,1),R(.3,1.6),3.84+R(0,.34),.49,.49,.51,c,5)
end('Produce',(-24,-36,0),'village')

# Construção modular da ponte e das ruínas
for i in range(22):
 box((0,(i-10.5)*32/22,-.075),R(23.85,24.35),1.422,R(.39,.47),pick([4,5,89,90]),R(-.004,.004))
for d in [-1,1]:
 x=d*11.57
 for h in [1.33,3.22,-.55]:box((x,0,h),.82,32,.51,3 if h<3 else 5)
 for j in range(5):
  y=j*7.6-15.2
  post(x,y,-2.4,6.74,.88,[2,3,88],n=8)
  post(x,y,3.8,.34,1,57);post(x,y,4.32,.64,.93,3,.22)
  if j<4:
   for a,b in [(0,1),(1,0)]:beam((x,y,1.1+a*2),(x,y+7.6,1.1+b*2),.38,4)
   for t in [1,2,3,4]:post(x*.83,y+1.48*t,.14,.04,.13,48)
 box((x*.62,0,-.76),1.1,32,1,2)
end('Bridge',(71,-33,0),'architecture')
for z,r,h,s,c in [(0,3,1.64,2.7,51),(1.64,2.6,.59,2.15,53),(2.23,1.99,1.1,1.82,74),(3.33,1.78,3,1.68,54),(6.33,1.73,2.52,1.67,53),(8.85,1.8,.51,1.87,75),(9.36,2.11,.75,2.45,51)]:
 post(0,0,z,h,r,c,s)
for i in range(9):
 a=i*tau/9
 blob(1.7*cos(a),1.7*sin(a),10.14,.82,.63,R(.2,.79),pick([42,41,52,53]),5,True)
for j in range(4):blob(.86,-2,9.98-j*.59,.74-.12*j,.61,.65,40,5)
end('Relic',(-63,32,0),'forest')
for j in range(5):
 for i in range(5-j//2):
  box(((i-2)*3.3+j%2*1.21,0,j*1.55+.72),3.22,3.11,1.52,pick([51,52,53,74]),R(-.03,.03))
for i in range(10):blob(R(-7,2),R(-1.4,1.4),7.56,1,1,.58,41,5)
end('Rampart',(-76,16,0),'forest')
for i in range(4):
 for j in range(4):box(((j-1.5)*3,i*1.44,i*.31+.13),2.97,1.42,.37+i*.61,pick([52,54,75]))
end('Steps',(-77,26,0),'forest')
for i in range(5):gem(R(-1.8,1.8),R(-1,1),-.17,R(.6,1.1),R(2,7),[65,66,67,68])
end('Vein',(-75,35,0),'forest')
for i,name in enumerate(['Archivolt','Seal']):
 arc(8,0,2.15,4,[49,50,51,52]);arc(10.15,0,.52,4.35,[75,53])
 box((0,0,8.95),2.15,4.7,3.45,74)
 gem(0,-2.56,7,1,3.6,[66,67])
 if i:
  for j in range(17):
   x=(j-8)*.96;h=11+(8.5**2-x*x)**.5
   box((x,0,h/2-11),.95,2.4,h,pick([13,14,24]))
  for s in [-1,1]:
   for z in [-9,-4,.5,3]:
    box((s*4.1,-1.23,z),7.33,.36,.52,50)
    for k in range(4):post(s*(2+1.45*k),-1.42,z-.11,.22,.19,57)
   box((s*.31,-1.45,-1.75),.36,.35,18,75)
  for r,c in [(3,57),(2.56,69),(1.89,50)]:
   rod((0,-1,-3),(0,-2.8+r*.2,-3),r,c,n=12)
  gem(0,-2.65,-5,1.31,4,[70,71])
 end(name,(-89+i*29,-20,12),'architecture')
for s in [-1,1]:
 x=s*13
 post(x,0,0,2.5,3,50,2.27)
 post(x,0,2,13,1.86,[2,3])
 for z in [3,11.6,14.46]:post(x,0,z,.6,2.1,57)
 beam((x,0,8),(.61*x,0,14),1.07,3)
box((0,0,14),32,3,2.56,2)
for j in range(21):
 for s in [-1,1]:
  box(((j-10)*1.6,1.35*s,16),1.57,3.2,.46,pick([25,26,27,28]),-s*.42,'X')
box((0,0,16.76),34,.6,.65,57)
end('Crossing',(-86,-43,0),'architecture')
# Acessórios
for i in range(5):box((0,i*.55-1,1.5),6,.52,.25,pick([4,5]))
for i in range(2):box((0,1.16+i*.12,2.33+i*.78),6,.22,.7,4,-.12,'X')
for x in [-2.2,2.2]:
 for y in [-.79,.88]:beam((x,y,0),(x,y,1.5),.47,2)
 beam((x,.88,.5),(x,1.55,3.5),.33,2)
end('Seat',(0,-47,0),'props')
for x in [-5,5]:
 post(x,0,-.18,6.9,.43,3);post(x,0,6.69,.66,.54,57,.06)
box((0,0,4.7),12,.48,3.2,14)
for h in [3.04,6.36]:box((0,0,h),12.75,.81,.38,4)
for x in [-5.89,5.89]:box((x,0,4.7),.44,.78,3.26,57)
end('Plaque',(11,-48,0),'props')
post(0,0,0,12,.33,3);post(0,0,11.8,1.45,.61,57,.02)
beam((0,0,11.73),(4.2,0,11.73),.31,4)
for i in range(7):
 h=5.7-.47*abs(3-i)
 box((.72+i*.47,sin(i*.9)*.22,11.64-h/2),.5,.22,h,17 if i%6 else 57)
box((2.16,-.23,9.19),1.54,.19,1.54,57,.785,'Y')
end('Pennon',(20,-48,0),'props')
for i,(h,r,c,t) in enumerate([(1.27,.87,50,.62),(6.53,.44,3,.35),(.51,.77,57,.85),(1.75,.81,7,1.05),(1.42,1.37,24,.21),(.55,.27,57,.02)]):
 if i==0:z=0
 post(0,0,z,h,r,c,t,6);z+=h
for j in range(6):post(.92*cos(j*pi/3),.92*sin(j*pi/3),8,2.13,.09,2)
end('Lamp',(23,-48,0),'props')
for i in range(5):box(((i-2)*.61,0,1.5),.58,2.88,3,4 if i%2 else 5)
for s in [-1,1]:
 for z in [.25,2.76]:box((0,1.48*s,z),3.1,.26,.45,3)
 beam((-1.4,1.55*s,.29),(1.4,1.55*s,2.64),.31,2)
end('Case',(29,-55,0),'props')
for i,name in enumerate(['Fence','Arms','Archery']):
 for x in [-4,4]:
  post(x,0,0,4,.54,3);post(x,0,4,.54,.61,4,.09)
 for z in [1.31,3.12]:box((0,0,z),8,.45,.8,4)
 if i==1:
  for x in [-3,-1,1,3]:
   box((x,-.5,3.76),.28,.28,6.84,2)
   post(x,-.5,7.1,1.59,.53,95,.02,4);post(x,-.5,6.7,.4,.33,57)
 if i==2:
  for x in [-2,2]:
   for j,c in enumerate([3,55,17,55,17]):rod((x,0,3.61),(x,-.52-j*.05,3.61),1.85-j*.39,c,n=16)
 end(name,(-20+i*12,-60,0),'props')
for i in range(9):
 y=(i-4)*1.16
 for s in [-1,1]:
  blob(s*R(4.68,5.17),y,0,R(.52,1.29),1.21,.049,pick([76,77,91]),5,True)
  blob(s*R(1,4.5),y,.046,R(.31,.79),.42,.035,pick([76,77,78]),5,True)
end('Verge',(36,-63,0),'nature')
bpy.context.view_layer.update()
scene.render.engine='BLENDER_WORKBENCH'
scene.display.shading.color_type='TEXTURE'
scene.display.shading.light='STUDIO'
scene.display.shading.show_cavity=True
scene.view_settings.view_transform='Standard'
scene.world=bpy.data.worlds.new('KitWorld')
scene.world.color=(.12,.16,.19)
file=out/(KIT+'.glb')
for obj in scene.objects:obj.select_set(False)
bpy.ops.export_scene.gltf(filepath=str(file),export_format='GLB',use_active_scene=True,export_yup=True,export_cameras=False,export_lights=False)
bpy.data.libraries.write(str(art/(KIT+'.blend')),{scene},fake_user=True,compress=True)
(out/(KIT+'.json')).write_text(json.dumps(manifest,indent=2),encoding='utf8')
print(scene.name,len(manifest),sum(v["triangles"] for v in manifest.values()),file.stat().st_size)

