/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/** Unscaled single-frame scene images, projected around the sprite center. */
@groovy.transform.CompileStatic
public final class GDWorldImage {
    private final Image source;

    private final int width;

    private final int height;

    private int[] original = new int[0];

    private boolean suppliedFrame;

    public synchronized void setFrame(final int[] pixels) {
        if (pixels.length != this.width * this.height) {
            throw new IllegalArgumentException('Incorrect frame dimensions');
        }
        // The producer clears its raster for the next pose while Android may still paint this one.
        if (this.original.length != pixels.length) {
            this.@original = new int[pixels.length];
        }
        System.arraycopy(pixels, 0, this.original, 0, pixels.length);
        this.@suppliedFrame = true;
        this.@lastAngle = -1;
    }

    private int[] rotated = new int[0];

    private int lastWidth;

    private int lastHeight;

    private int lastAngle = -1;

    public static class Source {
        public Image load(final String resource) throws Exception {
            return Image.createImage('/' + resource);
        }

    }

    private static Source loader = new Source();

    public static void install(final Source loader) {
        GDWorldImage.loader = loader;
    }

    public static Image load(final String resource) throws Exception {
        return GDWorldImage.loader.load(resource);
    }

    public GDWorldImage(final String resource) throws Exception {
        this.@source = GDWorldImage.load(resource);
        this.@width = this.source.getWidth();
        this.@height = this.source.getHeight();
    }

    public Image getSource() {
        return this.source;
    }

    public GDWorldImage(final Image image) {
        this.@source = image;
        this.@width = image.getWidth();
        this.@height = image.getHeight();
    }

