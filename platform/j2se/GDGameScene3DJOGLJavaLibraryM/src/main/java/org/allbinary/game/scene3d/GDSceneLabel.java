package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import java.awt.Color;
import java.awt.Font;
import java.awt.FontFormatException;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.nio.ByteBuffer;

/** A text layer generated from the project's font and text properties. */
final class GDSceneLabel {
    final String name;
    double x;
    final double y;
    private final Font font;
    private final Color tint;
    final BufferedImage bitmap;
    String text="";
    private GDSceneBitmapFont[] bitmapFonts=new GDSceneBitmapFont[0];
    private int bitmapScale=1;
    private boolean changed;
    boolean centered;
    String layer="";

    private static Font openFont(final String font, final double size) throws Exception {
        if (!font.isEmpty()) {
            try {
                return Font.createFont(Font.TRUETYPE_FONT,new ByteArrayInputStream(GDGlbMesh.bytes(font))).deriveFont((float)size);
            } catch (final FontFormatException malformed) {
                System.out.println("Using system sans serif for "+font+" ("+malformed.getMessage()+")");
            }
        }
        return new Font(Font.SANS_SERIF,Font.PLAIN,(int)size);
    }

    GDSceneLabel(final String name,final double x,final double y,final String font,final double size,final String color,final String value) throws Exception {
        this(name,x,y,font,size,color,value,0,false);
    }

    GDSceneLabel(final String name,final double x,final double y,final String font,final double size,final String color,
            final String value,final double width,final boolean centered) throws Exception {
        this.name=name;
        this.centered=centered;
        this.x=x;
        this.y=y;
        this.font=GDSceneLabel.openFont(font,size);
        final float[] rgb=GDLighting3D.color(color);
        this.tint=new Color(rgb[0],rgb[1],rgb[2]);
        final String[] lines=value.split("\n",-1);
        double pixels=Math.max(width,size*16);
        for (final String line : lines) { pixels=Math.max(pixels,size*line.length()); }
        this.bitmap=new BufferedImage((int)Math.ceil(pixels),(int)Math.ceil(size*1.75*lines.length),BufferedImage.TYPE_INT_ARGB);
        this.update(value);
    }

    GDSceneLabel(final String name,final double x,final double y,final String descriptor,final String atlas,
            final int scale,final String color,final String value) throws Exception {
        this(name,x,y,"",24.0*scale,color,"");
        this.bitmapFonts=new GDSceneBitmapFont[]{new GDSceneBitmapFont(descriptor,atlas)};
        this.bitmapScale=scale;
        this.update(value);
    }

    void centerAt(final double x) {
        this.x=x;
        if (!this.centered) {
            this.centered=true;
            final String value=this.text;
            this.text="";
            this.update(value);
        }
    }

    double textWidth(final String value) {
        final Graphics2D graphics=this.bitmap.createGraphics();
        try { return graphics.getFontMetrics(this.font).stringWidth(value); }
        finally { graphics.dispose(); }
    }
    void update(final String value) {
        if (this.text.equals(value)) { return; }
        this.text=value;
        final Graphics2D graphics=this.bitmap.createGraphics();
        try {
            graphics.setBackground(new Color(0,0,0,0));
            graphics.clearRect(0,0,this.bitmap.getWidth(),this.bitmap.getHeight());
            if (this.bitmapFonts.length>0) {
                int baseline=0;
                for (final String line : value.split("\n",-1)) {
                    final int left=this.centered ? (this.bitmap.getWidth()-this.bitmapFonts[0].measure(line,this.bitmapScale))/2 : 0;
                    this.bitmapFonts[0].text(graphics,line,left,baseline,this.bitmapScale);
                    baseline+=24*this.bitmapScale;
                }
                this.changed=true;
                return;
            }
            graphics.setFont(this.font);
            graphics.setColor(this.tint);
            graphics.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING,RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            int y=graphics.getFontMetrics().getAscent();
            for (final String line : this.text.split("\n",-1)) {
                final int left=this.centered?(this.bitmap.getWidth()-graphics.getFontMetrics().stringWidth(line))/2:0;
                graphics.drawString(line,left,y);
                y+=Math.min(graphics.getFontMetrics().getHeight(),Math.round(this.font.getSize2D()*1.1f));
            }
            this.changed=true;
        } finally { graphics.dispose(); }
    }

    void refresh(final GL2 gl,final int texture) {
        if (!this.changed) { return; }
        final int w=this.bitmap.getWidth();
        final int h=this.bitmap.getHeight();
        final ByteBuffer bytes=ByteBuffer.allocateDirect(w*h*4);
        for (int y=0;y<h;y++) {
            for (int x=0;x<w;x++) {
                final int argb=this.bitmap.getRGB(x,y);
                bytes.put((byte)(argb>>16)).put((byte)(argb>>8)).put((byte)argb).put((byte)(argb>>24));
            }
        }
        bytes.rewind();
        gl.glBindTexture(GL.GL_TEXTURE_2D,texture);
        gl.glTexSubImage2D(GL.GL_TEXTURE_2D,0,0,0,w,h,GL.GL_RGBA,GL.GL_UNSIGNED_BYTE,bytes);
        this.changed=false;
    }
}
