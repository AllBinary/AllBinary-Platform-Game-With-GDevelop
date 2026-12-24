package org.allbinary.game.layer;

import java.util.Arrays;
import javax.microedition.lcdui.Graphics;

/** Inverse-square samples in scene space. Render and collision share the same threshold contour. */
public final class GDMarchingField {
    public static final GDMarchingField EMPTY = new GDMarchingField(0,0,1,1);
    private final int cellWidth;
    private final int cellHeight;
    private final double[][] values;
    private final int width;
    private final int height;
    private int[] runs = new int[0];
    private int[] bounds = new int[0];
    private boolean dirty;
    private boolean hitboxesDirty;
    private int[] pixels = new int[0];
    private int fill;
    private int firstRow;
    private int lastRow;

    public void setFill(final int red, final int green, final int blue, final int alpha) {
        this.fill = (alpha << 24) | (red << 16) | (green << 8) | blue;
        this.pixels = new int[this.width*this.height];
    }

    public void clear() {
        for (final double[] row : this.values) { Arrays.fill(row,0.0); }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    public GDMarchingField(final int width, final int height, final int cellWidth, final int cellHeight) {
        this.width = width;
        this.height = height;
        this.cellWidth = Math.max(1,cellWidth);
        this.cellHeight = Math.max(1,cellHeight);
        this.values = new double[1+(height+this.cellHeight-1)/this.cellHeight][1+(width+this.cellWidth-1)/this.cellWidth];
    }

    public void stroke(final double startX, final double startY, final double endX, final double endY,
            final double radius, final double cap, final boolean erase) {
        this.stroke(startX,startY,endX,endY,radius,cap,erase,false);
    }

    public void stroke(final double startX, final double startY, final double endX, final double endY,
            final double radius, final double cap, final boolean erase, final boolean additive) {
        if (radius <= 0 || this == GDMarchingField.EMPTY) { return; }
        final double dx = endX-startX;
        final double dy = endY-startY;
        final double length2 = dx*dx + dy*dy;
        final double r2 = radius*radius;
        final double reach = cap <= 0 ? Double.POSITIVE_INFINITY : cap*radius;
        final int firstX = Math.max(0,(int)Math.ceil((Math.min(startX,endX)-reach)/this.cellWidth));
        final int lastX = Math.min(this.values[0].length-1,(int)Math.floor((Math.max(startX,endX)+reach)/this.cellWidth));
        final int firstY = Math.max(0,(int)Math.ceil((Math.min(startY,endY)-reach)/this.cellHeight));
        final int lastY = Math.min(this.values.length-1,(int)Math.floor((Math.max(startY,endY)+reach)/this.cellHeight));
        for (int row=firstY; row<=lastY; row++) {
            final double y = row*this.cellHeight-startY;
            for (int col=firstX; col<=lastX; col++) {
                final double x = col*this.cellWidth-startX;
                final double t = length2 == 0 ? 0 : Math.max(0,Math.min(1,(x*dx+y*dy)/length2));
                final double a = x-t*dx;
                final double b = y-t*dy;
                final double d2 = a*a+b*b;
                if (cap > 0 && d2 > cap*cap*r2) { continue; }
                final double old = this.values[row][col];
                final double strength = r2/Math.max(d2,0.000001);
                final double value = erase ? Math.min(old,d2/r2) : additive ? old+strength : Math.max(old,strength);
                if (old != value) {
                    this.values[row][col] = value;
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }

    private int[] spans(final boolean vertical) {
        final int across = vertical ? this.height : this.width;
        final int along = vertical ? this.width : this.height;
        final int step = vertical ? this.cellHeight : this.cellWidth;
        final int stride = vertical ? this.cellWidth : this.cellHeight;
        final int axis = vertical ? 1 : 0;
        final int cells = (across+step-1)/step;
        int[] result = new int[128];
        int size = 0;
        for (int offset=0; offset<along; offset+=2) {
            final int index = offset/stride;
            final double fraction = (offset%stride+0.5)/stride;
            int start = -1;
            double previous = 0;
            for (int i=0; i<=cells; i++) {
                final double lo = vertical ? this.values[i][index] : this.values[index][i];
                final double hi = vertical ? this.values[i][index+1] : this.values[index+1][i];
                final double value = lo+(hi-lo)*fraction;
                final boolean inside = value >= 1;
                if (inside != (previous >= 1) || (inside && i == cells)) {
                    final int edge;
                    if (inside && previous >= 1) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        edge = Math.min(across,(int)Math.round((i-1+(1-previous)/(value-previous))*step));
                    }
                    if (inside && previous < 1) { start = edge; }
                    if (!inside || i == cells) {
                        if (size+4 > result.length) { result = Arrays.copyOf(result,result.length*2); }
                        final int end = inside ? across : edge;
                        final int thickness = Math.min(2,along-offset);
                        if (end == start) { previous = value; continue; }
                        // Merge adjacent equal strips into one rectangle on flat surfaces.
                        if (size >= 4 && result[size-4+axis] == start
                                && result[size-2+axis] == end-start
                                && result[size-3-axis] + result[size-1-axis] == offset) {
                            result[size-1-axis] += thickness;
                            previous = value;
                            continue;
                        }
                        result[size++] = vertical ? offset : start;
                        result[size++] = vertical ? start : offset;
                        result[size++] = vertical ? thickness : end-start;
                        result[size++] = vertical ? end-start : thickness;
                    }
                }
                previous = value;
            }
        }
        return Arrays.copyOf(result,size);
    }

    public void draw() {
        if (this.dirty) {
            this.runs = this.spans(false);
            if (this.pixels.length > 0) {
                Arrays.fill(this.pixels,0);
                this.firstRow = this.height;
                this.lastRow = 0;
                for (int i=0; i<this.runs.length; i+=4) {
                    final int top = this.runs[i+1];
                    final int bottom = top+this.runs[i+3];
                    this.firstRow = Math.min(this.firstRow,top);
                    this.lastRow = Math.max(this.lastRow,bottom);
                    for (int y=top; y<bottom; y++) {
                        final int start = this.width*y + this.runs[i];
                        Arrays.fill(this.pixels,start,start+this.runs[i+2],this.fill);
                    }
                }
            }
            this.dirty = false;
        }
    }

    public void updateHitboxes() {
        if (this.hitboxesDirty) {
            this.bounds = this.spans(true);
            this.hitboxesDirty = false;
        }
    }
    public int[] hitboxes() { return this.bounds; }

    public void paintFill(final Graphics graphics) {
        if (this.lastRow > this.firstRow) {
            graphics.drawRGB(this.pixels,this.firstRow*this.width,this.width,0,this.firstRow,
                    this.width,this.lastRow-this.firstRow,true);
        }
    }

    public void paint(final Graphics graphics, final GDWorldImage image, final int x, final int y) {
        final int[] spans = this.runs;
        for (int i=0; i<spans.length; i+=4) {
            image.region(graphics,x,y,spans[i],spans[i+1],spans[i+2],spans[i+3]);
        }
    }
}
