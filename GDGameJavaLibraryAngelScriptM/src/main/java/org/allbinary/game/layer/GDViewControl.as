// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Screen controls and outline for a primitive drawing object. 
class GDViewControl : JObjectBase
{
    int width_GDViewControl;
    int size_GDViewControl;
    int color_GDViewControl;
    int trackHeight_GDViewControl;
    double low_GDViewControl;
    double high_GDViewControl;
    double spacing_GDViewControl;
    double value_GDViewControl;
    bool checkbox_GDViewControl;
    bool checked_GDViewControl;
    bool readOnly_GDViewControl;
    bool topAligned_GDViewControl;
    bool border_GDViewControl;
    int left_GDViewControl;
    int top_GDViewControl;
    int right_GDViewControl;
    int bottom_GDViewControl;
    int outline;
    int thickness;
    bool drawBorder_GDViewControl;
    int[]@ pixels_GDViewControl;
    int lineColor_GDViewControl;
    int filledWidth_GDViewControl;

    // Java field initializers run after the super constructor
    void jfields_GDViewControl()
    {
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.thickness = 1;
    
    @this.pixels_GDViewControl = array<int>(0);
    
    this.filledWidth_GDViewControl = -1;
    }

    GDViewControl@ jinit_GDViewControl()
    {
        this.jfields_GDViewControl();
        return this;
    }
    

