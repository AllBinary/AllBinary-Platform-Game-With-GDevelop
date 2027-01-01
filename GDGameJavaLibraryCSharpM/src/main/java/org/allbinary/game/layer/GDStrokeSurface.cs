// Generated Code Do Not Modify

using System;
using System.Linq;
using Arrays = java.util.Arrays;
using Graphics = javax.microedition.lcdui.Graphics;

namespace org.allbinary.game.layer;

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
public class GDStrokeSurface
{
    public static readonly GDStrokeSurface EMPTY = new GDStrokeSurface(0, 0);
    private readonly int stride;
    private readonly int rows;
    private readonly int[] pixels;
    private int leftField;
    private int topField;
    private int right = 0;
    private int bottom = 0;
    private int color = unchecked((int) 0xff000000);
    public GDStrokeSurface(int width, int height)
    {
        this.stride = width;
        this.rows = height;
        this.pixels = new int[width * height];
        this.leftField = width;
        this.topField = height;
    }

    public virtual int width()
    {
        return Math.Max(0, this.right - this.leftField);
    }

    public virtual int height()
    {
        return Math.Max(0, this.bottom - this.topField);
    }

    public virtual int left()
    {
        return this.leftField;
    }

    public virtual int top()
    {
        return this.topField;
    }

    public virtual void setColor(int rgb)
    {
        if (this != GDStrokeSurface.EMPTY) {
            this.color = unchecked((int) 0xff000000) | rgb;
        }
    }

    public virtual void clear()
    {
        if (this.width() == 0) {
            return;
        }
        for (int y = this.topField; y < this.bottom; y++) {
            Arrays.fill(this.pixels, y * this.stride + this.leftField, y * this.stride + this.right, 0);
        }
        this.leftField = this.stride;
        this.right = 0;
        this.topField = this.rows;
        this.bottom = 0;
    }

    public virtual void stroke(double x1, double y1, double x2, double y2, double diameter)
    {
        if (diameter <= 0.0 || this == GDStrokeSurface.EMPTY) {
            return;
        }
        double radius = Math.Max(0.5, diameter / 2.0);
        int minX = Math.Max(0, ((int) Math.Floor(Math.Min(x1, x2) - radius)));
        int minY = Math.Max(0, ((int) Math.Floor(Math.Min(y1, y2) - radius)));
        int maxX = Math.Min(this.stride - 1, ((int) Math.Ceiling(Math.Max(x1, x2) + radius)));
        int maxY = Math.Min(this.rows - 1, ((int) Math.Ceiling(Math.Max(y1, y2) + radius)));
        double dx = x2 - x1;
        double dy = y2 - y1;
        double squared = dx * dx + dy * dy;
        for (int y = minY; y <= maxY; y++) {
            for (int x = minX; x <= maxX; x++) {
                double t = (squared == 0.0 ? 0 : Math.Max(0, Math.Min(1, ((((double) x) - x1) * dx + (((double) y) - y1) * dy) / squared)));
                double rx = ((double) x) - x1 - t * dx;
                double ry = ((double) y) - y1 - t * dy;
                if (rx * rx + ry * ry <= radius * radius) {
                    this.pixels[y * this.stride + x] = this.color;
                    this.leftField = Math.Min(this.leftField, x);
                    this.topField = Math.Min(this.topField, y);
                    this.right = Math.Max(this.right, x + 1);
                    this.bottom = Math.Max(this.bottom, y + 1);
                }
            }
        }
    }

    public virtual int pixel(int x, int y)
    {
        if (x < this.leftField || x >= this.right || y < this.topField || y >= this.bottom) {
            return 0;
        }
        return this.pixels[y * this.stride + x];
    }

    public virtual GDStrokeSurface snapshot()
    {
        if (this.width() == 0) {
            return GDStrokeSurface.EMPTY;
        }
        GDStrokeSurface image = new GDStrokeSurface(this.width(), this.height());
        image.leftField = 0;
        image.topField = 0;
        image.right = image.stride;
        image.bottom = image.rows;
        for (int row = 0; row < image.rows; row++) {
            Array.Copy((Array) this.pixels, (row + this.topField) * this.stride + this.leftField, (Array) image.pixels, row * image.stride, image.stride);
        }
        return image;
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        if (this.width() > 0 && this.height() > 0) {
            graphics.drawRGB(this.pixels, this.topField * this.stride + this.leftField, this.stride, x + this.leftField, y + this.topField, this.width(), this.height(), true);
        }
    }

}

