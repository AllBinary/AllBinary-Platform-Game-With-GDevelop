// Generated Code Do Not Modify
// package org.allbinary.game.layer

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
class GDScrollView : JObjectBase
{
    int width_GDScrollView;
    int height_GDScrollView;
    int track_GDScrollView;
    int thumb_GDScrollView;
    int stride_GDScrollView;
    int limit_GDScrollView;
    int[]@ pixels_GDScrollView;
    int[]@ view_GDScrollView;
    int pointer_GDScrollView;
    int start_GDScrollView;
    int initial_GDScrollView;
    bool thumbDrag_GDScrollView;
    bool page_GDScrollView;
    int offset_GDScrollView;

    // Java field initializers run after the super constructor
    void jfields_GDScrollView()
    {
    
    
    
    
    
    
    @this.pixels_GDScrollView = array<int>(0);
    @this.view_GDScrollView = array<int>(0);
    this.pointer_GDScrollView = -1;
    
    
    
    
    
    }
    

    GDScrollView@ jinit_GDScrollView()
    {
        this.jfields_GDScrollView();
        return this;
    }
    

    GDScrollView@ jinit_GDScrollView(string asset, int width, int height, int track, int thumb)
    {
        this.jfields_GDScrollView();
        Image@ atlas = GDWorldImage::load(asset);
        this.width_GDScrollView = width;
        this.height_GDScrollView = height;
        this.track_GDScrollView = track;
        this.thumb_GDScrollView = thumb;
        this.stride_GDScrollView = atlas.getWidth();
        this.limit_GDScrollView = atlas.getHeight() - height;
        if (this.limit_GDScrollView < 0 || this.stride_GDScrollView < width + track || thumb > height) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException(asset));
        }
        @this.pixels_GDScrollView = array<int>(this.stride_GDScrollView * atlas.getHeight());
        @this.view_GDScrollView = array<int>(width * height);
        auto jo1 = this.pixels_GDScrollView; atlas.getRGB(jo1, 0, this.stride_GDScrollView, 0, 0, this.stride_GDScrollView, atlas.getHeight());
        return this;
    }
    

    int position()
    {
        return this.offset_GDScrollView;
    }
    

    int range()
    {
        return this.limit_GDScrollView;
    }
    

    int thumbY(int position)
    {
        return (this.limit_GDScrollView == 0 ? 0 : Math::round((float(this.limit_GDScrollView) == 0 ? jdiv(float(this.limit_GDScrollView), float(position) * float((this.height_GDScrollView - this.thumb_GDScrollView))) : float(position) * float((this.height_GDScrollView - this.thumb_GDScrollView)) / float(this.limit_GDScrollView))));
    }
    

    void drag(int id, int x, int y, int currentY, bool released)
    {
        if (this.limit_GDScrollView == 0 || x < 0 || y < 0 || x >= this.width_GDScrollView || y >= this.height_GDScrollView) {
            return;
        }
        if (this.pointer_GDScrollView == -1) {
            this.pointer_GDScrollView = id;
            this.initial_GDScrollView = this.offset_GDScrollView;
            this.start_GDScrollView = y;
            this.thumbDrag_GDScrollView = this.track_GDScrollView > 0 && x >= this.width_GDScrollView - this.track_GDScrollView;
            int top = this.thumbY(this.offset_GDScrollView);
            this.page_GDScrollView = this.thumbDrag_GDScrollView && (y < top || y >= top + this.thumb_GDScrollView);
        }
        if (this.pointer_GDScrollView != id) {
            return;
        }
        if (this.page_GDScrollView) {
            if (released) {
                this.offset_GDScrollView = (currentY < this.thumbY(this.initial_GDScrollView) ? 0 : this.limit_GDScrollView);
            }
        } else {
            int delta = currentY - this.start_GDScrollView;
            int change = (this.thumbDrag_GDScrollView ? Math::round(float(delta) * float(this.limit_GDScrollView) / Math::max(1, this.height_GDScrollView - this.thumb_GDScrollView)) : -delta);
            this.offset_GDScrollView = Math::max(0, Math::min(this.limit_GDScrollView, this.initial_GDScrollView + change));
        }
        if (released) {
            this.pointer_GDScrollView = -1;
        }
    }
    

    void end()
    {
        this.pointer_GDScrollView = -1;
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        int position = this.offset_GDScrollView;
        int top = this.thumbY(position);
        int textWidth = this.width_GDScrollView - this.track_GDScrollView;
        for (int row = 0; row < this.height_GDScrollView; row++) {
            int dest = row * this.width_GDScrollView;
            System::arraycopy(@this.pixels_GDScrollView, (position + row) * this.stride_GDScrollView, @this.view_GDScrollView, dest, textWidth);
            if (this.track_GDScrollView == 0) {
                continue;
            }
            System::arraycopy(@this.pixels_GDScrollView, row * this.stride_GDScrollView + textWidth, @this.view_GDScrollView, dest + textWidth, this.track_GDScrollView);
            if (row >= top && row < top + this.thumb_GDScrollView) {
                int start = (row - top) * this.stride_GDScrollView + this.width_GDScrollView;
                for (int col = 0; col < this.track_GDScrollView; col++) {
                    int color = this.pixels_GDScrollView[start + col];
                    if ((color >> 24) > 127) {
                        this.view_GDScrollView[dest + textWidth + col] = color;
                    }
                }
            }
        }
        graphics.drawRGB(this.view_GDScrollView, 0, this.width_GDScrollView, x, y, this.width_GDScrollView, this.height_GDScrollView, true);
    }
}

namespace GDScrollView
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDScrollView().jinit_GDScrollView();
    }

    GDScrollView@ jcell_EMPTY;
    GDScrollView@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDScrollView@ value) property { jclinit(); @jcell_EMPTY = value; }
}

