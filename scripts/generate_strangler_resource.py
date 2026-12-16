"""绞杀者：从原始PSD逐帧合成独立SWF；不修改输入素材。"""
from pathlib import Path
import struct,zlib,subprocess,xml.etree.ElementTree as E,copy,hashlib,json,re
from PIL import Image
from psd_tools import PSDImage
P=Path(__file__).resolve().parents[1]; A=P/'assets/weapons/strangler'
W=P/'build/strangler-resource-work';W.mkdir(parents=True,exist_ok=True)
FF=P/'tools/packaging/ffdec/ffdec.jar'
def cli(*a):subprocess.run(['java','-jar',str(FF),*map(str,a)],check=True,stdout=subprocess.DEVNULL)
# 共用已验证的底层SWF编码函数，不执行烛流生成过程。
source=(P/'scripts/generate_candle_resource.py').read_text(encoding='utf-8')
exec(source[source.index('def bits('):source.index('template=E.parse')])
cli('-swf2xml',P/'swf/arms1100.swf',W/'template.xml')
template=E.parse(W/'template.xml').getroot();tags=template.find('tags')
byid={int(next(t.get(k) for k in ['spriteId','shapeId','characterID','characterId'] if t.get(k))):t for t in tags if any(k in t.attrib for k in ['spriteId','shapeId','characterID','characterId'])}
weapon=next(t for t in tags if t.get('spriteId')=='1564')
markers={t.get('name'):int(t.get('characterId')) for t in weapon.find('subTags') if t.get('name')in('basePoint','shootPoint')}
psd=PSDImage.open(next(A.glob('*.psd')));frames={};idle=None;flashes=next(g for g in psd if g.name=='发射火光')
def render(l):return l.composite(viewport=(0,0,240,60),force=True,layer_filter=lambda _:True)
for g in psd:
 if not g.is_group() or g is flashes:continue
 im=render(g)
 if g.name=='常规状态':idle=im;continue
 nums=list(map(int,re.findall(r'\d+',g.name)));first=nums[0];last=nums[-1]
 if g.name=='21~3':last=23
 for f in range(first,last+1):frames[f]=im
assert set(frames)==set(range(1,63))
# 标记中心来自原PSD，挂载点(79,47)，绿/黄/紫依次为下列炮口。
mount=(79,47);muzzles=[(166,15),(166,34),(176,28)]
flash_imgs=[render(next(l for l in flashes if l.name==str(i)+'发射火光')) for i in (1,2,3)]
flash_anchors=[]
for i in (1,2,3):
 im=render(next(l for l in flashes if l.name==str(i)+'发射火光定位点'))
 pts=[(x,y) for y in range(60) for x in range(240) if (lambda c:c[0]>240 and c[1]<40 and c[2]<40 and c[3]>150)(im.getpixel((x,y)))]
 assert pts
 # 交叉线最多像素的行/列即中心。
 flash_anchors.append((max(range(240),key=lambda x:sum(p[0]==x for p in pts)),max(range(60),key=lambda y:sum(p[1]==y for p in pts))))
# 火光图与定位图的火焰本体平移差：定位锚点换算至无十字火光贴图坐标。
for i in range(3):
 ref=render(next(l for l in flashes if l.name==str(i+1)+'发射火光定位点'))
 # 已知两图透明边界的相对位置，定位图含十字，不能使用其整体bbox。
 # 以火焰像素(高亮非红色)的质心差识别平移。
 def centroid(im):
  pts=[(x,y) for y in range(60) for x in range(240) if (lambda c:c[0]>180 and c[1]>130 and c[2]>80 and c[3]>180)(im.getpixel((x,y)))]
  return (sum(x for x,y in pts)/len(pts),sum(y for x,y in pts)/len(pts))
 c0=centroid(ref);c1=centroid(flash_imgs[i]);flash_anchors[i]=(round(flash_anchors[i][0]+c1[0]-c0[0]),round(flash_anchors[i][1]+c1[1]-c0[1]))
images=[idle]
for f in range(1,63):
 im=frames[f].copy()
 for j,start in enumerate((1,10,19)):
  age=f-start
  if 0<=age<3:
   anchor=flash_anchors[age];m=muzzles[j];im.alpha_composite(flash_imgs[age],(m[0]-anchor[0],m[1]-anchor[1]))
 images.append(im)
