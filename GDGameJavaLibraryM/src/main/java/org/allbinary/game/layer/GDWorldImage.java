package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/** Unscaled single-frame scene images, projected around the sprite center. */
public final class GDWorldImage {
    private final Image source;
    private final int width;
    private final int height;
    private int[] original = new int[0];
    private int[] rotated = new int[0];
    private int lastWidth;
    private int lastHeight;
    private int lastAngle = -1;

    public GDWorldImage(final String resource) throws Exception {
        this.source = Image.createImage("/"+resource);
        this.width = this.source.getWidth();
        this.height = this.source.getHeight();
    }

    public void tile(final Graphics graphics, final int x, final int y, final int w, final int h,
            final int offsetX, final int offsetY) {
        final int left = Math.max(x,graphics.getClipX());
        final int top = Math.max(y,graphics.getClipY());
        final int right = Math.min(x+w,graphics.getClipX()+graphics.getClipWidth());
        final int bottom = Math.min(y+h,graphics.getClipY()+graphics.getClipHeight());
        for (int row=top;row<bottom;) {
            final int sy = Math.floorMod(row-y+offsetY,this.height);
            final int rows = Math.min(this.height-sy,bottom-row);
            for (int col=left;col<right;) {
                final int sx = Math.floorMod(col-x+offsetX,this.width);
                final int columns = Math.min(this.width-sx,right-col);
                graphics.drawRegion(this.source,sx,sy,columns,rows,0,col,row,Graphics.LEFT|Graphics.TOP);
                col += columns;
            }
            row += rows;
        }
    }

    public void draw(final Graphics graphics, final int x, final int y, final int angle, final int w, final int h) {
        if (w<=0 || h<=0) { return; }
        final int heading = Math.floorMod(angle,360);
        if ((heading == 0 && w==this.width && h==this.height) || (long)w*h>1048576) {
            final int left = Math.max(x,graphics.getClipX());
            final int top = Math.max(y,graphics.getClipY());
            final int right = Math.min(x+this.width,graphics.getClipX()+graphics.getClipWidth());
            final int bottom = Math.min(y+this.height,graphics.getClipY()+graphics.getClipHeight());
            if (left<right && top<bottom) {
                graphics.drawRegion(this.source,left-x,top-y,right-left,bottom-top,0,left,top,Graphics.LEFT|Graphics.TOP);
            }
            return;
        }
        final int side = (int)Math.ceil(Math.hypot(w,h));
        final int drawX = x+(w-side)/2;
        final int drawY = y+(h-side)/2;
        if (drawX+side<=graphics.getClipX() || drawY+side<=graphics.getClipY()
                || drawX>=graphics.getClipX()+graphics.getClipWidth() || drawY>=graphics.getClipY()+graphics.getClipHeight()) { return; }
        if (this.original.length==0) {
            this.original = new int[this.width*this.height];
            this.source.getRGB(this.original,0,this.width,0,0,this.width,this.height);
        }
        if (this.rotated.length!=side*side) { this.rotated = new int[side*side]; }
        if (this.lastAngle!=heading || this.lastWidth!=w || this.lastHeight!=h) {
            final double cos = Math.cos(Math.toRadians(heading));
            final double sin = Math.sin(Math.toRadians(heading));
            for (int row=0;row<side;row++) {
                final double dy = row+0.5-side*0.5;
                for (int col=0;col<side;col++) {
                    final double dx = col+0.5-side*0.5;
                    final int sx = (int)Math.floor(this.width*0.5+(cos*dx+sin*dy)*this.width/w);
                    final int sy = (int)Math.floor(this.height*0.5+(-sin*dx+cos*dy)*this.height/h);
                    this.rotated[row*side+col] = sx<0 || sy<0 || sx>=this.width || sy>=this.height
                            ? 0 : this.original[sy*this.width+sx];
                }
            }
            this.lastWidth=w;
            this.lastHeight=h;
            this.lastAngle=heading;
        }
        graphics.drawRGB(this.rotated,0,side,drawX,drawY,side,side,true);
    }
}
