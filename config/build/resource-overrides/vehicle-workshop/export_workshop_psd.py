from pathlib import Path
import struct, io, json, zlib, hashlib
from PIL import Image

SOURCE=Path(r'C:\Users\a lon\Documents\Codex\车辆改装中心UI.psd')
OUT=Path(__file__).parent/'workshop-layers'
OUT.mkdir(exist_ok=True)
f=io.BytesIO(SOURCE.read_bytes())
def u16(): return struct.unpack('>H',f.read(2))[0]
def u32(): return struct.unpack('>I',f.read(4))[0]
assert f.read(4)==b'8BPS' and u16()==1
f.read(6);channels=u16();height=u32();width=u32();depth=u16();mode=u16()
assert depth==8 and mode==3,(depth,mode)
for _ in range(2): n=u32();f.seek(n,1)
u32();u32();count=abs(struct.unpack('>h',f.read(2))[0]);layers=[]
for index in range(count):
 top,left,bottom,right=struct.unpack('>iiii',f.read(16));nc=u16();channel_info=[]
 for _ in range(nc):channel_info.append((struct.unpack('>h',f.read(2))[0],u32()))
 assert f.read(4)==b'8BIM'
 blend=f.read(4).decode('ascii');opacity,clip,flags,_=f.read(4);size=u32();end=f.tell()+size
 masklen=u32();f.seek(masklen,1);n=u32();f.seek(n,1)
 n=f.read(1)[0];raw=f.read(n);f.read((-(n+1))%4);name=raw.decode('gb18030','replace');divider=0
 while f.tell()+12<=end:
  sig=f.read(4);key=f.read(4);n=u32();d=f.read(n);f.read(n%2)
  if key==b'luni':name=d[4:4+struct.unpack('>I',d[:4])[0]*2].decode('utf-16-be')
  if key in (b'lsct',b'lsdk'):divider=struct.unpack('>I',d[:4])[0]
 f.seek(end)
 layers.append(dict(index=index,name=name,divider=divider,bounds=[left,top,right,bottom],channels=channel_info,opacity=opacity,visible=not bool(flags&2),blend=blend,masklen=masklen))
def packbits(data):
 out=bytearray();pos=0
 while pos<len(data):
  n=data[pos];pos+=1
  if n<=127:out.extend(data[pos:pos+n+1]);pos+=n+1
  elif n>=129:out.extend(data[pos:pos+1]*(257-n));pos+=1
 return bytes(out)
for layer in layers:
 left,top,right,bottom=layer['bounds'];w=right-left;h=bottom-top;planes={}
 for cid,size in layer['channels']:
  start=f.tell();blob=f.read(size)
  if not w or not h or cid not in (0,1,2,-1):continue
  kind=struct.unpack('>H',blob[:2])[0]
  if kind==0:raw=blob[2:]
  elif kind==1:
   sizes=struct.unpack('>'+str(h)+'H',blob[2:2+2*h]);offset=2+2*h;parts=[]
   for row_size in sizes:parts.append(packbits(blob[offset:offset+row_size]));offset+=row_size
   raw=b''.join(parts)
  elif kind==2:raw=zlib.decompress(blob[2:])
  else:raise ValueError(('unsupported compression',kind))
  assert len(raw)==w*h,(layer['name'],len(raw),w*h)
  planes[cid]=Image.frombytes('L',(w,h),raw)
 if layer['divider']==0 and w and h:
  assert layer['masklen']==0,('Layer mask needs Photoshop rendering',layer['name'])
  im=Image.merge('RGBA',[planes.get(c,Image.new('L',(w,h),255 if c==-1 else 0)) for c in (0,1,2,-1)])
  filename=f'{layer["index"]:02d}.png';im.save(OUT/filename);layer['file']=filename
root=[];stack=[root]
for layer in reversed(layers):
 if layer['divider']==3:stack.pop();continue
 stack[-1].append(layer)
 if layer['divider'] in (1,2):layer['children']=[];stack.append(layer['children'])
assert len(stack)==1
result=dict(source_sha256=hashlib.sha256(SOURCE.read_bytes()).hexdigest(),width=width,height=height,layers=layers,tree=root)
(OUT/'layers.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
for layer in layers:
 if 'file' in layer:print(layer['file'],layer['name'],layer['bounds'],'opacity',layer['opacity'],'blend',layer['blend'])