images.append(Image.open(A/'子弹.png').convert('RGBA'))
images.extend(Image.open(A/'命中效果'/f'{i}.png').convert('RGBA') for i in range(1,7))
raw=b''
for i,im in enumerate(images):
 w,h=im.size;pixels=bytearray()
 for r,g,b,a in im.getdata():pixels.extend((a,(r*a+127)//255,(g*a+127)//255,(b*a+127)//255))
 raw+=tag(36,struct.pack('<HBHH',50000+i,5,w,h)+zlib.compress(pixels))+shape(50100+i,50000+i,w,h)
# 独立音效增益。限制峰值并补偿限幅延迟，保留原时间轴。
shot_gain_db=9
audio_filter=f'aformat=channel_layouts=mono,volume={shot_gain_db}dB,alimiter=limit=0.83:level=0:latency=1:attack=0.1:release=2'
subprocess.run(['ffmpeg','-y','-v','error','-i',str(A/'射击音效.aac'),'-af',audio_filter,'-ac','1','-ar','44100','-codec:a','libmp3lame','-b:a','128k','-write_xing','0','-id3v2_version','0',str(W/'shot.mp3')],check=True)
subprocess.run(['ffmpeg','-y','-v','error','-i',str(W/'shot.mp3'),'-ac','1','-ar','44100','-f','s16le',str(W/'shot.pcm')],check=True)
raw+=tag(14,struct.pack('<HBIh',51000,0x2e,len((W/'shot.pcm').read_bytes())//2,0)+(W/'shot.mp3').read_bytes())
gun=b''
for i in range(63):
 j=0 if i<10 else (1 if i<19 else 2);m=muzzles[j]
 gun+=place(50100+i,1,move=i>0)+place(markers['basePoint'],2,*mount,'basePoint',move=i>0)+place(markers['shootPoint'],3,*m,'shootPoint',move=i>0)
 if i==1:gun+=tag(15,struct.pack('<HB',51000,0))
 gun+=tag(1)
raw+=tag(39,struct.pack('<HH',1564,63)+gun+tag(0))
raw+=tag(39,struct.pack('<HH',1544,1)+place(50163,1,-112,-17)+tag(1)+tag(0))
hit=b''
for i in range(6):hit+=place(50164+i,1,-49,-44,move=i>0)+tag(1)
raw+=tag(39,struct.pack('<HH',1541,6)+hit+tag(0))
body=rect(0,4800,0,1200)+struct.pack('<HH',30*256,1)+raw+tag(1)+tag(0)
(W/'raw.swf').write_bytes(b'FWS'+bytes([15])+struct.pack('<I',8+len(body))+body)
cli('-swf2xml',W/'raw.swf',W/'raw.xml');rawtags=E.parse(W/'raw.xml').getroot().find('tags')
keep=set(markers.values());todo=list(keep)
while todo:
 t=byid[todo.pop()]
 for n in t.iter():
  for k,v in n.attrib.items():
   if k in ('characterId','bitmapId','fontId') and v.isdigit() and int(v) and int(v)not in keep:keep.add(int(v));todo.append(int(v))
out=E.Element(template.tag,template.attrib);ot=E.SubElement(out,'tags')
for t in tags:
 if t.get('type')in('FileAttributesTag','DoABCTag','DoABC2Tag') or any(t.get(k)and int(t.get(k))in keep for k in ['spriteId','shapeId','characterID','characterId']):ot.append(copy.deepcopy(t))
for t in rawtags:
 if t.get('type')not in('ShowFrameTag','EndTag'):ot.append(copy.deepcopy(t))
names={'soya_lv1':'strangler_lv1','soya_lv1_bullet':'strangler_rocket','soya_lv2_bullet':'strangler_hit'}
for n in out.findall('.//constant_string/item'):
 if n.text in names:n.text=names[n.text]
sym=E.SubElement(ot,'item',{'type':'SymbolClassTag','forceWriteAsLong':'true'});ids=E.SubElement(sym,'tags');ns=E.SubElement(sym,'names')
for id,name in [(1564,'strangler_lv1'),(1544,'strangler_rocket'),(1541,'strangler_hit')]:E.SubElement(ids,'item').text=str(id);E.SubElement(ns,'item').text=name
E.SubElement(ot,'item',{'type':'ShowFrameTag'});E.SubElement(ot,'item',{'type':'EndTag'})
E.ElementTree(out).write(W/'resource.xml',encoding='utf-8',xml_declaration=True);cli('-xml2swf',W/'resource.xml',P/'swf/strangler.swf')
(W/'evidence.json').write_text(json.dumps({'mount':mount,'muzzles':muzzles,'flashAnchors':flash_anchors,'cycleFrames':62,'fireFrames':[1,10,19]},indent=2))
print('Built',P/'swf/strangler.swf')
