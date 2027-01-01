// Generated Code Do Not Modify

using System;
using System.Linq;
using Arrays = java.util.Arrays;
using Graphics = javax.microedition.lcdui.Graphics;

namespace org.allbinary.game.layer;

// Screen controls and outline for a primitive drawing object. 
public class GDViewControl
{
    public static readonly GDViewControl EMPTY = new GDViewControl();
    private int width = 0;
    private int size = 0;
    private int color = 0;
    private int trackHeight = 0;
    private double low = 0.0;
    private double high = 0.0;
    private double spacing = 0.0;
    private double valueField = 0.0;
    private bool checkboxField = false;
    private bool checkedField = false;
    private bool readOnly = false;
    private bool topAligned = false;
    public virtual void meter(int width, int height, double maximum, double value)
    {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304) {
            throw new ArgumentException("Invalid continuous bar dimensions");
        }
        this.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value);
        this.readOnly = true;
        this.topAligned = true;
    }

    public virtual double maximum()
    {
        return this.high;
    }

    public virtual bool isMeter()
    {
        return this.topAligned;
    }

    private bool border = false;
    private int left = 0;
    private int top = 0;
    private int right = 0;
    private int bottom = 0;
    public int outline = 0;
    public int thickness = 1;
    private bool drawBorder = false;
    public virtual int parseColor(string tint)
    {
        return GDRichText.rgb(tint.Replace(" ", ""));
    }

    public virtual void slider(int length, int height, int thumb, int tint, double minimum, double maximum, double interval, double initial)
    {
        this.width = Math.Max(1, length);
        this.trackHeight = Math.Max(1, height);
        this.size = Math.Max(1, thumb);
        this.color = tint;
        this.low = minimum;
        this.high = maximum;
        this.spacing = interval;
        this.setValue(initial);
    }

    public virtual void checkbox(int side, int tint, bool initial)
    {
        this.checkboxField = true;
        this.color = tint;
        this.size = side;
        this.checkedField = initial;
    }

    public virtual void setChecked(bool value)
    {
        this.checkedField = value;
    }

    public virtual void setReadOnly(bool readOnly)
    {
        this.readOnly = readOnly;
    }

    public virtual bool @checked()
    {
        return this.checkedField;
    }

    public virtual void setValue(double next)
    {
        this.valueField = Math.Min(this.high, Math.Max(this.low, next));
    }

    public virtual void setMaximum(double maximum)
    {
        this.high = Math.Max(this.low, maximum);
        this.setValue(this.valueField);
    }

    public virtual double value()
    {
        return this.valueField;
    }

    public virtual bool contains(int x, int y)
    {
        if (this.readOnly) {
            return false;
        }
        if (this.checkboxField) {
            return x >= 0 && y >= 0 && x < this.size && y < this.size;
        }
        return !this.border && x >= -this.size / 2 && x <= this.width + this.size / 2 && JavaOps.abs(y) <= this.size;
    }

    public virtual void input(int x, bool press)
    {
        if (this.readOnly) {
            return;
        }
        if (this.checkboxField) {
            if (press) {
                this.checkedField = !this.checkedField;
            }
            return;
        }
        double offset = ((double) x) * (this.high - this.low) / ((double) this.width);
        if (this.spacing > 0.0) {
            long ticks = global::java.lang.JavaMath.round(offset / this.spacing);
            double inverse = 1.0 / this.spacing;
            this.setValue(this.low + ((inverse == global::java.lang.JavaMath.rint(inverse) ? ((double) ticks) / inverse : ((double) ticks) * this.spacing)));
        } else {
            this.setValue(this.low + offset);
        }
    }

    public virtual void rectangle(int x1, int y1, int x2, int y2, int tint)
    {
        this.border = true;
        this.drawBorder = true;
        this.left = x1;
        this.top = y1;
        this.right = x2;
        this.bottom = y2;
        this.color = tint;
    }

    public virtual void beginFrame()
    {
        this.drawBorder = false;
    }

    private int[] pixels = new int[0];
    private int lineColor = 0;
    private int filledWidth = -1;
    private void paintMeter(Graphics graphics, int x, int y)
    {
        int filled = (this.high > this.low ? ((int) global::java.lang.JavaMath.round(((double) this.width) * (this.valueField - this.low) / (this.high - this.low))) : 0);
        int length = this.width * this.trackHeight;
        if (length != this.pixels.Length || filled != this.filledWidth || this.lineColor != this.color) {
            if (this.pixels.Length != length) {
                this.pixels = new int[length];
            }
            this.lineColor = this.color;
            this.filledWidth = filled;
            int paint = unchecked((int) 0xff000000) | this.color;
            for (int column = 0; column < this.width; column++) {
                this.pixels[column] = (column < filled ? paint : 0x609ba9b8);
            }
            for (int offset = this.width; offset < length; offset += this.width) {
                Array.Copy((Array) this.pixels, 0, (Array) this.pixels, offset, this.width);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, x, (this.topAligned ? y : y - this.trackHeight / 2), this.width, this.trackHeight, true);
    }

    private void edge(Graphics graphics, int x, int y, int width, int height)
    {
        int left = Math.Max(x, graphics.getClipX());
        int top = Math.Max(y, graphics.getClipY());
        int right = Math.Min(x + width, JavaOps.plus(graphics.getClipX(), graphics.getClipWidth()));
        int bottom = Math.Min(y + height, JavaOps.plus(graphics.getClipY(), graphics.getClipHeight()));
        if (left >= right || top >= bottom) {
            return;
        }
        int length = (right - left) * (bottom - top);
        if (length > this.pixels.Length || this.lineColor != this.color) {
            this.pixels = new int[length];
            this.lineColor = this.color;
            Arrays.fill(this.pixels, unchecked((int) 0xff000000) | this.color);
        }
        graphics.drawRGB(this.pixels, 0, right - left, left, top, right - left, bottom - top, true);
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        if (this.border) {
            if (this.drawBorder) {
                int width_swtLocal0 = this.right - this.left;
                int height = this.bottom - this.top;
                this.edge(graphics, x + this.left, y + this.top, width_swtLocal0, this.thickness);
                this.edge(graphics, x + this.left, y + this.bottom - this.thickness, width_swtLocal0, this.thickness);
                this.edge(graphics, x + this.left, y + this.top, this.thickness, height);
                this.edge(graphics, x + this.right - this.thickness, y + this.top, this.thickness, height);
            }
            return;
        }
        if (this.readOnly && !this.checkboxField && (this.topAligned || this.trackHeight >= this.size)) {
            this.paintMeter(graphics, x, y);
            return;
        }
        int radius = this.size / 2;
        int width_swtLocal1 = (this.checkboxField ? this.size : this.width + this.size);
        if (width_swtLocal1 <= 0 || this.size <= 0) {
            return;
        }
        if (this.pixels.Length != width_swtLocal1 * this.size) {
            this.pixels = new int[width_swtLocal1 * this.size];
        }
        int thumb = radius + ((this.high > this.low ? ((int) global::java.lang.JavaMath.round(((double) this.width) * (this.valueField - this.low) / (this.high - this.low))) : 0));
        int ink = unchecked((int) 0xff000000) | this.color;
        for (int row = 0; row < this.size; row++) {
            for (int column = 0; column < width_swtLocal1; column++) {
                int pixel = 0;
                if (this.checkboxField) {
                    bool edge = row < 2 || column < 2 || row >= this.size - 2 || column >= this.size - 2;
                    bool tick = JavaOps.abs(row + JavaOps.abs(column - this.size / 3) - this.size * 2 / 3) <= 1 && column >= this.size / 6 && column < this.size * 5 / 6;
                    pixel = (edge || (this.checkedField && !tick) ? ink : unchecked((int) 0xffffffff));
                } else {
                    int dx = column - thumb;
                    int dy = row - radius;
                    if (dx * dx + dy * dy <= radius * radius) {
                        pixel = ink;
                    } else if (column >= radius && column < width_swtLocal1 - radius && row >= radius - this.trackHeight / 2 && row < radius - this.trackHeight / 2 + this.trackHeight) {
                        pixel = (column < thumb ? ink : unchecked((int) 0xff9ba9b8));
                    }
                }
                this.pixels[row * width_swtLocal1 + column] = pixel;
            }
        }
        graphics.drawRGB(this.pixels, 0, width_swtLocal1, (this.checkboxField ? x : x - radius), (this.checkboxField ? y : y - radius), width_swtLocal1, this.size, true);
    }

}

