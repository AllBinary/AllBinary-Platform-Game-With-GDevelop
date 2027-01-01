/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.Arrays;
import javax.microedition.lcdui.Graphics;

/** Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. */
@groovy.transform.CompileStatic
public final class GDStrokeSurface {
    public static final GDStrokeSurface EMPTY = new GDStrokeSurface(0, 0);

    private final int stride;

    private final int rows;

    private final int[] pixels;

    private int left;

    private int top;

    private int right;

    private int bottom;

    private int color = ((int) 0xff000000L);

    public GDStrokeSurface(final int width, final int height) {
        this.@stride = width;
        this.@rows = height;
        this.@pixels = new int[width * height];
        this.@left = width;
        this.@top = height;
    }

    public int width() {
        return Math.max(0, this.right - this.left);
    }

    public int height() {
        return Math.max(0, this.bottom - this.top);
    }

    public int left() {
        return this.left;
    }

    public int top() {
        return this.top;
    }

    public void setColor(final int rgb) {
        if (this !== GDStrokeSurface.EMPTY) {
            this.@color = ((int) 0xff000000L) | rgb;
        }
    }

    public void clear() {
        if (this.width() == 0) {
            return;
        }
        for (int y = this.top; y < this.bottom; y++) {
            Arrays.fill(this.pixels, y * this.stride + this.left, y * this.stride + this.right, 0);
        }
        this.@left = this.stride;
        this.@right = 0;
        this.@top = this.rows;
        this.@bottom = 0;
    }

    public void stroke(final double x1, final double y1, final double x2, final double y2, final double diameter) {
        if (diameter <= 0 || this === GDStrokeSurface.EMPTY) {
            return;
        }
        final double radius = Math.max(0.5d, diameter / 2);
        final int minX = Math.max(0, ((int) Math.floor(Math.min(x1, x2) - radius)));
        final int minY = Math.max(0, ((int) Math.floor(Math.min(y1, y2) - radius)));
        final int maxX = Math.min(this.stride - 1, ((int) Math.ceil(Math.max(x1, x2) + radius)));
        final int maxY = Math.min(this.rows - 1, ((int) Math.ceil(Math.max(y1, y2) + radius)));
        final double dx = x2 - x1;
        final double dy = y2 - y1;
        final double squared = dx * dx + dy * dy;
        for (int y = minY; y <= maxY; y++) {
            for (int x = minX; x <= maxX; x++) {
                final double t = squared == 0 ? 0 : Math.max(0, Math.min(1, ((x - x1) * dx + (y - y1) * dy) / squared));
                final double rx = x - x1 - t * dx;
                final double ry = y - y1 - t * dy;
                if (rx * rx + ry * ry <= radius * radius) {
                    this.pixels[y * this.stride + x] = this.color;
                    this.@left = Math.min(this.left, x);
                    this.@top = Math.min(this.top, y);
                    this.@right = Math.max(this.right, x + 1);
                    this.@bottom = Math.max(this.bottom, y + 1);
                }
            }
        }
    }

    public int pixel(final int x, final int y) {
        if (x < this.left || x >= this.right || y < this.top || y >= this.bottom) {
            return 0;
        }
        return this.pixels[y * this.stride + x];
    }

    public GDStrokeSurface snapshot() {
        if (this.width() == 0) {
            return GDStrokeSurface.EMPTY;
        }
        final GDStrokeSurface image = new GDStrokeSurface(this.width(), this.height());
        image.@left = 0;
        image.@top = 0;
        image.@right = image.@stride;
        image.@bottom = image.@rows;
        for (int row = 0; row < image.@rows; row++) {
            System.arraycopy(this.pixels, (row + this.top) * this.stride + this.left, image.@pixels, row * image.@stride, image.@stride);
        }
        return image;
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        if (this.width() > 0 && this.height() > 0) {
            graphics.drawRGB(this.pixels, this.top * this.stride + this.left, this.stride, x + this.left, y + this.top, this.width(), this.height(), true);
        }
    }

}


