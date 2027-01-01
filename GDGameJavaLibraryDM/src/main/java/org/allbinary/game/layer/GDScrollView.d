// Generated Code Do Not Modify
module org_allbinary_game_layer_GDScrollView;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDWorldImage;

//A vertical ScrollableText surface with a fixed track and a draggable thumb.
final class GDScrollView : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private int track; alias track_jfield = track;
    private int thumb; alias thumb_jfield = thumb;
    private int stride; alias stride_jfield = stride;
    private int limit; alias limit_jfield = limit;
    private int[] pixels; alias pixels_jfield = pixels;
    private int[] view; alias view_jfield = view;
    private int pointer = -1; alias pointer_jfield = pointer;
    private int start; alias start_jfield = start;
    private int initial; alias initial_jfield = initial;
    private bool thumbDrag; alias thumbDrag_jfield = thumbDrag;
    private bool page; alias page_jfield = page;
    private int offset; alias offset_jfield = offset;
    private static __gshared GDScrollView jcell_EMPTY;
    static ref GDScrollView EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDScrollView();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDScrollView()
{
    this.pixels = jnewArray!(int[])(0);
    this.view = jnewArray!(int[])(0);
}
    

    this()
    {
        this.jfields_GDScrollView();
    }
    

    this(string asset, int width, int height, int track, int thumb)
    {
        this.jfields_GDScrollView();
        Image atlas = GDWorldImage.load(asset);
        this.width = width;
        this.height = height;
        this.track = track;
        this.thumb = thumb;
        this.stride = atlas.getWidth();
        this.limit = atlas.getHeight() - height;
        if (this.limit < 0 || this.stride < width + track || thumb > height) {
            throw jthrowable(new JIllegalArgumentException(asset));
        }
        this.pixels = jnewArray!(int[])(this.stride * atlas.getHeight());
        this.view = jnewArray!(int[])(width * height);
        atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight());
    }
    

    int position()
    {
        return this.offset;
    }
    

    int range()
    {
        return this.limit;
    }
    

    private int thumbY(int position)
    {
        return (this.limit == 0 ? 0 : Math.round(cast(float) (position) * cast(float) ((this.height - this.thumb)) / cast(float) (this.limit)));
    }
    

    void drag(int id, int x, int y, int currentY, bool released)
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
            int change = (this.thumbDrag ? Math.round(cast(float) (delta) * cast(float) (this.limit) / Math.max(1, this.height - this.thumb)) : -delta);
            this.offset = Math.max(0, Math.min(this.limit, this.initial + change));
        }
        if (released) {
            this.pointer = -1;
        }
    }
    

    void end()
    {
        this.pointer = -1;
    }
    

    void paint(Graphics graphics, int x, int y)
    {
        int position = this.offset;
        int top = this.thumbY(position);
        int textWidth = this.width - this.track;
        for (int row = 0; row < this.height; row++) {
            int dest = row * this.width;
            System.arraycopy(this.pixels, (position + row) * this.stride, this.view, dest, textWidth);
            if (this.track == 0) {
                continue;
            }
            System.arraycopy(this.pixels, row * this.stride + textWidth, this.view, dest + textWidth, this.track);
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

