// Generated Code Do Not Modify
module org_allbinary_game_layer_GDWorldImage;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;

//Unscaled single-frame scene images, projected around the sprite center.
final class GDWorldImage : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    private Image source; alias source_jfield = source;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private int[] original; alias original_jfield = original;
    private bool suppliedFrame; alias suppliedFrame_jfield = suppliedFrame;
    private int[] rotated; alias rotated_jfield = rotated;
    private int lastWidth; alias lastWidth_jfield = lastWidth;
    private int lastHeight; alias lastHeight_jfield = lastHeight;
    private int lastAngle = -1; alias lastAngle_jfield = lastAngle;
    private int[] panelPixels; alias panelPixels_jfield = panelPixels;
    private int panelWidth; alias panelWidth_jfield = panelWidth;
    private int panelHeight; alias panelHeight_jfield = panelHeight;
    private int[] panelBorders; alias panelBorders_jfield = panelBorders;
    private bool tiledPanel; alias tiledPanel_jfield = tiledPanel;
    private int lastAlpha = 255; alias lastAlpha_jfield = lastAlpha;
    private Image[] translucent; alias translucent_jfield = translucent;
    private Image[] repeated; alias repeated_jfield = repeated;
    private int lastTint = cast(int) 0xffffffff; alias lastTint_jfield = lastTint;
    private static __gshared GDWorldImage.Source jcell_loader;
    private static ref GDWorldImage.Source loader() { jclinit(); return jcell_loader; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_loader = new GDWorldImage.Source();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDWorldImage()
{
    this.original = jnewArray!(int[])(0);
    this.rotated = jnewArray!(int[])(0);
    this.panelPixels = jnewArray!(int[])(0);
    this.panelBorders = jnewArray!(int[])(0);
    this.translucent = jnewArray!(Image[])(0);
    this.repeated = jnewArray!(Image[])(0);
}
    

    void setFrame(int[] pixels)
    {
        if (cast(int) pixels.length != this.width * this.height) {
            throw jthrowable(new JIllegalArgumentException("Incorrect frame dimensions"));
        }
        if (cast(int) this.original.length != cast(int) pixels.length) {
            this.original = jnewArray!(int[])(cast(int) pixels.length);
        }
        System.arraycopy(pixels, 0, this.original, 0, cast(int) pixels.length);
        this.suppliedFrame = true;
        this.lastAngle = -1;
    }
    

    static void install(GDWorldImage.Source loader)
    {
        GDWorldImage.loader = loader;
    }
    

    static Image load(string resource)
    {
        return GDWorldImage.loader.load(resource);
    }
    

    this(string resource)
    {
        this.jfields_GDWorldImage();
        this.source = GDWorldImage.load(resource);
        this.width = this.source.getWidth();
        this.height = this.source.getHeight();
    }
    

    Image getSource()
    {
        return this.source;
    }
    

    this(Image image)
    {
        this.jfields_GDWorldImage();
        this.source = image;
        this.width = image.getWidth();
        this.height = image.getHeight();
    }
    

    GDWorldImage filter(string type, int amount, int color)
    {
        int[] pixels = jnewArray!(int[])(this.width * this.height);
        int[] result = jnewArray!(int[])(cast(int) pixels.length);
        this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height);
        int size = Math.max(1, Math.min(amount, Math.max(this.width, this.height)));
        bool pixelate = jstring_equals(type, "Pixelate");
        for (int y = 0; y < this.height; y++) {
            for (int x = 0; x < this.width; x++) {
                int index = y * this.width + x;
                if (pixelate) {
                    int sx = Math.min(this.width - 1, jdiv(x, size) * size + size / 2);
                    int sy = Math.min(this.height - 1, jdiv(y, size) * size + size / 2);
                    result[index] = pixels[sy * this.width + sx];
                } else {
                    result[index] = pixels[index];
                    if ((pixels[index] >>> 24) > 0) {
                        continue;
                    }
                    for (int row = Math.max(0, y - size); row <= Math.min(this.height - 1, y + size); row++) {
                        for (int col = Math.max(0, x - size); col <= Math.min(this.width - 1, x + size); col++) {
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
    

    static int panelCoordinate(int position, int span, int sourceSpan, int start, int end, bool tiled)
    {
        int first = Math.max(0, Math.min(start, Math.min(sourceSpan, span)));
        int last = Math.max(0, Math.min(end, Math.min(sourceSpan, span) - first));
        if (position < first) {
            return position;
        }
        if (position >= span - last) {
            return sourceSpan - (span - position);
        }
        int center = sourceSpan - first - last;
        if (center <= 0) {
            return Math.min(first, sourceSpan - 1);
        }
        return first + ((tiled ? jrem((position - first), center) : jdiv((position - first) * center, (span - first - last))));
    }
    

    void panel(Graphics graphics, int x, int y, int w, int h, int[] borders, bool tiled)
    {
        if (w <= 0 || h <= 0 || cast(long) (w) * cast(long) (h) > 4194304L) {
            return;
        }
        if (this.panelWidth != w || this.panelHeight != h || this.panelBorders !is borders || this.tiledPanel != tiled) {
            if (cast(int) this.original.length == 0) {
                this.original = jnewArray!(int[])(this.width * this.height);
                this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
            }
            if (cast(int) this.panelPixels.length != w * h) {
                this.panelPixels = jnewArray!(int[])(w * h);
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
    

    private Image tileImage(int opacity)
    {
        if (opacity >= 255) {
            return this.source;
        }
        if (this.lastAlpha != opacity) {
            int[] tinted = jnewArray!(int[])(this.width * this.height);
            this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height);
            for (int i = 0; i < cast(int) tinted.length; i++) {
                int alpha = (tinted[i] >>> 24) * opacity / 255;
                tinted[i] = (tinted[i] & 0xffffff) | (alpha << 24);
            }
            this.translucent = jtyped(cast(Image[])[Image.createRGBImage(tinted, this.width, this.height, true)]);
            this.lastAlpha = opacity;
        }
        return this.translucent[0];
    }
    

    private Image repeatedTile()
    {
        if (cast(int) this.repeated.length == 0) {
            int width = jdiv(256, this.width) * this.width;
            int height = jdiv(256, this.height) * this.height;
            int[] sourcePixels = jnewArray!(int[])(this.width * this.height);
            this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height);
            int[] pixels = jnewArray!(int[])(width * height);
            for (int y = 0; y < height; y++) {
                for (int x = 0; x < width; x += this.width) {
                    System.arraycopy(sourcePixels, (jrem(y, this.height)) * this.width, pixels, y * width + x, this.width);
                }
            }
            this.repeated = jtyped(cast(Image[])[Image.createRGBImage(pixels, width, height, true)]);
        }
        return this.repeated[0];
    }
    

    void tile(Graphics graphics, int x, int y, int w, int h, int offsetX, int offsetY, int opacity)
    {
        if (opacity <= 0) {
            return;
        }
        bool repeat = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && cast(long) (w) * cast(long) (h) > 256L * 256L;
        Image tile = (this.suppliedFrame ? this.source : (repeat ? this.repeatedTile() : this.tileImage(opacity)));
        int tileWidth = tile.getWidth();
        int tileHeight = tile.getHeight();
        int left = Math.max(x, graphics.getClipX());
        int top = Math.max(y, graphics.getClipY());
        int right = Math.min(x + w, graphics.getClipX() + graphics.getClipWidth());
        int bottom = Math.min(y + h, graphics.getClipY() + graphics.getClipHeight());
        for (int row = top; row < bottom; ) {
            int sy = Math.floorMod(row - y + offsetY, tileHeight);
            int rows = Math.min(tileHeight - sy, bottom - row);
            for (int col = left; col < right; ) {
                int sx = Math.floorMod(col - x + offsetX, tileWidth);
                int columns = Math.min(tileWidth - sx, right - col);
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
    

    void region(Graphics graphics, int x, int y, int maskX, int maskY, int maskWidth, int maskHeight)
    {
        int left = Math.max(x, maskX);
        int top = Math.max(y, maskY);
        int right = Math.min(x + this.width, maskX + maskWidth);
        int bottom = Math.min(y + this.height, maskY + maskHeight);
        if (left < right && top < bottom) {
            graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP);
        }
    }
    

    static int tint(int pixel, int tint)
    {
        if (tint == cast(int) 0xffffffff) {
            return pixel;
        }
        int alpha = (pixel >>> 24) * (tint >>> 24) / 255;
        int red = (pixel >> 16 & 255) * (tint >> 16 & 255) / 255;
        int green = (pixel >> 8 & 255) * (tint >> 8 & 255) / 255;
        int blue = (pixel & 255) * (tint & 255) / 255;
        return alpha << 24 | red << 16 | green << 8 | blue;
    }
    

    void draw(Graphics graphics, int x, int y, int angle, int w, int h)
    {
        this.draw(graphics, x, y, angle, w, h, cast(int) 0xffffffff);
    }
    

    void draw(Graphics graphics, int x, int y, int angle, int w, int h, int tint)
    {
        if (w <= 0 || h <= 0) {
            return;
        }
        int heading = Math.floorMod(angle, 360);
        if (this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == cast(int) 0xffffffff) {
            graphics.drawRGB(this.original, 0, w, x, y, w, h, true);
            return;
        }
        if (!this.suppliedFrame && ((tint == cast(int) 0xffffffff && heading == 0 && w == this.width && h == this.height) || cast(long) (w) * cast(long) (h) > 1048576L)) {
            int left = Math.max(x, graphics.getClipX());
            int top = Math.max(y, graphics.getClipY());
            int right = Math.min(x + this.width, graphics.getClipX() + graphics.getClipWidth());
            int bottom = Math.min(y + this.height, graphics.getClipY() + graphics.getClipHeight());
            if (left < right && top < bottom) {
                graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP);
            }
            return;
        }
        int columns = (heading == 0 ? w : jdoubleToInt(Math.ceil(Math.hypot(w, h))));
        int rows = (heading == 0 ? h : columns);
        int drawX = x + (w - columns) / 2;
        int drawY = y + (h - rows) / 2;
        if (drawX + columns <= graphics.getClipX() || drawY + rows <= graphics.getClipY() || drawX >= graphics.getClipX() + graphics.getClipWidth() || drawY >= graphics.getClipY() + graphics.getClipHeight()) {
            return;
        }
        if (cast(int) this.original.length == 0) {
            this.original = jnewArray!(int[])(this.width * this.height);
            this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
        }
        if (cast(int) this.rotated.length != columns * rows) {
            this.rotated = jnewArray!(int[])(columns * rows);
        }
        if (this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint) {
            double cos = Math.cos(Math.toRadians(heading));
            double sin = Math.sin(Math.toRadians(heading));
            for (int row = 0; row < rows; row++) {
                double dy = cast(double) (row) + 0.5 - cast(double) (rows) * 0.5;
                for (int col = 0; col < columns; col++) {
                    double dx = cast(double) (col) + 0.5 - cast(double) (columns) * 0.5;
                    int sx = jdoubleToInt(Math.floor(cast(double) (this.width) * 0.5 + (cos * dx + sin * dy) * cast(double) (this.width) / cast(double) (w)));
                    int sy = jdoubleToInt(Math.floor(cast(double) (this.height) * 0.5 + (-sin * dx + cos * dy) * cast(double) (this.height) / cast(double) (h)));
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

    static class Source : JObjectBase
    {
        

        Image load(string resource)
        {
            return Image.createImage("/" ~ jstr(resource));
        }
    }
}

