// Generated Code Do Not Modify

using System;
using System.Linq;
using System.Runtime.CompilerServices;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// Unscaled single-frame scene images, projected around the sprite center. 
public class GDWorldImage
{
    private readonly Image source;
    private readonly int width;
    private readonly int height;
    private int[] original = new int[0];
    private bool suppliedFrame = false;
    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual void setFrame(int[] pixels)
    {
        if (pixels.Length != this.width * this.height) {
            throw new ArgumentException("Incorrect frame dimensions");
        }
        if (this.original.Length != pixels.Length) {
            this.original = new int[pixels.Length];
        }
        Array.Copy((Array) pixels, 0, (Array) this.original, 0, pixels.Length);
        this.suppliedFrame = true;
        this.lastAngle = -1;
    }

    private int[] rotated = new int[0];
    private int lastWidth = 0;
    private int lastHeight = 0;
    private int lastAngle = -1;
    public class Source
    {
        // throws Exception
        public virtual Image load(string resource)
        {
            return Image.createImage("/" + JavaText.of(resource));
        }

    }
    private static Source loader = new Source();
    public static void install(Source loader)
    {
        GDWorldImage.loader = loader;
    }

    // throws Exception
    public static Image load(string resource)
    {
        return GDWorldImage.loader.load(resource);
    }

    public GDWorldImage(string resource)
    {
        this.source = GDWorldImage.load(resource);
        this.width = this.source.getWidth();
        this.height = this.source.getHeight();
    }

    public virtual Image getSource()
    {
        return this.source;
    }

    public GDWorldImage(Image image)
    {
        this.source = image;
        this.width = image.getWidth();
        this.height = image.getHeight();
    }

