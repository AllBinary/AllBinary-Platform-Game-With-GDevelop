// Generated Code Do Not Modify
module org_allbinary_game_layer_GDViewControl;

import jall;
static import java_util_Arrays;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDRichText;

//Screen controls and outline for a primitive drawing object.
final class GDViewControl : JObjectBase
{
    alias Arrays = java_util_Arrays.Arrays;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    private int width; alias width_jfield = width;
    private int size; alias size_jfield = size;
    private int color; alias color_jfield = color;
    private int trackHeight; alias trackHeight_jfield = trackHeight;
    private double low = 0; alias low_jfield = low;
    private double high = 0; alias high_jfield = high;
    private double spacing = 0; alias spacing_jfield = spacing;
    private double value_jfield = 0;
    private bool checkbox_jfield;
    private bool checked_jfield;
    private bool readOnly; alias readOnly_jfield = readOnly;
    private bool topAligned; alias topAligned_jfield = topAligned;
    private bool border; alias border_jfield = border;
    private int left; alias left_jfield = left;
    private int top; alias top_jfield = top;
    private int right; alias right_jfield = right;
    private int bottom; alias bottom_jfield = bottom;
    int outline; alias outline_jfield = outline;
    int thickness = 1; alias thickness_jfield = thickness;
    private bool drawBorder; alias drawBorder_jfield = drawBorder;
    private int[] pixels; alias pixels_jfield = pixels;
    private int lineColor; alias lineColor_jfield = lineColor;
    private int filledWidth = -1; alias filledWidth_jfield = filledWidth;
    private static __gshared GDViewControl jcell_EMPTY;
    static ref GDViewControl EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDViewControl();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDViewControl()
{
    this.pixels = jnewArray!(int[])(0);
}

this()
{
    this.jfields_GDViewControl();
}
    

