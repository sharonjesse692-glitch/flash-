import java.io.*;import java.nio.file.*;import javax.imageio.ImageIO;
import com.jpexs.decompiler.flash.SWF;import com.jpexs.decompiler.flash.tags.*;import com.jpexs.decompiler.flash.tags.base.*;import com.jpexs.decompiler.flash.types.*;import com.jpexs.decompiler.flash.importers.ShapeImporter;
public class PatchLieutenantProtocol{
 public static void main(String[] a)throws Exception{
  SWF s=new SWF(new FileInputStream(a[0]),false);DefineSpriteTag shared=null;
  for(Tag t:s.getTags()) if(t instanceof SymbolClassTag) { SymbolClassTag z=(SymbolClassTag)t; for(int i=0;i<z.names.size();i++) if(z.names.get(i).equals("green_chip")) shared=(DefineSpriteTag)s.getCharacter(z.tags.get(i)); }
  if(shared==null) throw new IOException("green_chip not found");
  int frames=shared.frameCount,idx=0;for(var t:s.getTags()){if(t==shared)break;idx++;}
  var image=ImageIO.read(new File(a[1]));DefineShapeTag shape=new DefineShapeTag(s);shape.shapeId=s.getNextCharacterId();shape.shapeBounds=new RECT(0,image.getWidth()*20,0,image.getHeight()*20);int shapeId=shape.shapeId;s.addTag(idx,shape);
  shape.setTimelined(s);new ShapeImporter().importImage(shape,Files.readAllBytes(Path.of(a[1])));
  while(shared.getTags().size()>0)shared.removeTag(0);
  PlaceObject2Tag place=new PlaceObject2Tag(s);place.placeFlagHasCharacter=true;place.characterId=shapeId;place.depth=1;place.placeFlagHasMatrix=true;place.matrix=new MATRIX();shared.addTag(place);
  for(int i=0;i<frames;i++)shared.addTag(new ShowFrameTag(s));
  shared.setModified(true);shared.resetTimeline();
  try(OutputStream out=new FileOutputStream(a[2])){s.saveTo(out);}
  System.out.println("Protocol uses retired green_chip; frames="+frames+"; single PNG shape="+shapeId+"; pixels="+image.getWidth()+"x"+image.getHeight());
 }
}
