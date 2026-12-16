import java.io.*;
import java.awt.Font;
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.tags.*;
import com.jpexs.decompiler.flash.tags.base.*;

// 仅修改原 UI 资源的两个文字定义，沿用原字体、色值与位置。
public class PatchNavigationText {
 public static void main(String[] args) throws Exception {
  SWF swf = new SWF(new FileInputStream(args[0]), false);
  FontTag vipFont=null, arenaFont=null;
  DefineEditTextTag arena=null;
  StaticTextTag vip=null;
  for(Tag t:swf.getTags()) {
   if(t instanceof FontTag) {
    FontTag f=(FontTag)t;
    if(f.getCharacterId()==843)vipFont=f;
    if(f.getCharacterId()==227)arenaFont=f;
   }
   if(t instanceof DefineEditTextTag && ((DefineEditTextTag)t).characterID==841)arena=(DefineEditTextTag)t;
   if(t instanceof StaticTextTag && ((StaticTextTag)t).getCharacterId()==844)vip=(StaticTextTag)t;
  }
  if(vipFont==null || arenaFont==null || arena==null || vip==null)throw new Exception("Missing original navigation tags");
  for(FontTag f:new FontTag[]{vipFont,arenaFont}) {
   String label=f==vipFont?"高难  绝境轮回":"车辆改装中心";
   System.out.println("font "+f.getCharacterId()+" "+f.getFontName()+" system="+f.getSystemFontNameNoDefault());
   String system=f.getSystemFontNameNoDefault();
   Font font;
   if(system==null && f.getFontName().equals("宋体")) {
    font=Font.createFonts(new File("C:/Windows/Fonts/simsun.ttc"))[0].deriveFont(1024f);
   } else if(system!=null)font=new Font(system,Font.PLAIN,1024);
   else throw new Exception("Original font not installed");
   for(char c:label.toCharArray())if(!f.containsChar(c)) {
    if(!font.canDisplay(c) || !f.addCharacter(c,font))throw new Exception("Cannot embed glyph "+c);
   }
   f.setModified(true);
  }
  arena.initialText="<p align=\"left\"><font face=\"宋体\" size=\"19\" color=\"#ffff00\" letterSpacing=\"0.00\" kerning=\"1\">车辆改装中心</font></p>";
  arena.setModified(true);
  String formatted="[\nxmin 960\nymin 0\nxmax 4100\nymax 440\ntranslatex 960\n][\nfont 843\nheight 380\nletterspacing 0\ncolor #fcff9900\ny 350\n]高难  绝境轮回";
  if(!vip.setFormattedText(null,formatted,null))throw new Exception("Cannot update static VIP label");
  vip.setModified(true);
  try(OutputStream out=new FileOutputStream(args[1])){swf.saveTo(out);}
  System.out.println("Patched navigation labels; original styles retained");
 }
}
