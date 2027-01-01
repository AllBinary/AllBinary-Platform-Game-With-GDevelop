// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
class GDStrokeSurface : JObjectBase
{
    int stride_GDStrokeSurface;
    int rows_GDStrokeSurface;
    int[]@ pixels_GDStrokeSurface;
    int left_GDStrokeSurface;
    int top_GDStrokeSurface;
    int right_GDStrokeSurface;
    int bottom_GDStrokeSurface;
    int color_GDStrokeSurface;

    // Java field initializers run after the super constructor
    void jfields_GDStrokeSurface()
    {
    
    
    
    
    
    
    
    this.color_GDStrokeSurface = int(0xff000000);
    }
    

    GDStrokeSurface@ jinit_GDStrokeSurface(int width, int height)
    {
        this.jfields_GDStrokeSurface();
        this.stride_GDStrokeSurface = width;
        this.rows_GDStrokeSurface = height;
        @this.pixels_GDStrokeSurface = array<int>(width * height);
        this.left_GDStrokeSurface = width;
        this.top_GDStrokeSurface = height;
        return this;
    }
    

    int width()
    {
        return Math::max(0, this.right_GDStrokeSurface - this.left_GDStrokeSurface);
    }
    

    int height()
    {
        return Math::max(0, this.bottom_GDStrokeSurface - this.top_GDStrokeSurface);
    }
    

    int left()
    {
        return this.left_GDStrokeSurface;
    }
    

    int top()
    {
        return this.top_GDStrokeSurface;
    }
    

    void setColor(int rgb)
    {
        if (this !is GDStrokeSurface::EMPTY) {
            this.color_GDStrokeSurface = int(0xff000000) | rgb;
        }
    }
    

    void clear()
    {
        if (this.width() == 0) {
            return;
        }
        for (int y = this.top_GDStrokeSurface; y < this.bottom_GDStrokeSurface; y++) {
            Arrays::fill(this.pixels_GDStrokeSurface, y * this.stride_GDStrokeSurface + this.left_GDStrokeSurface, y * this.stride_GDStrokeSurface + this.right_GDStrokeSurface, 0);
        }
        this.left_GDStrokeSurface = this.stride_GDStrokeSurface;
        this.right_GDStrokeSurface = 0;
        this.top_GDStrokeSurface = this.rows_GDStrokeSurface;
        this.bottom_GDStrokeSurface = 0;
    }
    

    void stroke(double x1, double y1, double x2, double y2, double diameter)
    {
        if (diameter <= 0.0 || this is GDStrokeSurface::EMPTY) {
            return;
        }
        double radius = Math::max(0.5, diameter / 2.0);
        int minX = Math::max(0, int(jdoubleToInt(Math::floor(Math::min(x1, x2) - radius))));
        int minY = Math::max(0, int(jdoubleToInt(Math::floor(Math::min(y1, y2) - radius))));
        int maxX = Math::min(this.stride_GDStrokeSurface - 1, int(jdoubleToInt(Math::ceil(Math::max(x1, x2) + radius))));
        int maxY = Math::min(this.rows_GDStrokeSurface - 1, int(jdoubleToInt(Math::ceil(Math::max(y1, y2) + radius))));
        double dx = x2 - x1;
        double dy = y2 - y1;
        double squared = dx * dx + dy * dy;
        for (int y = minY; y <= maxY; y++) {
            for (int x = minX; x <= maxX; x++) {
                double t = (squared == 0.0 ? 0 : Math::max(0, Math::min(1, (squared == 0 ? jdiv(squared, ((double(x) - x1) * dx + (double(y) - y1) * dy)) : ((double(x) - x1) * dx + (double(y) - y1) * dy) / squared))));
                double rx = double(x) - x1 - t * dx;
                double ry = double(y) - y1 - t * dy;
                if (rx * rx + ry * ry <= radius * radius) {
                    this.pixels_GDStrokeSurface[y * this.stride_GDStrokeSurface + x] = this.color_GDStrokeSurface;
                    this.left_GDStrokeSurface = Math::min(this.left_GDStrokeSurface, x);
                    this.top_GDStrokeSurface = Math::min(this.top_GDStrokeSurface, y);
                    this.right_GDStrokeSurface = Math::max(this.right_GDStrokeSurface, x + 1);
                    this.bottom_GDStrokeSurface = Math::max(this.bottom_GDStrokeSurface, y + 1);
                }
            }
        }
    }
    

    int pixel(int x, int y)
    {
        if (x < this.left_GDStrokeSurface || x >= this.right_GDStrokeSurface || y < this.top_GDStrokeSurface || y >= this.bottom_GDStrokeSurface) {
            return 0;
        }
        return this.pixels_GDStrokeSurface[y * this.stride_GDStrokeSurface + x];
    }
    

    GDStrokeSurface@ snapshot()
    {
        if (this.width() == 0) {
            return GDStrokeSurface::EMPTY;
        }
        auto jo1 = this.width(); GDStrokeSurface@ image = GDStrokeSurface().jinit_GDStrokeSurface(jo1, this.height());
        image.left_GDStrokeSurface = 0;
        image.top_GDStrokeSurface = 0;
        image.right_GDStrokeSurface = image.stride_GDStrokeSurface;
        image.bottom_GDStrokeSurface = image.rows_GDStrokeSurface;
        for (int row = 0; row < image.rows_GDStrokeSurface; row++) {
            System::arraycopy(@this.pixels_GDStrokeSurface, (row + this.top_GDStrokeSurface) * this.stride_GDStrokeSurface + this.left_GDStrokeSurface, @image.pixels_GDStrokeSurface, row * image.stride_GDStrokeSurface, image.stride_GDStrokeSurface);
        }
        return image;
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        if (this.width() > 0 && this.height() > 0) {
            auto jo2 = this.width(); graphics.drawRGB(this.pixels_GDStrokeSurface, this.top_GDStrokeSurface * this.stride_GDStrokeSurface + this.left_GDStrokeSurface, this.stride_GDStrokeSurface, x + this.left_GDStrokeSurface, y + this.top_GDStrokeSurface, jo2, this.height(), true);
        }
    }
}

namespace GDStrokeSurface
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDStrokeSurface().jinit_GDStrokeSurface(0, 0);
    }

    GDStrokeSurface@ jcell_EMPTY;
    GDStrokeSurface@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDStrokeSurface@ value) property { jclinit(); @jcell_EMPTY = value; }
}