    void meter(int width, int height, double maximum, double value)
    {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Invalid continuous bar dimensions"));
        }
        this.slider(width, height, 1, int(0x1877d3), 0, maximum, 0, value);
        this.readOnly_GDViewControl = true;
        this.topAligned_GDViewControl = true;
    }
    

    double maximum()
    {
        return this.high_GDViewControl;
    }
    

    bool isMeter()
    {
        return this.topAligned_GDViewControl;
    }
    

    int parseColor(string tint)
    {
        return GDRichText::rgb(String::replace(tint, " ", ""));
    }
    

    void slider(int length, int height, int thumb, int tint, double minimum, double maximum, double interval, double initial)
    {
        this.width_GDViewControl = Math::max(1, length);
        this.trackHeight_GDViewControl = Math::max(1, height);
        this.size_GDViewControl = Math::max(1, thumb);
        this.color_GDViewControl = tint;
        this.low_GDViewControl = minimum;
        this.high_GDViewControl = maximum;
        this.spacing_GDViewControl = interval;
        this.setValue(initial);
    }
    

    void checkbox(int side, int tint, bool initial)
    {
        this.checkbox_GDViewControl = true;
        this.color_GDViewControl = tint;
        this.size_GDViewControl = side;
        this.checked_GDViewControl = initial;
    }
    

    void setChecked(bool value)
    {
        this.checked_GDViewControl = value;
    }
    

    void setReadOnly(bool readOnly)
    {
        this.readOnly_GDViewControl = readOnly;
    }
    

    bool checked()
    {
        return this.checked_GDViewControl;
    }
    

    void setValue(double next)
    {
        this.value_GDViewControl = Math::min(this.high_GDViewControl, Math::max(this.low_GDViewControl, next));
    }
    

    void setMaximum(double maximum)
    {
        this.high_GDViewControl = Math::max(this.low_GDViewControl, maximum);
        this.setValue(this.value_GDViewControl);
    }
    

    double value()
    {
        return this.value_GDViewControl;
    }
    

    bool contains(int x, int y)
    {
        if (this.readOnly_GDViewControl) {
            return false;
        }
        if (this.checkbox_GDViewControl) {
            return x >= 0 && y >= 0 && x < this.size_GDViewControl && y < this.size_GDViewControl;
        }
        return !this.border_GDViewControl && x >= -this.size_GDViewControl / 2 && x <= this.width_GDViewControl + this.size_GDViewControl / 2 && Math::abs(y) <= this.size_GDViewControl;
    }
    

    void input(int x, bool press)
    {
        if (this.readOnly_GDViewControl) {
            return;
        }
        if (this.checkbox_GDViewControl) {
            if (press) {
                this.checked_GDViewControl = !this.checked_GDViewControl;
            }
            return;
        }
        double offset = (double(this.width_GDViewControl) == 0 ? jdiv(double(this.width_GDViewControl), double(x) * (this.high_GDViewControl - this.low_GDViewControl)) : double(x) * (this.high_GDViewControl - this.low_GDViewControl) / double(this.width_GDViewControl));
        if (0.0 < this.spacing_GDViewControl) {
            int64 ticks = Math::round((this.spacing_GDViewControl == 0 ? jdiv(this.spacing_GDViewControl, offset) : offset / this.spacing_GDViewControl));
            double inverse = (this.spacing_GDViewControl == 0 ? jdiv(this.spacing_GDViewControl, 1.0) : 1.0 / this.spacing_GDViewControl);
            this.setValue(this.low_GDViewControl + ((inverse == Math::rint(inverse) ? (inverse == 0 ? jdiv(inverse, double(ticks)) : double(ticks) / inverse) : double(ticks) * this.spacing_GDViewControl)));
        } else {
            this.setValue(this.low_GDViewControl + offset);
        }
    }
    

    void rectangle(int x1, int y1, int x2, int y2, int tint)
    {
        this.border_GDViewControl = true;
        this.drawBorder_GDViewControl = true;
        this.left_GDViewControl = x1;
        this.top_GDViewControl = y1;
        this.right_GDViewControl = x2;
        this.bottom_GDViewControl = y2;
        this.color_GDViewControl = tint;
    }
    

    void beginFrame()
    {
        this.drawBorder_GDViewControl = false;
    }
    

    void paintMeter(Graphics@ graphics, int x, int y)
    {
        int filled = (this.low_GDViewControl < this.high_GDViewControl ? int(Math::round(jdiv((this.high_GDViewControl - this.low_GDViewControl), double(this.width_GDViewControl) * (this.value_GDViewControl - this.low_GDViewControl)))) : 0);
        int length = this.width_GDViewControl * this.trackHeight_GDViewControl;
        if (length != int(this.pixels_GDViewControl.length()) || filled != this.filledWidth_GDViewControl || this.lineColor_GDViewControl != this.color_GDViewControl) {
            if (int(this.pixels_GDViewControl.length()) != length) {
                @this.pixels_GDViewControl = array<int>(length);
            }
            this.lineColor_GDViewControl = this.color_GDViewControl;
            this.filledWidth_GDViewControl = filled;
            int paint = int(0xff000000) | this.color_GDViewControl;
            for (int column = 0; column < this.width_GDViewControl; column++) {
                this.pixels_GDViewControl[column] = (column < filled ? paint : int(0x609ba9b8));
            }
            for (int offset = this.width_GDViewControl; offset < length; offset += this.width_GDViewControl) {
                System::arraycopy(@this.pixels_GDViewControl, 0, @this.pixels_GDViewControl, offset, this.width_GDViewControl);
            }
        }
        graphics.drawRGB(this.pixels_GDViewControl, 0, this.width_GDViewControl, x, (this.topAligned_GDViewControl ? y : y - this.trackHeight_GDViewControl / 2), this.width_GDViewControl, this.trackHeight_GDViewControl, true);
    }
    

    void edge(Graphics@ graphics, int x, int y, int width, int height)
    {
        int left = Math::max(x, graphics.getClipX());
        int top = Math::max(y, graphics.getClipY());
        int right = Math::min(x + width, graphics.getClipX() + graphics.getClipWidth());
        int bottom = Math::min(y + height, graphics.getClipY() + graphics.getClipHeight());
        if (left >= right || top >= bottom) {
            return;
        }
        int length = (right - left) * (bottom - top);
        if (length > int(this.pixels_GDViewControl.length()) || this.lineColor_GDViewControl != this.color_GDViewControl) {
            @this.pixels_GDViewControl = array<int>(length);
            this.lineColor_GDViewControl = this.color_GDViewControl;
            Arrays::fill(this.pixels_GDViewControl, int(0xff000000) | this.color_GDViewControl);
        }
        graphics.drawRGB(this.pixels_GDViewControl, 0, right - left, left, top, right - left, bottom - top, true);
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        if (this.border_GDViewControl) {
            if (this.drawBorder_GDViewControl) {
                int width = this.right_GDViewControl - this.left_GDViewControl;
                int height = this.bottom_GDViewControl - this.top_GDViewControl;
                this.edge(graphics, x + this.left_GDViewControl, y + this.top_GDViewControl, width, this.thickness);
                this.edge(graphics, x + this.left_GDViewControl, y + this.bottom_GDViewControl - this.thickness, width, this.thickness);
                this.edge(graphics, x + this.left_GDViewControl, y + this.top_GDViewControl, this.thickness, height);
                this.edge(graphics, x + this.right_GDViewControl - this.thickness, y + this.top_GDViewControl, this.thickness, height);
            }
            return;
        }
        if (this.readOnly_GDViewControl && !this.checkbox_GDViewControl && (this.topAligned_GDViewControl || this.trackHeight_GDViewControl >= this.size_GDViewControl)) {
            this.paintMeter(graphics, x, y);
            return;
        }
        int radius = this.size_GDViewControl / 2;
        int width = (this.checkbox_GDViewControl ? this.size_GDViewControl : this.width_GDViewControl + this.size_GDViewControl);
        if (width <= 0 || this.size_GDViewControl <= 0) {
            return;
        }
        if (int(this.pixels_GDViewControl.length()) != width * this.size_GDViewControl) {
            @this.pixels_GDViewControl = array<int>(width * this.size_GDViewControl);
        }
        int thumb = radius + ((this.low_GDViewControl < this.high_GDViewControl ? int(Math::round(jdiv((this.high_GDViewControl - this.low_GDViewControl), double(this.width_GDViewControl) * (this.value_GDViewControl - this.low_GDViewControl)))) : 0));
        int ink = int(0xff000000) | this.color_GDViewControl;
        for (int row = 0; row < this.size_GDViewControl; row++) {
            for (int column = 0; column < width; column++) {
                int pixel = 0;
                if (this.checkbox_GDViewControl) {
                    bool edge = row < 2 || column < 2 || row >= this.size_GDViewControl - 2 || column >= this.size_GDViewControl - 2;
                    bool tick = Math::abs(row + Math::abs(column - this.size_GDViewControl / 3) - this.size_GDViewControl * 2 / 3) <= 1 && column >= this.size_GDViewControl / 6 && column < this.size_GDViewControl * 5 / 6;
                    pixel = (edge || (this.checked_GDViewControl && !tick) ? ink : int(0xffffffff));
                } else {
                    int dx = column - thumb;
                    int dy = row - radius;
                    if (dx * dx + dy * dy <= radius * radius) {
                        pixel = ink;
                    } else if (column >= radius && column < width - radius && row >= radius - this.trackHeight_GDViewControl / 2 && row < radius - this.trackHeight_GDViewControl / 2 + this.trackHeight_GDViewControl) {
                        pixel = (column < thumb ? ink : int(0xff9ba9b8));
                    }
                }
                this.pixels_GDViewControl[row * width + column] = pixel;
            }
        }
        graphics.drawRGB(this.pixels_GDViewControl, 0, width, (this.checkbox_GDViewControl ? x : x - radius), (this.checkbox_GDViewControl ? y : y - radius), width, this.size_GDViewControl, true);
    }
}

namespace GDViewControl
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDViewControl().jinit_GDViewControl();
    }

    GDViewControl@ jcell_EMPTY;
    GDViewControl@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDViewControl@ value) property { jclinit(); @jcell_EMPTY = value; }
}