    void meter(int width, int height, double maximum, double value)
    {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304) {
            throw jthrowable(new JIllegalArgumentException("Invalid continuous bar dimensions"));
        }
        this.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value);
        this.readOnly = true;
        this.topAligned = true;
    }
    

    double maximum()
    {
        return this.high;
    }
    

    bool isMeter()
    {
        return this.topAligned;
    }
    

    int parseColor(string tint)
    {
        return GDRichText.rgb(jstring_replace(tint, " ", ""));
    }
    

    void slider(int length, int height, int thumb, int tint, double minimum, double maximum, double interval, double initial)
    {
        this.width = Math.max(1, length);
        this.trackHeight = Math.max(1, height);
        this.size = Math.max(1, thumb);
        this.color = tint;
        this.low = minimum;
        this.high = maximum;
        this.spacing = interval;
        this.setValue(initial);
    }
    

    void checkbox(int side, int tint, bool initial)
    {
        this.checkbox_jfield = true;
        this.color = tint;
        this.size = side;
        this.checked_jfield = initial;
    }
    

    void setChecked(bool value)
    {
        this.checked_jfield = value;
    }
    

    void setReadOnly(bool readOnly)
    {
        this.readOnly = readOnly;
    }
    

    bool checked()
    {
        return this.checked_jfield;
    }
    

    void setValue(double next)
    {
        this.value_jfield = Math.min(this.high, Math.max(this.low, next));
    }
    

    void setMaximum(double maximum)
    {
        this.high = Math.max(this.low, maximum);
        this.setValue(this.value_jfield);
    }
    

    double value()
    {
        return this.value_jfield;
    }
    

    bool contains(int x, int y)
    {
        if (this.readOnly) {
            return false;
        }
        if (this.checkbox_jfield) {
            return x >= 0 && y >= 0 && x < this.size && y < this.size;
        }
        return !this.border && x >= -this.size / 2 && x <= this.width + this.size / 2 && Math.abs(y) <= this.size;
    }
    

    void input(int x, bool press)
    {
        if (this.readOnly) {
            return;
        }
        if (this.checkbox_jfield) {
            if (press) {
                this.checked_jfield = !this.checked_jfield;
            }
            return;
        }
        double offset = cast(double) (x) * (this.high - this.low) / cast(double) (this.width);
        if (this.spacing > 0.0) {
            long ticks = Math.round(offset / this.spacing);
            double inverse = 1.0 / this.spacing;
            this.setValue(this.low + ((inverse == Math.rint(inverse) ? cast(double) (ticks) / inverse : cast(double) (ticks) * this.spacing)));
        } else {
            this.setValue(this.low + offset);
        }
    }
    

    void rectangle(int x1, int y1, int x2, int y2, int tint)
    {
        this.border = true;
        this.drawBorder = true;
        this.left = x1;
        this.top = y1;
        this.right = x2;
        this.bottom = y2;
        this.color = tint;
    }
    

    void beginFrame()
    {
        this.drawBorder = false;
    }
    

    private void paintMeter(Graphics graphics, int x, int y)
    {
        int filled = (this.high > this.low ? jprim!(int)(Math.round(cast(double) (this.width) * (this.value_jfield - this.low) / (this.high - this.low))) : 0);
        int length = this.width * this.trackHeight;
        if (length != cast(int) this.pixels.length || filled != this.filledWidth || this.lineColor != this.color) {
            if (cast(int) this.pixels.length != length) {
                this.pixels = jnewArray!(int[])(length);
            }
            this.lineColor = this.color;
            this.filledWidth = filled;
            int paint = cast(int) 0xff000000 | this.color;
            for (int column = 0; column < this.width; column++) {
                this.pixels[column] = (column < filled ? paint : 0x609ba9b8);
            }
            for (int offset = this.width; offset < length; offset += this.width) {
                System.arraycopy(this.pixels, 0, this.pixels, offset, this.width);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, x, (this.topAligned ? y : y - this.trackHeight / 2), this.width, this.trackHeight, true);
    }
    

    private void edge(Graphics graphics, int x, int y, int width, int height)
    {
        int left = Math.max(x, graphics.getClipX());
        int top = Math.max(y, graphics.getClipY());
        int right = Math.min(x + width, graphics.getClipX() + graphics.getClipWidth());
        int bottom = Math.min(y + height, graphics.getClipY() + graphics.getClipHeight());
        if (left >= right || top >= bottom) {
            return;
        }
        int length = (right - left) * (bottom - top);
        if (length > cast(int) this.pixels.length || this.lineColor != this.color) {
            this.pixels = jnewArray!(int[])(length);
            this.lineColor = this.color;
            Arrays.fill(this.pixels, cast(int) 0xff000000 | this.color);
        }
        graphics.drawRGB(this.pixels, 0, right - left, left, top, right - left, bottom - top, true);
    }
    

    void paint(Graphics graphics, int x, int y)
    {
        if (this.border) {
            if (this.drawBorder) {
                int width = this.right - this.left;
                int height = this.bottom - this.top;
                this.edge(graphics, x + this.left, y + this.top, width, this.thickness);
                this.edge(graphics, x + this.left, y + this.bottom - this.thickness, width, this.thickness);
                this.edge(graphics, x + this.left, y + this.top, this.thickness, height);
                this.edge(graphics, x + this.right - this.thickness, y + this.top, this.thickness, height);
            }
            return;
        }
        if (this.readOnly && !this.checkbox_jfield && (this.topAligned || this.trackHeight >= this.size)) {
            this.paintMeter(graphics, x, y);
            return;
        }
        int radius = this.size / 2;
        int width = (this.checkbox_jfield ? this.size : this.width + this.size);
        if (width <= 0 || this.size <= 0) {
            return;
        }
        if (cast(int) this.pixels.length != width * this.size) {
            this.pixels = jnewArray!(int[])(width * this.size);
        }
        int thumb = radius + ((this.high > this.low ? jprim!(int)(Math.round(cast(double) (this.width) * (this.value_jfield - this.low) / (this.high - this.low))) : 0));
        int ink = cast(int) 0xff000000 | this.color;
        for (int row = 0; row < this.size; row++) {
            for (int column = 0; column < width; column++) {
                int pixel = 0;
                if (this.checkbox_jfield) {
                    bool edge = row < 2 || column < 2 || row >= this.size - 2 || column >= this.size - 2;
                    bool tick = Math.abs(row + Math.abs(column - this.size / 3) - this.size * 2 / 3) <= 1 && column >= this.size / 6 && column < this.size * 5 / 6;
                    pixel = (edge || (this.checked_jfield && !tick) ? ink : cast(int) 0xffffffff);
                } else {
                    int dx = column - thumb;
                    int dy = row - radius;
                    if (dx * dx + dy * dy <= radius * radius) {
                        pixel = ink;
                    } else if (column >= radius && column < width - radius && row >= radius - this.trackHeight / 2 && row < radius - this.trackHeight / 2 + this.trackHeight) {
                        pixel = (column < thumb ? ink : cast(int) 0xff9ba9b8);
                    }
                }
                this.pixels[row * width + column] = pixel;
            }
        }
        graphics.drawRGB(this.pixels, 0, width, (this.checkbox_jfield ? x : x - radius), (this.checkbox_jfield ? y : y - radius), width, this.size, true);
    }
}

