package org.allbinary.game.scene3d;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import javax.imageio.ImageIO;

/** Build the dialogue texture from the source bitmap font and nine-slice panels. */
final class GDChoiceDialog {
    final String name;
    final String layer;
    final int x;
    final int y;
    final int width;
    final int height;
    final BufferedImage image;
    private final HashMap<Integer,HashMap<String,Integer>> glyphs=new HashMap<>();
    private final BufferedImage font;
    private final int[] yes;
    private final int[] no;
    int choice=-1;

    private static BufferedImage texture(final String file) throws IOException {
        return ImageIO.read(new ByteArrayInputStream(GDGlbMesh.bytes(file)));
    }

    private static void panel(final Graphics2D graphics,final BufferedImage art,final int x,final int y,
            final int width,final int height,final int edge) {
        final int margin=Math.min(edge,Math.min(art.getWidth(),art.getHeight())/2);
        final int[] u={0,margin,art.getWidth()-margin,art.getWidth()};
        final int[] v={0,margin,art.getHeight()-margin,art.getHeight()};
        final int[] dx={x,x+margin,x+width-margin,x+width};
        final int[] dy={y,y+margin,y+height-margin,y+height};
        for (int row=0;row<3;row++) {
            for (int col=0;col<3;col++) {
                graphics.drawImage(art,dx[col],dy[row],dx[col+1],dy[row+1],u[col],v[row],u[col+1],v[row+1],null);
            }
        }
    }

    private int measure(final String text,final int scale) {
        int width=0;
        for (final char c:text.toCharArray()) {
            final HashMap<String,Integer> glyph=this.glyphs.get((int)c);
            if (glyph!=null) { width+=glyph.get("xadvance")*scale; }
        }
        return width;
    }

    private void text(final Graphics2D graphics,final String value,int x,final int y,final int scale) {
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

    private void button(final Graphics2D graphics,final BufferedImage border,final int[] box,final String label) {
        GDChoiceDialog.panel(graphics,border,box[0],box[1],box[2],box[3],10);
        this.text(graphics,label,box[0]+(box[2]-this.measure(label,1))/2,box[1]+(box[3]-21)/2,1);
    }

    GDChoiceDialog(final String name,final String layer, final int x,final int y,final int width,final int height,
            final String background,final int margin,final String buttonArt,final String descriptor,final String font,
            final String message,final int scale,final String yes,final String no,final int[] positive,final int[] negative) throws IOException {
        this.name=name;
        this.layer=layer;
        this.x=x;
        this.y=y;
        this.width=width;
        this.height=height;
        this.yes=positive;
        this.no=negative;
        this.font=GDChoiceDialog.texture(font);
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
        this.image=new BufferedImage(width,height,BufferedImage.TYPE_INT_ARGB);
        final Graphics2D graphics=this.image.createGraphics();
        try {
            GDChoiceDialog.panel(graphics,GDChoiceDialog.texture(background),0,0,width,height,margin);
            this.text(graphics,message,margin+2,margin,scale);
            final BufferedImage border=GDChoiceDialog.texture(buttonArt);
            this.button(graphics,border,this.yes,yes);
            this.button(graphics,border,this.no,no);
        } finally { graphics.dispose(); }
    }

    private static boolean contains(final int[] box,final double x,final double y) {
        return x>=box[0] && x<box[0]+box[2] && y>=box[1] && y<box[1]+box[3];
    }

    void release(final double x,final double y) {
        if (GDChoiceDialog.contains(this.yes,x-this.x,y-this.y)) { this.choice=0; }
        else if (GDChoiceDialog.contains(this.no,x-this.x,y-this.y)) { this.choice=1; }
    }
}
