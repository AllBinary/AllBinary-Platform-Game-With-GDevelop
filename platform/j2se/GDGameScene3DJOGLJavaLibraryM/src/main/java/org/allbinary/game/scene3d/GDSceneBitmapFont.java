package org.allbinary.game.scene3d;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import javax.imageio.ImageIO;

/** Glyph metrics and atlas shared by bitmap labels and dialogue panels. */
final class GDSceneBitmapFont extends GDSceneGlyphs {
    private final BufferedImage font;

    GDSceneBitmapFont(final String descriptor,final String font) throws IOException {
        super(new String(GDGlbMesh.bytes(descriptor),StandardCharsets.UTF_8));
        this.font=ImageIO.read(new ByteArrayInputStream(GDGlbMesh.bytes(font)));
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