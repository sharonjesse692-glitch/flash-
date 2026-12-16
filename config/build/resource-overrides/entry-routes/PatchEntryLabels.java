import java.io.*;
import java.awt.Font;
import java.util.*;
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.tags.*;
import com.jpexs.decompiler.flash.tags.base.*;
public class PatchEntryLabels {
 public static void main(String[] args)throws Exception{
  SWF swf=new SWF(new FileInputStream(args[0]),false);
  Set<Integer> menu=new HashSet<>();swf.getCharacter(932).getNeededCharactersDeep(menu,new HashSet<>());
  FontTag ft=(FontTag)swf.getCharacter(227);
  Font font=Font.createFonts(new File("C:/Windows/Fonts/simsun.ttc"))[0].deriveFont(1024f);
  for(char c:"改装副官图鉴未配置".toCharArray())if(!ft.containsChar(c)&&!ft.addCharacter(c,font))throw new Exception("Cannot embed "+c);
  ft.setModified(true);
  int changed=0;
  for(Tag tag:swf.getTags())if(tag instanceof TextTag){
   TextTag text=(TextTag)tag;int id=((CharacterTag)tag).getCharacterId();String old=String.join("",text.getTexts());String value=null;
   if(menu.contains(id)){
    if(old.equals("技能"))value="改装";
    if(old.equals("公会"))value="副官";
    if(old.equals("排行"))value="图鉴";
   }
   if(id==841&&old.equals("车辆改装中心"))value="未配置";
   if(value!=null){String format=text.getFormattedText(false).text;
    if(!text.setFormattedText(null,format.replace(old,value),null))throw new Exception("Cannot update "+id);
    tag.setModified(true);changed++;System.out.println(id+": "+old+" -> "+value);
   }
  }
  if(changed!=4)throw new Exception("Expected exactly 4 labels; got "+changed);
  try(OutputStream out=new FileOutputStream(args[1])){swf.saveTo(out);}
 }
}