    public virtual GDWorldImage filter(string type, int amount, int color)
    {
        int[] pixels = new int[this.width * this.height];
        int[] result = new int[pixels.Length];
        this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height);
        int size = Math.Max(1, Math.Min(amount, Math.Max(this.width, this.height)));
        bool pixelate = type.Equals("Pixelate");
        for (int y = 0; y < this.height; y++) {
            for (int x = 0; x < this.width; x++) {
                int index = y * this.width + x;
                if (pixelate) {
                    int sx = Math.Min(this.width - 1, JavaOps.div(x, size) * size + size / 2);
                    int sy = Math.Min(this.height - 1, JavaOps.div(y, size) * size + size / 2);
                    result[index] = pixels[sy * this.width + sx];
                } else {
                    result[index] = pixels[index];
                    if ((pixels[index] >>> 24) > 0) {
                        continue;
                    }
                    for (int row = Math.Max(0, y - size); row <= Math.Min(this.height - 1, y + size); row++) {
                        for (int col = Math.Max(0, x - size); col <= Math.Min(this.width - 1, x + size); col++) {
                            if ((col - x) * (col - x) + (row - y) * (row - y) <= size * size && (pixels[row * this.width + col] >>> 24) > 0) {
                                result[index] = color;
                                break;
                            }
                        }
                        if (result[index] == color) {
                            break;
                        }
                    }
                }
            }
        }
        return new GDWorldImage(Image.createRGBImage(result, this.width, this.height, true));
    }

    private static int panelCoordinate(int position, int span, int sourceSpan, int start, int end, bool tiled)
    {
        int first = Math.Max(0, Math.Min(start, Math.Min(sourceSpan, span)));
        int last = Math.Max(0, Math.Min(end, Math.Min(sourceSpan, span) - first));
        if (position < first) {
            return position;
        }
        if (position >= span - last) {
            return sourceSpan - (span - position);
        }
        int center = sourceSpan - first - last;
        if (center <= 0) {
            return Math.Min(first, sourceSpan - 1);
        }
        return first + ((tiled ? JavaOps.rem((position - first), center) : JavaOps.div((position - first) * center, (span - first - last))));
    }

    private int[] panelPixels = new int[0];
    private int panelWidth = 0;
    private int panelHeight = 0;
    private int[] panelBorders = new int[0];
    private bool tiledPanel = false;
    public virtual void panel(Graphics graphics, int x, int y, int w, int h, int[] borders, bool tiled)
    {
        if (w <= 0 || h <= 0 || unchecked(((long) w)) * unchecked(((long) h)) > 4194304L) {
            return;
        }
        if (this.panelWidth != w || this.panelHeight != h || this.panelBorders != borders || this.tiledPanel != tiled) {
            if (this.original.Length == 0) {
                this.original = new int[this.width * this.height];
                this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
            }
            if (this.panelPixels.Length != w * h) {
                this.panelPixels = new int[w * h];
            }
            for (int row = 0; row < h; row++) {
                int sy = GDWorldImage.panelCoordinate(row, h, this.height, borders[1], borders[3], tiled);
                for (int col = 0; col < w; col++) {
                    int sx = GDWorldImage.panelCoordinate(col, w, this.width, borders[0], borders[2], tiled);
                    this.panelPixels[row * w + col] = this.original[sy * this.width + sx];
                }
            }
            this.panelWidth = w;
            this.panelHeight = h;
            this.panelBorders = borders;
            this.tiledPanel = tiled;
        }
        graphics.drawRGB(this.panelPixels, 0, w, x, y, w, h, true);
    }

    private int lastAlpha = 255;
    private Image[] translucent = new Image[0];
    private Image tileImage(int opacity)
    {
        if (opacity >= 255) {
            return this.source;
        }
        if (this.lastAlpha != opacity) {
            int[] tinted = new int[this.width * this.height];
            this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height);
            for (int i = 0; i < tinted.Length; i++) {
                int alpha = (tinted[i] >>> 24) * opacity / 255;
                tinted[i] = (tinted[i] & 0xffffff) | (alpha << 24);
            }
            this.translucent = new Image[] { Image.createRGBImage(tinted, this.width, this.height, true) };
            this.lastAlpha = opacity;
        }
        return this.translucent[0];
    }

    private Image[] repeated = new Image[0];
    private Image repeatedTile()
    {
        if (this.repeated.Length == 0) {
            int width = JavaOps.div(256, this.width) * this.width;
            int height = JavaOps.div(256, this.height) * this.height;
            int[] sourcePixels = new int[this.width * this.height];
            this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height);
            int[] pixels = new int[width * height];
            for (int y = 0; y < height; y++) {
                for (int x = 0; x < width; x += this.width) {
                    Array.Copy((Array) sourcePixels, (JavaOps.rem(y, this.height)) * this.width, (Array) pixels, y * width + x, this.width);
                }
            }
            this.repeated = new Image[] { Image.createRGBImage(pixels, width, height, true) };
        }
        return this.repeated[0];
    }

    public virtual void tile(Graphics graphics, int x, int y, int w, int h, int offsetX, int offsetY, int opacity)
    {
        if (opacity <= 0) {
            return;
        }
        bool repeat = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && unchecked(((long) w)) * unchecked(((long) h)) > unchecked(256L * 256L);
        Image tile = (this.suppliedFrame ? this.source : (repeat ? this.repeatedTile() : this.tileImage(opacity)));
        int tileWidth = tile.getWidth();
        int tileHeight = tile.getHeight();
        int left = Math.Max(x, graphics.getClipX());
        int top = Math.Max(y, graphics.getClipY());
        int right = Math.Min(x + w, JavaOps.plus(graphics.getClipX(), graphics.getClipWidth()));
        int bottom = Math.Min(y + h, JavaOps.plus(graphics.getClipY(), graphics.getClipHeight()));
        for (int row = top; row < bottom; ) {
            int sy = global::java.lang.JavaMath.floorMod(row - y + offsetY, tileHeight);
            int rows = Math.Min(tileHeight - sy, bottom - row);
            for (int col = left; col < right; ) {
                int sx = global::java.lang.JavaMath.floorMod(col - x + offsetX, tileWidth);
                int columns = Math.Min(tileWidth - sx, right - col);
                if (this.suppliedFrame) {
                    graphics.drawRGB(this.original, sy * tileWidth + sx, tileWidth, col, row, columns, rows, true);
                } else {
                    graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics.LEFT | Graphics.TOP);
                }
                col += columns;
            }
            row += rows;
        }
    }

    public virtual void region(Graphics graphics, int x, int y, int maskX, int maskY, int maskWidth, int maskHeight)
    {
        int left = Math.Max(x, maskX);
        int top = Math.Max(y, maskY);
        int right = Math.Min(x + this.width, maskX + maskWidth);
        int bottom = Math.Min(y + this.height, maskY + maskHeight);
        if (left < right && top < bottom) {
            graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP);
        }
    }

    private int lastTint = unchecked((int) 0xffffffff);
    private static int tint(int pixel, int tint)
    {
        if (tint == unchecked((int) 0xffffffff)) {
            return pixel;
        }
        int alpha = (pixel >>> 24) * (tint >>> 24) / 255;
        int red = (pixel >> 16 & 255) * (tint >> 16 & 255) / 255;
        int green = (pixel >> 8 & 255) * (tint >> 8 & 255) / 255;
        int blue = (pixel & 255) * (tint & 255) / 255;
        return alpha << 24 | red << 16 | green << 8 | blue;
    }

    public virtual void draw(Graphics graphics, int x, int y, int angle, int w, int h)
    {
        this.draw(graphics, x, y, angle, w, h, unchecked((int) 0xffffffff));
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual void draw(Graphics graphics, int x, int y, int angle, int w, int h, int tint)
    {
        if (w <= 0 || h <= 0) {
            return;
        }
        int heading = global::java.lang.JavaMath.floorMod(angle, 360);
        if (this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == unchecked((int) 0xffffffff)) {
            graphics.drawRGB(this.original, 0, w, x, y, w, h, true);
            return;
        }
        if (!this.suppliedFrame && ((tint == unchecked((int) 0xffffffff) && heading == 0 && w == this.width && h == this.height) || unchecked(((long) w)) * unchecked(((long) h)) > 1048576L)) {
            int left = Math.Max(x, graphics.getClipX());
            int top = Math.Max(y, graphics.getClipY());
            int right = Math.Min(x + this.width, JavaOps.plus(graphics.getClipX(), graphics.getClipWidth()));
            int bottom = Math.Min(y + this.height, JavaOps.plus(graphics.getClipY(), graphics.getClipHeight()));
            if (left < right && top < bottom) {
                graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP);
            }
            return;
        }
        int columns = (heading == 0 ? w : ((int) Math.Ceiling(global::java.lang.JavaMath.hypot(w, h))));
        int rows = (heading == 0 ? h : columns);
        int drawX = x + (w - columns) / 2;
        int drawY = y + (h - rows) / 2;
        if (drawX + columns <= graphics.getClipX() || drawY + rows <= graphics.getClipY() || drawX >= graphics.getClipX() + graphics.getClipWidth() || drawY >= graphics.getClipY() + graphics.getClipHeight()) {
            return;
        }
        if (this.original.Length == 0) {
            this.original = new int[this.width * this.height];
            this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
        }
        if (this.rotated.Length != columns * rows) {
            this.rotated = new int[columns * rows];
        }
        if (this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint) {
            double cos = Math.Cos(((heading) * 0.017453292519943295));
            double sin = Math.Sin(((heading) * 0.017453292519943295));
            for (int row = 0; row < rows; row++) {
                double dy = ((double) row) + 0.5 - ((double) rows) * 0.5;
                for (int col = 0; col < columns; col++) {
                    double dx = ((double) col) + 0.5 - ((double) columns) * 0.5;
                    int sx = ((int) Math.Floor(((double) this.width) * 0.5 + (cos * dx + sin * dy) * ((double) this.width) / ((double) w)));
                    int sy = ((int) Math.Floor(((double) this.height) * 0.5 + (-sin * dx + cos * dy) * ((double) this.height) / ((double) h)));
                    this.rotated[row * columns + col] = (sx < 0 || sy < 0 || sx >= this.width || sy >= this.height ? 0 : GDWorldImage.tint(this.original[sy * this.width + sx], tint));
                }
            }
            this.lastWidth = w;
            this.lastHeight = h;
            this.lastAngle = heading;
            this.lastTint = tint;
        }
        graphics.drawRGB(this.rotated, 0, columns, drawX, drawY, columns, rows, true);
    }

}