    public GDWorldImage filter(final String type, final int amount, final int color) {
        final int[] pixels = new int[this.width * this.height];
        final int[] result = new int[pixels.length];
        this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height);
        final int size = Math.max(1, Math.min(amount, Math.max(this.width, this.height)));
        final boolean pixelate = type.equals('Pixelate');
        for (int y = 0; y < this.height; y++) {
            for (int x = 0; x < this.width; x++) {
                final int index = y * this.width + x;
                if (pixelate) {
                    final int sx = Math.min(this.width - 1, Math.divideExact(x, size) * size + Math.divideExact(size, 2));
                    final int sy = Math.min(this.height - 1, Math.divideExact(y, size) * size + Math.divideExact(size, 2));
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

    private static int panelCoordinate(final int position, final int span, final int sourceSpan, final int start, final int end, final boolean tiled) {
        final int first = Math.max(0, Math.min(start, Math.min(sourceSpan, span)));
        final int last = Math.max(0, Math.min(end, Math.min(sourceSpan, span) - first));
        if (position < first) {
            return position;
        }
        if (position >= span - last) {
            return sourceSpan - (span - position);
        }
        final int center = sourceSpan - first - last;
        if (center <= 0) {
            return Math.min(first, sourceSpan - 1);
        }
        return first + (tiled ? (position - first) % center : Math.divideExact((position - first) * center, (span - first - last)));
    }

    private int[] panelPixels = new int[0];

    private int panelWidth;

    private int panelHeight;

    private int[] panelBorders = new int[0];

    private boolean tiledPanel;

    public void panel(final Graphics graphics, final int x, final int y, final int w, final int h, final int[] borders, final boolean tiled) {
        if (w <= 0 || h <= 0 || ((long) w) * h > 4194304L) {
            return;
        }
        if (this.panelWidth != w || this.panelHeight != h || this.panelBorders !== borders || this.tiledPanel != tiled) {
            if (this.original.length == 0) {
                this.@original = new int[this.width * this.height];
                this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
            }
            if (this.panelPixels.length != w * h) {
                this.@panelPixels = new int[w * h];
            }
            for (int row = 0; row < h; row++) {
                final int sy = GDWorldImage.panelCoordinate(row, h, this.height, borders[1], borders[3], tiled);
                for (int col = 0; col < w; col++) {
                    final int sx = GDWorldImage.panelCoordinate(col, w, this.width, borders[0], borders[2], tiled);
                    this.panelPixels[row * w + col] = this.original[sy * this.width + sx];
                }
            }
            this.@panelWidth = w;
            this.@panelHeight = h;
            this.@panelBorders = borders;
            this.@tiledPanel = tiled;
        }
        graphics.drawRGB(this.panelPixels, 0, w, x, y, w, h, true);
    }

    private int lastAlpha = 255;

    private Image[] translucent = new Image[0];

    private Image tileImage(final int opacity) {
        if (opacity >= 255) {
            return this.source;
        }
        if (this.lastAlpha != opacity) {
            final int[] tinted = new int[this.width * this.height];
            this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height);
            for (int i = 0; i < tinted.length; i++) {
                final int alpha = Math.divideExact((tinted[i] >>> 24) * opacity, 255);
                tinted[i] = (tinted[i] & 0xffffff) | (alpha << 24);
            }
            this.@translucent = new Image[] {Image.createRGBImage(tinted, this.width, this.height, true)};
            this.@lastAlpha = opacity;
        }
        return this.translucent[0];
    }

    private Image[] repeated = new Image[0];

    private Image repeatedTile() {
        if (this.repeated.length == 0) {
            // A whole number of repeats preserves the texture phase when scrolling.
            final int width = Math.divideExact(256, this.width) * this.width;
            final int height = Math.divideExact(256, this.height) * this.height;
            final int[] sourcePixels = new int[this.width * this.height];
            this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height);
            final int[] pixels = new int[width * height];
            for (int y = 0; y < height; y++) {
                for (int x = 0; x < width; x += this.width) {
                    System.arraycopy(sourcePixels, (y % this.height) * this.width, pixels, y * width + x, this.width);
                }
            }
            this.@repeated = new Image[] {Image.createRGBImage(pixels, width, height, true)};
        }
        return this.repeated[0];
    }

    public void tile(final Graphics graphics, final int x, final int y, final int w, final int h, final int offsetX, final int offsetY, final int opacity) {
        if (opacity <= 0) {
            return;
        }
        final boolean repeat = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && ((long) w) * h > 256L * 256;
        final Image tile = this.suppliedFrame ? this.source : repeat ? this.repeatedTile() : this.tileImage(opacity);
        final int tileWidth = tile.getWidth();
        final int tileHeight = tile.getHeight();
        final int left = Math.max(x, graphics.getClipX());
        final int top = Math.max(y, graphics.getClipY());
        final int right = Math.min(x + w, graphics.getClipX() + graphics.getClipWidth());
        final int bottom = Math.min(y + h, graphics.getClipY() + graphics.getClipHeight());
        for (int row = top; row < bottom; ) {
            final int sy = Math.floorMod(row - y + offsetY, tileHeight);
            final int rows = Math.min(tileHeight - sy, bottom - row);
            for (int col = left; col < right; ) {
                final int sx = Math.floorMod(col - x + offsetX, tileWidth);
                final int columns = Math.min(tileWidth - sx, right - col);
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

    public void region(final Graphics graphics, final int x, final int y, final int maskX, final int maskY, final int maskWidth, final int maskHeight) {
        final int left = Math.max(x, maskX);
        final int top = Math.max(y, maskY);
        final int right = Math.min(x + this.width, maskX + maskWidth);
        final int bottom = Math.min(y + this.height, maskY + maskHeight);
        if (left < right && top < bottom) {
            graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP);
        }
    }

    private int lastTint = ((int) 0xffffffffL);

    private static int tint(final int pixel, final int tint) {
        if (tint == ((int) 0xffffffffL)) {
            return pixel;
        }
        final int alpha = Math.divideExact((pixel >>> 24) * (tint >>> 24), 255);
        final int red = Math.divideExact((pixel >> 16 & 255) * (tint >> 16 & 255), 255);
        final int green = Math.divideExact((pixel >> 8 & 255) * (tint >> 8 & 255), 255);
        final int blue = Math.divideExact((pixel & 255) * (tint & 255), 255);
        return alpha << 24 | red << 16 | green << 8 | blue;
    }

    public void draw(final Graphics graphics, final int x, final int y, final int angle, final int w, final int h) {
        this.draw(graphics, x, y, angle, w, h, ((int) 0xffffffffL));
    }

    public synchronized void draw(final Graphics graphics, final int x, final int y, final int angle, final int w, final int h, final int tint) {
        if (w <= 0 || h <= 0) {
            return;
        }
        final int heading = Math.floorMod(angle, 360);
        if (this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == ((int) 0xffffffffL)) {
            graphics.drawRGB(this.original, 0, w, x, y, w, h, true);
            return;
        }
        if (!this.suppliedFrame && ((tint == ((int) 0xffffffffL) && heading == 0 && w == this.width && h == this.height) || ((long) w) * h > 1048576)) {
            final int left = Math.max(x, graphics.getClipX());
            final int top = Math.max(y, graphics.getClipY());
            final int right = Math.min(x + this.width, graphics.getClipX() + graphics.getClipWidth());
            final int bottom = Math.min(y + this.height, graphics.getClipY() + graphics.getClipHeight());
            if (left < right && top < bottom) {
                graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP);
            }
            return;
        }
        final int columns = heading == 0 ? w : ((int) Math.ceil(Math.hypot(w, h)));
        final int rows = heading == 0 ? h : columns;
        final int drawX = x + Math.divideExact((w - columns), 2);
        final int drawY = y + Math.divideExact((h - rows), 2);
        if (drawX + columns <= graphics.getClipX() || drawY + rows <= graphics.getClipY() || drawX >= graphics.getClipX() + graphics.getClipWidth() || drawY >= graphics.getClipY() + graphics.getClipHeight()) {
            return;
        }
        if (this.original.length == 0) {
            this.@original = new int[this.width * this.height];
            this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
        }
        if (this.rotated.length != columns * rows) {
            this.@rotated = new int[columns * rows];
        }
        if (this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint) {
            final double cos = Math.cos(Math.toRadians(heading));
            final double sin = Math.sin(Math.toRadians(heading));
            for (int row = 0; row < rows; row++) {
                final double dy = row + 0.5d - rows * 0.5d;
                for (int col = 0; col < columns; col++) {
                    final double dx = col + 0.5d - columns * 0.5d;
                    final int sx = ((int) Math.floor(this.width * 0.5d + (cos * dx + sin * dy) * this.width / w));
                    final int sy = ((int) Math.floor(this.height * 0.5d + (-sin * dx + cos * dy) * this.height / h));
                    this.rotated[row * columns + col] = sx < 0 || sy < 0 || sx >= this.width || sy >= this.height ? 0 : GDWorldImage.tint(this.original[sy * this.width + sx], tint);
                }
            }
            this.@lastWidth = w;
            this.@lastHeight = h;
            this.@lastAngle = heading;
            this.@lastTint = tint;
        }
        graphics.drawRGB(this.rotated, 0, columns, drawX, drawY, columns, rows, true);
    }

}


