package org.allbinary.game.scene3d;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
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
    private final GDSceneBitmapFont glyphs;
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

    private void button(final Graphics2D graphics,final BufferedImage border,final int[] box,final String label) {
        GDChoiceDialog.panel(graphics,border,box[0],box[1],box[2],box[3],10);
        this.glyphs.text(graphics,label,box[0]+(box[2]-this.glyphs.measure(label,1))/2,box[1]+(box[3]-21)/2,1);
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
        this.glyphs=new GDSceneBitmapFont(descriptor,font);
        this.image=new BufferedImage(width,height,BufferedImage.TYPE_INT_ARGB);
        final Graphics2D graphics=this.image.createGraphics();
        try {
            GDChoiceDialog.panel(graphics,GDChoiceDialog.texture(background),0,0,width,height,margin);
            this.glyphs.text(graphics,message,margin+2,margin,scale);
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
