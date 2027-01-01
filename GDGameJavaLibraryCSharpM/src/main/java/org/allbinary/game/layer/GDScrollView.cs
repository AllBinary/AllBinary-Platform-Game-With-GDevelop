// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
public class GDScrollView
{
    public static readonly GDScrollView EMPTY = new GDScrollView();
    private int width;
    private int height;
    private int track;
    private int thumb;
    private int stride;
    private int limit;
    private int[] pixels = new int[0];
    private int[] view = new int[0];
    private int pointer = -1;
    private int start = 0;
    private int initial = 0;
    private bool thumbDrag = false;
    private bool page = false;
    private int offset = 0;
    private GDScrollView()
    {
    }

    public GDScrollView(string asset, int width, int height, int track, int thumb)
    {
        Image atlas = GDWorldImage.load(asset);
        this.width = width;
        this.height = height;
        this.track = track;
        this.thumb = thumb;
        this.stride = atlas.getWidth();
        this.limit = atlas.getHeight() - height;
        if (this.limit < 0 || this.stride < width + track || thumb > height) {
            throw new ArgumentException(asset);
        }
        this.pixels = new int[this.stride * atlas.getHeight()];
        this.view = new int[width * height];
        atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight());
    }

    public virtual int position()
    {
        return this.offset;
    }

    public virtual int range()
    {
        return this.limit;
    }

    private int thumbY(int position)
    {
        return (this.limit == 0 ? 0 : global::java.lang.JavaMath.round(((float) position) * ((float) (this.height - this.thumb)) / ((float) this.limit)));
    }

    public virtual void drag(int id, int x, int y, int currentY, bool released)
    {
        if (this.limit == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height) {
            return;
        }
        if (this.pointer == -1) {
            this.pointer = id;
            this.initial = this.offset;
            this.start = y;
            this.thumbDrag = this.track > 0 && x >= this.width - this.track;
            int top = this.thumbY(this.offset);
            this.page = this.thumbDrag && (y < top || y >= top + this.thumb);
        }
        if (this.pointer != id) {
            return;
        }
        if (this.page) {
            if (released) {
                this.offset = (currentY < this.thumbY(this.initial) ? 0 : this.limit);
            }
        } else {
            int delta = currentY - this.start;
            int change = (this.thumbDrag ? global::java.lang.JavaMath.round(((float) delta) * ((float) this.limit) / Math.Max(1, this.height - this.thumb)) : -delta);
            this.offset = Math.Max(0, Math.Min(this.limit, this.initial + change));
        }
        if (released) {
            this.pointer = -1;
        }
    }

    public virtual void end()
    {
        this.pointer = -1;
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        int position = this.offset;
        int top = this.thumbY(position);
        int textWidth = this.width - this.track;
        for (int row = 0; row < this.height; row++) {
            int dest = row * this.width;
            Array.Copy((Array) this.pixels, (position + row) * this.stride, (Array) this.view, dest, textWidth);
            if (this.track == 0) {
                continue;
            }
            Array.Copy((Array) this.pixels, row * this.stride + textWidth, (Array) this.view, dest + textWidth, this.track);
            if (row >= top && row < top + this.thumb) {
                int start = (row - top) * this.stride + this.width;
                for (int col = 0; col < this.track; col++) {
                    int color = this.pixels[start + col];
                    if ((color >>> 24) > 127) {
                        this.view[dest + textWidth + col] = color;
                    }
                }
            }
        }
        graphics.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true);
    }

}

