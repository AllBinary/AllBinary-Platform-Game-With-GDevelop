package org.allbinary.game.scene3d;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import javax.imageio.ImageIO;

/** Glyph metrics and atlas shared by bitmap labels and dialogue panels. */
final class GDSceneBitmapFont {
    private final HashMap<Integer,HashMap<String,Integer>> glyphs=new HashMap<>();
    private final BufferedImage font;

    GDSceneBitmapFont(final String descriptor,final String font) throws IOException {
        this.font=ImageIO.read(new ByteArrayInputStream(GDGlbMesh.bytes(font)));
        final String data=new String(GDGlbMesh.bytes(descriptor),StandardCharsets.UTF_8);
        for (final String line : data.split("\n")) {
            if (!line.startsWith("char ")) { continue; }
            final HashMap<String,Integer> item=new HashMap<>();
            for (final String pair : line.trim().split(" +")) {
                final int separator=pair.indexOf('=');
                if (separator<1) { continue; }
                item.put(pair.substring(0,separator),(int)Math.round(Double.parseDouble(pair.substring(separator+1))));
            }
            this.glyphs.put(item.get("id"),item);
        }
    }

    int measure(final String text,final int scale) {
        int width=0;
        for (final char c:text.toCharArray()) {
            final HashMap<String,Integer> glyph=this.glyphs.get((int)c);
            if (glyph!=null) { width+=glyph.get("xadvance")*scale; }
        }
        return width;
    }

    void text(final Graphics2D graphics,final String value,int x,final int y,final int scale) {
        for (final char c : value.toCharArray()) {
            final HashMap<String,Integer> glyph=this.glyphs.get((int)c);
            if (glyph==null) { continue; }
            final int u=glyph.get("x");
            final int v=glyph.get("y");
            final int left=x+glyph.get("xoffset")*scale;
            final int top=y+glyph.get("yoffset")*scale;
            final int w=glyph.get("width");
            final int h=glyph.get("height");
            graphics.drawImage(this.font,left,top,left+w*scale,top+h*scale,u,v,u+w,v+h,null);
            x+=glyph.get("xadvance")*scale;
        }
    }

}