// Generated Code Do Not Modify
module org_allbinary_game_layer_GDStrokeSurface;

import jall;
static import java_util_Arrays;
static import javax_microedition_lcdui_Graphics;

//Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data.
final class GDStrokeSurface : JObjectBase
{
    alias Arrays = java_util_Arrays.Arrays;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    private int stride; alias stride_jfield = stride;
    private int rows; alias rows_jfield = rows;
    private int[] pixels; alias pixels_jfield = pixels;
    private int left_jfield;
    private int top_jfield;
    private int right; alias right_jfield = right;
    private int bottom; alias bottom_jfield = bottom;
    private int color = cast(int) 0xff000000; alias color_jfield = color;
    private static __gshared GDStrokeSurface jcell_EMPTY;
    static ref GDStrokeSurface EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDStrokeSurface(0, 0);
}
    

    this(int width, int height)
    {
        this.stride = width;
        this.rows = height;
        this.pixels = jnewArray!(int[])(width * height);
        this.left_jfield = width;
        this.top_jfield = height;
    }
    

    int width()
    {
        return Math.max(0, this.right - this.left_jfield);
    }
    

    int height()
    {
        return Math.max(0, this.bottom - this.top_jfield);
    }
    

    int left()
    {
        return this.left_jfield;
    }
    

    int top()
    {
        return this.top_jfield;
    }
    

    void setColor(int rgb)
    {
        if (this !is GDStrokeSurface.EMPTY) {
            this.color = cast(int) 0xff000000 | rgb;
        }
    }
    

    void clear()
    {
        if (this.width() == 0) {
            return;
        }
        for (int y = this.top_jfield; y < this.bottom; y++) {
            Arrays.fill(this.pixels, y * this.stride + this.left_jfield, y * this.stride + this.right, 0);
        }
        this.left_jfield = this.stride;
        this.right = 0;
        this.top_jfield = this.rows;
        this.bottom = 0;
    }
    

    void stroke(double x1, double y1, double x2, double y2, double diameter)
    {
        if (diameter <= 0.0 || this is GDStrokeSurface.EMPTY) {
            return;
        }
        double radius = Math.max(0.5, diameter / 2.0);
        int minX = Math.max(0, jdoubleToInt(Math.floor(Math.min(x1, x2) - radius)));
        int minY = Math.max(0, jdoubleToInt(Math.floor(Math.min(y1, y2) - radius)));
        int maxX = Math.min(this.stride - 1, jdoubleToInt(Math.ceil(Math.max(x1, x2) + radius)));
        int maxY = Math.min(this.rows - 1, jdoubleToInt(Math.ceil(Math.max(y1, y2) + radius)));
        double dx = x2 - x1;
        double dy = y2 - y1;
        double squared = dx * dx + dy * dy;
        for (int y = minY; y <= maxY; y++) {
            for (int x = minX; x <= maxX; x++) {
                double t = (squared == 0.0 ? 0 : Math.max(0, Math.min(1, ((cast(double) (x) - x1) * dx + (cast(double) (y) - y1) * dy) / squared)));
                double rx = cast(double) (x) - x1 - t * dx;
                double ry = cast(double) (y) - y1 - t * dy;
                if (rx * rx + ry * ry <= radius * radius) {
                    this.pixels[y * this.stride + x] = this.color;
                    this.left_jfield = Math.min(this.left_jfield, x);
                    this.top_jfield = Math.min(this.top_jfield, y);
                    this.right = Math.max(this.right, x + 1);
                    this.bottom = Math.max(this.bottom, y + 1);
                }
            }
        }
    }
    

    int pixel(int x, int y)
    {
        if (x < this.left_jfield || x >= this.right || y < this.top_jfield || y >= this.bottom) {
            return 0;
        }
        return this.pixels[y * this.stride + x];
    }
    

    GDStrokeSurface snapshot()
    {
        if (this.width() == 0) {
            return GDStrokeSurface.EMPTY;
        }
        GDStrokeSurface image = new GDStrokeSurface(this.width(), this.height());
        image.left_jfield = 0;
        image.top_jfield = 0;
        image.right = image.stride;
        image.bottom = image.rows;
        for (int row = 0; row < image.rows; row++) {
            System.arraycopy(this.pixels, (row + this.top_jfield) * this.stride + this.left_jfield, image.pixels, row * image.stride, image.stride);
        }
        return image;
    }
    

    void paint(Graphics graphics, int x, int y)
    {
        if (this.width() > 0 && this.height() > 0) {
            graphics.drawRGB(this.pixels, this.top_jfield * this.stride + this.left_jfield, this.stride, x + this.left_jfield, y + this.top_jfield, this.width(), this.height(), true);
        }
    }
}

