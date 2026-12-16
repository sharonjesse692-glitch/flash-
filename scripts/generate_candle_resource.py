from pathlib import Path
import struct,zlib,subprocess,xml.etree.ElementTree as E,copy,hashlib,json,array,math,shutil
from PIL import Image
P=Path(__file__).resolve().parents[1];A=P/'assets/weapons/candle_atropos';SRC=A
W=P/'build/candle-resource-work';W.mkdir(parents=True,exist_ok=True)
FF=P/'tools/packaging/ffdec/ffdec.jar'
subprocess.run(['java','-jar',str(FF),'-swf2xml',str(P/'swf/arms1100.swf'),str(W/'template.xml')],check=True,stdout=subprocess.DEVNULL)
subprocess.run(['ffmpeg','-y','-v','error','-i',str(SRC/'烛流阿托罗斯射击音效.mp3'),'-ac','1','-ar','44100','-codec:a','libmp3lame','-b:a','128k','-write_xing','0','-id3v2_version','0',str(W/'shot.mp3')],check=True)
subprocess.run(['ffmpeg','-y','-v','error','-i',str(W/'shot.mp3'),'-ac','1','-ar','44100','-f','s16le',str(W/'shot.pcm')],check=True)
def bits(v,n):return format(v&((1<<n)-1),f'0{n}b')
def pack(s):return int(s+'0'*((-len(s))%8),2).to_bytes((len(s)+7)//8,'big')
def rect(x0,x1,y0,y1):
 v=[x0,x1,y0,y1];n=max(abs(x).bit_length()+1 for x in v);return pack(bits(n,5)+''.join(bits(x,n)for x in v))
def matrix(x=0,y=0,bitmap=False):
 s='1'+bits(22,5)+bits(20*65536,22)*2 if bitmap else '0';n=max(1,abs(x).bit_length()+1,abs(y).bit_length()+1);return pack(s+'0'+bits(n,5)+bits(x,n)+bits(y,n))
def tag(t,b=b''):return struct.pack('<H',(t<<6)|min(len(b),63))+(struct.pack('<I',len(b))if len(b)>=63 else b'')+b
def shape(id,bmp,w,h):
 b=struct.pack('<H',id)+rect(0,w*20,0,h*20)+b'\x01\x41'+struct.pack('<H',bmp)+matrix(bitmap=True)+b'\x00\x10';s='0'+'00010'+'1'
 for dx,dy in [(w*20,0),(0,h*20),(-w*20,0),(0,-h*20)]:
  n=max(2,abs(dx).bit_length()+1,abs(dy).bit_length()+1);s+='11'+bits(n-2,4)+'0'+('0'+bits(dx,n)if dx else '1'+bits(dy,n))
 return tag(32,b+pack(s+'000000'))
def place(id,depth,x=0,y=0,name=None,move=False):
 flags=2|4|(32 if name else 0)|(1 if move else 0)
 return tag(26,bytes([flags])+struct.pack('<HH',depth,id)+matrix(x*20,y*20)+(name.encode()+b'\0'if name else b''))
template=E.parse(W/'template.xml').getroot();tags=template.find('tags');byid={int(next(t.get(k) for k in ['spriteId','shapeId','characterID','characterId'] if t.get(k))):t for t in tags if any(k in t.attrib for k in ['spriteId','shapeId','characterID','characterId'])}
weapon=next(t for t in tags if t.get('spriteId')=='1564');markers={t.get('name'):int(t.get('characterId')) for t in weapon.find('subTags') if t.get('name')in('basePoint','shootPoint')}
assert len(markers)==2,markers
raw=b'';files=[SRC/'烛流阿托罗斯.png',SRC/'高爆等离子火箭（子弹）.png']+[SRC/f'命中效果第{i}帧.png'for i in range(1,8)];evidence=[]
for i,f in enumerate(files):
 im=Image.open(f).convert('RGBA');w,h=im.size;pixels=bytearray()
 for r,g,b,a in im.getdata():pixels.extend((a,(r*a+127)//255,(g*a+127)//255,(b*a+127)//255))
 raw+=tag(36,struct.pack('<HBHH',50000+i,5,w,h)+zlib.compress(pixels))+shape(50100+i,50000+i,w,h)
 evidence.append({'file':f.name,'width':w,'height':h,'sha256':hashlib.sha256(f.read_bytes()).hexdigest(),'bitmap':50000+i})
mp3=(W/'shot.mp3').read_bytes();assert mp3[:3]!=b'ID3';raw+=tag(14,struct.pack('<HBIh',51000,0x2e,len((W/'shot.pcm').read_bytes())//2,0)+mp3)
gun=place(50100,1)+place(markers['basePoint'],2,31,18,'basePoint')+place(markers['shootPoint'],3,98,15,'shootPoint')+tag(1)+tag(15,struct.pack('<HB',51000,0))+tag(1)+tag(1)+tag(0)
raw+=tag(39,struct.pack('<HH',1564,3)+gun)
im=Image.open(files[1]);raw+=tag(39,struct.pack('<HH',1544,1)+place(50101,1,-24,-11)+tag(1)+tag(0))
hit=b''
for i in range(7):hit+=place(50102+i,1,-69,-70,move=i>0)+tag(1)
raw+=tag(39,struct.pack('<HH',1541,7)+hit+tag(0))
body=rect(0,2000,0,2800)+struct.pack('<HH',30*256,1)+raw+tag(1)+tag(0);(W/'raw.swf').write_bytes(b'FWS'+bytes([15])+struct.pack('<I',8+len(body))+body)
FF=P/'tools/packaging/ffdec/ffdec.jar'
def cli(*args):subprocess.run(['java','-jar',str(FF),*map(str,args)],check=True,stdout=subprocess.DEVNULL)
cli('-swf2xml',W/'raw.swf',W/'raw.xml');rawtags=E.parse(W/'raw.xml').getroot().find('tags')
# Retain only the three symbol classes and original marker dependencies; unused weapon textures are omitted.
keep=set(markers.values());todo=list(keep)
while todo:
 id=todo.pop();t=byid[id]
 for node in t.iter():
  for k,v in node.attrib.items():
   if k in ('characterId','bitmapId','fontId') and v.isdigit() and int(v) and int(v)not in keep:
    keep.add(int(v));todo.append(int(v))
out=E.Element(template.tag,template.attrib);outtags=E.SubElement(out,'tags')
for t in tags:
 if t.get('type')in('FileAttributesTag','DoABCTag','DoABC2Tag') or any(t.get(k)and int(t.get(k))in keep for k in ['spriteId','shapeId','characterID','characterId']):outtags.append(copy.deepcopy(t))
for t in rawtags:
 if t.get('type')not in('ShowFrameTag','EndTag'):outtags.append(copy.deepcopy(t))
names={'soya_lv1':'candle_atropos_lv1','soya_lv1_bullet':'candle_rocket','soya_lv2_bullet':'candle_hit'}
for n in out.findall('.//constant_string/item'):
 if n.text in names:n.text=names[n.text]
sym=E.SubElement(outtags,'item',{'type':'SymbolClassTag','forceWriteAsLong':'true'});ids=E.SubElement(sym,'tags');ns=E.SubElement(sym,'names')
for id,name in [(1564,'candle_atropos_lv1'),(1544,'candle_rocket'),(1541,'candle_hit')]:E.SubElement(ids,'item').text=str(id);E.SubElement(ns,'item').text=name
E.SubElement(outtags,'item',{'type':'ShowFrameTag','forceWriteAsLong':'false'});E.SubElement(outtags,'item',{'type':'EndTag','forceWriteAsLong':'false'})
E.ElementTree(out).write(W/'resource.xml',encoding='utf-8',xml_declaration=True);cli('-xml2swf',W/'resource.xml',P/'swf/candle_atropos.swf')
(W/'resource-inputs.json').write_text(json.dumps({'mount':[31,18],'muzzle':[98,15],'hitFrames':7,'files':evidence,'mp3':str(SRC/'烛流阿托罗斯射击音效.mp3')},ensure_ascii=False,indent=2),encoding='utf-8')
print('Built isolated candle resource', (P/'swf/candle_atropos.swf').stat().st_size)
