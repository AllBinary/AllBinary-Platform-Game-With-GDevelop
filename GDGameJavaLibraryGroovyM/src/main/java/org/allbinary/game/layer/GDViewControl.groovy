/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.Arrays;
import javax.microedition.lcdui.Graphics;

/** Screen controls and outline for a primitive drawing object. */
@groovy.transform.CompileStatic
public final class GDViewControl {
    public static final GDViewControl EMPTY = new GDViewControl();

    private int width;

    private int size;

    private int color;

    private int trackHeight;

    private double low;

    private double high;

    private double spacing;

    private double value;

    private boolean checkbox;

    private boolean checked;

    private boolean readOnly;

    private boolean topAligned;

    public void meter(final int width, final int height, final double maximum, final double value) {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304) {
            throw new IllegalArgumentException('Invalid continuous bar dimensions');
        }
        this.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value);
        this.@readOnly = true;
        this.@topAligned = true;
    }

    public double maximum() {
        return this.high;
    }

    public boolean isMeter() {
        return this.topAligned;
    }

    private boolean border;

    private int left;

    private int top;

    private int right;

    private int bottom;

    public int outline;

    public int thickness = 1;

    private boolean drawBorder;

    public int parseColor(final String tint) {
        return GDRichText.rgb(tint.replace(' ', ''));
    }

    public void slider(final int length, final int height, final int thumb, final int tint, final double minimum, final double maximum, final double interval, final double initial) {
        this.@width = Math.max(1, length);
        this.@trackHeight = Math.max(1, height);
        this.@size = Math.max(1, thumb);
        this.@color = tint;
        this.@low = minimum;
        this.@high = maximum;
        this.@spacing = interval;
        this.setValue(initial);
    }

    public void checkbox(final int side, final int tint, final boolean initial) {
        this.@checkbox = true;
        this.@color = tint;
        this.@size = side;
        this.@checked = initial;
    }

    public void setChecked(final boolean value) {
        this.@checked = value;
    }

    public void setReadOnly(final boolean readOnly) {
        this.@readOnly = readOnly;
    }

    public boolean checked() {
        return this.checked;
    }

    public void setValue(final double next) {
        this.@value = Math.min(this.high, Math.max(this.low, next));
    }

    public void setMaximum(final double maximum) {
        this.@high = Math.max(this.low, maximum);
        this.setValue(this.value);
    }

    public double value() {
        return this.value;
    }

    public boolean contains(final int x, final int y) {
        if (this.readOnly) {
            return false;
        }
        if (this.checkbox) {
            return x >= 0 && y >= 0 && x < this.size && y < this.size;
        }
        return !this.border && x >= Math.divideExact(-this.size, 2) && x <= this.width + Math.divideExact(this.size, 2) && Math.abs(y) <= this.size;
    }

    public void input(final int x, final boolean press) {
        if (this.readOnly) {
            return;
        }
        if (this.checkbox) {
            if (press) {
                this.@checked = !this.checked;
            }
            return;
        }
        final double offset = x * (this.high - this.low) / this.width;
        if (this.spacing > 0) {
            final long ticks = Math.round(offset / this.spacing);
            final double inverse = 1.0d / this.spacing;
            // Divide by whole ticks per unit to avoid displaying 3.9000000000000004.
            this.setValue(this.low + (inverse == Math.rint(inverse) ? ticks / inverse : ticks * this.spacing));
        } else {
            this.setValue(this.low + offset);
        }
    }

    public void rectangle(final int x1, final int y1, final int x2, final int y2, final int tint) {
        this.@border = true;
        this.@drawBorder = true;
        this.@left = x1;
        this.@top = y1;
        this.@right = x2;
        this.@bottom = y2;
        this.@color = tint;
    }

    public void beginFrame() {
        this.@drawBorder = false;
    }

    private int[] pixels = new int[0];

    private int lineColor;

    private int filledWidth = -1;

    private void paintMeter(final Graphics graphics, final int x, final int y) {
        final int filled = this.high > this.low ? ((int) Math.round(this.width * (this.value - this.low) / (this.high - this.low))) : 0;
        final int length = this.width * this.trackHeight;
        if (length != this.pixels.length || filled != this.filledWidth || this.lineColor != this.color) {
            if (this.pixels.length != length) {
                this.@pixels = new int[length];
            }
            this.@lineColor = this.color;
            this.@filledWidth = filled;
            final int paint = ((int) 0xff000000L) | this.color;
            for (int column = 0; column < this.width; column++) {
                this.pixels[column] = column < filled ? paint : 0x609ba9b8;
            }
            for (int offset = this.width; offset < length; offset += this.width) {
                System.arraycopy(this.pixels, 0, this.pixels, offset, this.width);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, x, this.topAligned ? y : y - Math.divideExact(this.trackHeight, 2), this.width, this.trackHeight, true);
    }

    private void edge(final Graphics graphics, final int x, final int y, final int width, final int height) {
        final int left = Math.max(x, graphics.getClipX());
        final int top = Math.max(y, graphics.getClipY());
        final int right = Math.min(x + width, graphics.getClipX() + graphics.getClipWidth());
        final int bottom = Math.min(y + height, graphics.getClipY() + graphics.getClipHeight());
        if (left >= right || top >= bottom) {
            return;
        }
        final int length = (right - left) * (bottom - top);
        if (length > this.pixels.length || this.lineColor != this.color) {
            this.@pixels = new int[length];
            this.@lineColor = this.color;
            Arrays.fill(this.pixels, ((int) 0xff000000L) | this.color);
        }
        graphics.drawRGB(this.pixels, 0, right - left, left, top, right - left, bottom - top, true);
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        if (this.border) {
            if (this.drawBorder) {
                final int width = this.right - this.left;
                final int height = this.bottom - this.top;
                this.edge(graphics, x + this.left, y + this.top, width, this.thickness);
                this.edge(graphics, x + this.left, y + this.bottom - this.thickness, width, this.thickness);
                this.edge(graphics, x + this.left, y + this.top, this.thickness, height);
                this.edge(graphics, x + this.right - this.thickness, y + this.top, this.thickness, height);
            }
            return;
        }
        if (this.readOnly && !this.checkbox && (this.topAligned || this.trackHeight >= this.size)) {
            this.paintMeter(graphics, x, y);
            return;
        }
        final int radius = Math.divideExact(this.size, 2);
        final int width = this.checkbox ? this.size : this.width + this.size;
        if (width <= 0 || this.size <= 0) {
            return;
        }
        if (this.pixels.length != width * this.size) {
            this.@pixels = new int[width * this.size];
        }
        final int thumb = radius + (this.high > this.low ? ((int) Math.round(this.width * (this.value - this.low) / (this.high - this.low))) : 0);
        final int ink = ((int) 0xff000000L) | this.color;
        for (int row = 0; row < this.size; row++) {
            for (int column = 0; column < width; column++) {
                int pixel = 0;
                if (this.checkbox) {
                    final boolean edge = row < 2 || column < 2 || row >= this.size - 2 || column >= this.size - 2;
                    final boolean tick = Math.abs(row + Math.abs(column - Math.divideExact(this.size, 3)) - Math.divideExact(this.size * 2, 3)) <= 1 && column >= Math.divideExact(this.size, 6) && column < Math.divideExact(this.size * 5, 6);
                    pixel = edge || (this.checked && !tick) ? ink : ((int) 0xffffffffL);
                } else {
                    final int dx = column - thumb;
                    final int dy = row - radius;
                    if (dx * dx + dy * dy <= radius * radius) {
                        pixel = ink;
                    } else if (column >= radius && column < width - radius && row >= radius - Math.divideExact(this.trackHeight, 2) && row < radius - Math.divideExact(this.trackHeight, 2) + this.trackHeight) {
                        pixel = column < thumb ? ink : ((int) 0xff9ba9b8L);
                    }
                }
                this.pixels[row * width + column] = pixel;
            }
        }
        graphics.drawRGB(this.pixels, 0, width, this.checkbox ? x : x - radius, this.checkbox ? y : y - radius, width, this.size, true);
    }

}


