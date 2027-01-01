/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/** A vertical ScrollableText surface with a fixed track and a draggable thumb. */
@groovy.transform.CompileStatic
public final class GDScrollView {
    public static final GDScrollView EMPTY = new GDScrollView();

    private int width;

    private int height;

    private int track;

    private int thumb;

    private int stride;

    private int limit;

    private int[] pixels = new int[0];

    private int[] view = new int[0];

    private int pointer = -1;

    private int start;

    private int initial;

    private boolean thumbDrag;

    private boolean page;

    private volatile int offset;

    private GDScrollView() {
    }

    public GDScrollView(final String asset, final int width, final int height, final int track, final int thumb) throws Exception {
        final Image atlas = GDWorldImage.load(asset);
        this.@width = width;
        this.@height = height;
        this.@track = track;
        this.@thumb = thumb;
        this.@stride = atlas.getWidth();
        this.@limit = atlas.getHeight() - height;
        if (this.limit < 0 || this.stride < width + track || thumb > height) {
            throw new IllegalArgumentException(asset);
        }
        this.@pixels = new int[this.stride * atlas.getHeight()];
        this.@view = new int[width * height];
        atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight());
    }

    public int position() {
        return this.offset;
    }

    public int range() {
        return this.limit;
    }

    private int thumbY(final int position) {
        return this.limit == 0 ? 0 : Math.round(((float) (((float) (((float) position) * (this.height - this.thumb))) / this.limit)));
    }

    public void drag(final int id, final int x, final int y, final int currentY, final boolean released) {
        if (this.limit == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height) {
            return;
        }
        if (this.pointer == -1) {
            this.@pointer = id;
            this.@initial = this.offset;
            this.@start = y;
            this.@thumbDrag = this.track > 0 && x >= this.width - this.track;
            final int top = this.thumbY(this.offset);
            this.@page = this.thumbDrag && (y < top || y >= top + this.thumb);
        }
        if (this.pointer != id) {
            return;
        }
        if (this.page) {
            if (released) {
                this.@offset = currentY < this.thumbY(this.initial) ? 0 : this.limit;
            }
        } else {
            final int delta = currentY - this.start;
            final int change = this.thumbDrag ? Math.round(((float) (((float) (((float) delta) * this.limit)) / Math.max(1, this.height - this.thumb)))) : -delta;
            this.@offset = Math.max(0, Math.min(this.limit, this.initial + change));
        }
        if (released) {
            this.@pointer = -1;
        }
    }

    public void end() {
        this.@pointer = -1;
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        final int position = this.offset;
        final int top = this.thumbY(position);
        final int textWidth = this.width - this.track;
        for (int row = 0; row < this.height; row++) {
            final int dest = row * this.width;
            System.arraycopy(this.pixels, (position + row) * this.stride, this.view, dest, textWidth);
            if (this.track == 0) {
                continue;
            }
            System.arraycopy(this.pixels, row * this.stride + textWidth, this.view, dest + textWidth, this.track);
            if (row >= top && row < top + this.thumb) {
                final int start = (row - top) * this.stride + this.width;
                for (int col = 0; col < this.track; col++) {
                    final int color = this.pixels[start + col];
                    if ((color >>> 24) > 127) {
                        this.view[dest + textWidth + col] = color;
                    }
                }
            }
        }
        graphics.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true);
    }

}


