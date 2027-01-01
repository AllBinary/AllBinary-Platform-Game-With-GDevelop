// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';

// Unscaled single-frame scene images, projected around the sprite center. 
class GDWorldImage {
    static Source loader = Source();
    dynamic source;
    int width = 0;
    int height = 0;
    late List<int> original;
    bool suppliedFrame = false;
    late List<int> rotated;
    int lastWidth = 0;
    int lastHeight = 0;
    int lastAngle = 0;
    late List<int> panelPixels;
    int panelWidth = 0;
    int panelHeight = 0;
    late List<int> panelBorders;
    bool tiledPanel = false;
    int lastAlpha = 0;
    late List<Image?> translucent;
    late List<Image?> repeated;
    int lastTint = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDWorldImage() {
    
    
    
    this.original = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.suppliedFrame = false;
    this.rotated = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.lastWidth = 0;
    this.lastHeight = 0;
    this.lastAngle = -1;
    this.panelPixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.panelWidth = 0;
    this.panelHeight = 0;
    this.panelBorders = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.tiledPanel = false;
    this.lastAlpha = 255;
    this.translucent = List<Image?>.filled(0, null);
    this.repeated = List<Image?>.filled(0, null);
    this.lastTint = -1;
    }
    

    void setFrame(dynamic pixels) {
        if (pixels.length != jint(this.width * this.height)) {
            throw JException('IllegalArgumentException', "Incorrect frame dimensions");
        }
        if (this.original.length != pixels.length) {
            this.original = jTagJavaArray('INT', List<int>.filled(pixels.length, 0));
        }
        JSystem.arraycopy(pixels, 0, this.original, 0, pixels.length);
        this.suppliedFrame = true;
        this.lastAngle = -1;
    }
    

    static void install(Source loader) {
        GDWorldImage.loader = loader;
    }
    

    static dynamic load(dynamic resource) {
        return GDWorldImage.loader.load(resource);
    }
    

    factory GDWorldImage(dynamic p0) {
        if (jMatchesJavaReference<String>(p0)) {
            return GDWorldImage.with1_1(p0);
        }
        if (jMatchesJavaReference<Image>(p0)) {
            return GDWorldImage.with1_2(p0);
        }
        return GDWorldImage.with1_1(p0);
    }

    GDWorldImage.with1_1(dynamic resource) {
        this.initFieldsGDWorldImage();
        this.source = GDWorldImage.load(resource);
        this.width = this.source.getWidth();
        this.height = this.source.getHeight();
    }
    

    dynamic getSource() {
        return this.source;
    }
    

    GDWorldImage.with1_2(dynamic image) {
        this.initFieldsGDWorldImage();
        this.source = image;
        this.width = image.getWidth();
        this.height = image.getHeight();
    }
    

    GDWorldImage filter(String type, int amount, int color) {
        final List<int> pixels = jTagJavaArray('INT', List<int>.filled(jint(this.width * this.height), 0));
        final List<int> result = jTagJavaArray('INT', List<int>.filled(pixels.length, 0));
        this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height);
        final int size = JMath.maxInt(1, JMath.minInt(amount, (this.width > this.height ? this.width : this.height)));
        final bool pixelate = (type == "Pixelate");
        for (int y = 0; y < this.height; y++) {
            for (int x = 0; x < this.width; x++) {
                final int index = jint(y * this.width + x);
                if (pixelate) {
                    final int sx = JMath.minInt(jint(this.width - 1), jint(x ~/ size * size + size ~/ 2));
                    final int sy = JMath.minInt(jint(this.height - 1), jint(y ~/ size * size + size ~/ 2));
                    result[index] = pixels[sy * this.width + sx];
                } else {
                    result[index] = pixels[index];
                    if ((((pixels[index]) & 0xFFFFFFFF) >> 24) > 0) {
                        continue;
                    }
                    for (int row = JMath.maxInt(0, y - size); row <= JMath.minInt(jint(this.height - 1), jint(y + size)); row = jint(row + 1)) {
                        for (int col = JMath.maxInt(0, x - size); col <= JMath.minInt(jint(this.width - 1), jint(x + size)); col = jint(col + 1)) {
                            if (jint((col - x) * (col - x) + (row - y) * (row - y)) <= jint(size * size) && (((pixels[row * this.width + col]) & 0xFFFFFFFF) >> 24) > 0) {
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
        return GDWorldImage.with1_2(Image.createRGBImage(result, this.width, this.height, true));
    }
    

    static int panelCoordinate(int position, int span, int sourceSpan, int start, int end, bool tiled) {
        final int first = JMath.maxInt(0, JMath.minInt(start, (sourceSpan < span ? sourceSpan : span)));
        final int last = JMath.maxInt(0, JMath.minInt(end, jint((sourceSpan < span ? sourceSpan : span) - first)));
        if (position < first) {
            return position;
        }
        if (position >= jint(span - last)) {
            return jint(sourceSpan - (span - position));
        }
        final int center = jint(sourceSpan - first - last);
        if (center <= 0) {
            return JMath.minInt(first, jint(sourceSpan - 1));
        }
        return jint(first + ((tiled ? (jint((position - first))).remainder(center) : jint(jint((position - first) * center) ~/ jint((span - first - last))))));
    }
    

    void panel(dynamic graphics, int x, int y, int w, int h, List<int> borders, bool tiled) {
        if (w <= 0 || h <= 0 || w * h > 4194304) {
            return;
        }
        if (this.panelWidth != w || this.panelHeight != h || !identical(this.panelBorders, borders) || this.tiledPanel != tiled) {
            if (this.original.length == 0) {
                this.original = jTagJavaArray('INT', List<int>.filled(jint(this.width * this.height), 0));
                this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
            }
            if (this.panelPixels.length != jint(w * h)) {
                this.panelPixels = jTagJavaArray('INT', List<int>.filled(jint(w * h), 0));
            }
            for (int row = 0; row < h; row++) {
                final int sy = GDWorldImage.panelCoordinate(row, h, this.height, borders[1], borders[3], tiled);
                for (int col = 0; col < w; col++) {
                    final int sx = GDWorldImage.panelCoordinate(col, w, this.width, borders[0], borders[2], tiled);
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
    

    Image tileImage(int opacity) {
        if (opacity >= 255) {
            return this.source;
        }
        if (this.lastAlpha != opacity) {
            final List<int> tinted = jTagJavaArray('INT', List<int>.filled(jint(this.width * this.height), 0));
            this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height);
            for (int i = 0; i < tinted.length; i++) {
                final int alpha = jint((((tinted[i]) & 0xFFFFFFFF) >> 24) * opacity) ~/ 255;
                tinted[i] = jint((tinted[i] & 0xffffff) | (alpha << 24));
            }
            this.translucent = <Image?>[Image.createRGBImage(tinted, this.width, this.height, true)];
            this.lastAlpha = opacity;
        }
        return (this.translucent[0] as dynamic);
    }
    

    Image repeatedTile() {
        if (this.repeated.length == 0) {
            final int width = jint(256 ~/ this.width * this.width);
            final int height = jint(256 ~/ this.height * this.height);
            final List<int> sourcePixels = jTagJavaArray('INT', List<int>.filled(jint(this.width * this.height), 0));
            this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height);
            final List<int> pixels = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
            for (int y = 0; y < height; y++) {
                for (int x = 0; x < width; x = jint(x + this.width)) {
                    JSystem.arraycopy(sourcePixels, jint((y % this.height) * this.width), pixels, jint(y * width + x), this.width);
                }
            }
            this.repeated = <Image?>[Image.createRGBImage(pixels, width, height, true)];
        }
        return (this.repeated[0] as dynamic);
    }
    

    void tile(dynamic graphics, int x, int y, int w, int h, int offsetX, int offsetY, int opacity) {
        if (opacity <= 0) {
            return;
        }
        final bool repeat = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && w * h > 256 * 256;
        final Image tile = (this.suppliedFrame ? this.source : (repeat ? this.repeatedTile() : this.tileImage(opacity)));
        final int tileWidth = tile.getWidth();
        final int tileHeight = tile.getHeight();
        final int left = JMath.maxInt(x, graphics.getClipX());
        final int top = JMath.maxInt(y, graphics.getClipY());
        final int right = JMath.minInt(jint(x + w), jint(graphics.getClipX() + (graphics.getClipWidth() as int)));
        final int bottom = JMath.minInt(jint(y + h), jint(graphics.getClipY() + (graphics.getClipHeight() as int)));
        for (int row = top; row < bottom; ) {
            final int sy = JMath.floorMod(jint(row - y + offsetY), tileHeight);
            final int rows = JMath.minInt(jint(tileHeight - sy), jint(bottom - row));
            for (int col = left; col < right; ) {
                final int sx = JMath.floorMod(jint(col - x + offsetX), tileWidth);
                final int columns = JMath.minInt(jint(tileWidth - sx), jint(right - col));
                if (this.suppliedFrame) {
                    graphics.drawRGB(this.original, jint(sy * tileWidth + sx), tileWidth, col, row, columns, rows, true);
                } else {
                    graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics.LEFT | Graphics.TOP);
                }
                col = jint(col + columns);
            }
            row = jint(row + rows);
        }
    }
    

    void region(dynamic graphics, int x, int y, int maskX, int maskY, int maskWidth, int maskHeight) {
        final int left = (x > maskX ? x : maskX);
        final int top = (y > maskY ? y : maskY);
        final int right = JMath.minInt(jint(x + this.width), jint(maskX + maskWidth));
        final int bottom = JMath.minInt(jint(y + this.height), jint(maskY + maskHeight));
        if (left < right && top < bottom) {
            graphics.drawRegion(this.source, jint(left - x), jint(top - y), jint(right - left), jint(bottom - top), 0, left, top, Graphics.LEFT | Graphics.TOP);
        }
    }
    

    static int tint(int pixel, int tint) {
        if (tint == -1) {
            return pixel;
        }
        final int alpha = (((pixel) & 0xFFFFFFFF) >> 24) * (((tint) & 0xFFFFFFFF) >> 24) ~/ 255;
        final int red = (pixel >> 16 & 255) * (tint >> 16 & 255) ~/ 255;
        final int green = (pixel >> 8 & 255) * (tint >> 8 & 255) ~/ 255;
        final int blue = (pixel & 255) * (tint & 255) ~/ 255;
        return jint(alpha << 24 | red << 16 | green << 8 | blue);
    }
    

    void draw([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone, dynamic p5 = jnone, dynamic p6 = jnone]) {
        if (!identical(p5, jnone) && identical(p6, jnone) && jMatchesJavaReference<Graphics>(p0) && p1 is int && p2 is int && p3 is int && p4 is int && p5 is int) {
            this.draw$6(p0, p1, p2, p3, p4, p5);
            return;
        }
        if (!identical(p6, jnone) && jMatchesJavaReference<Graphics>(p0) && p1 is int && p2 is int && p3 is int && p4 is int && p5 is int && p6 is int) {
            this.draw$7(p0, p1, p2, p3, p4, p5, p6);
            return;
        }
        throw JException('NoSuchMethodError', 'draw');
    }

    void draw$6(dynamic graphics, int x, int y, int angle, int w, int h) {
        this.draw(graphics, x, y, angle, w, h, -1);
    }
    

    void draw$7(dynamic graphics, int x, int y, int angle, int w, int h, int tint) {
        if (w <= 0 || h <= 0) {
            return;
        }
        final int heading = JMath.floorMod(angle, 360);
        if (this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == -1) {
            graphics.drawRGB(this.original, 0, w, x, y, w, h, true);
            return;
        }
        if (!this.suppliedFrame && ((tint == -1 && heading == 0 && w == this.width && h == this.height) || w * h > 1048576)) {
            final int left = JMath.maxInt(x, graphics.getClipX());
            final int top = JMath.maxInt(y, graphics.getClipY());
            final int right = JMath.minInt(jint(x + this.width), jint(graphics.getClipX() + (graphics.getClipWidth() as int)));
            final int bottom = JMath.minInt(jint(y + this.height), jint(graphics.getClipY() + (graphics.getClipHeight() as int)));
            if (left < right && top < bottom) {
                graphics.drawRegion(this.source, jint(left - x), jint(top - y), jint(right - left), jint(bottom - top), 0, left, top, Graphics.LEFT | Graphics.TOP);
            }
            return;
        }
        final int columns = (heading == 0 ? w : JMath.toInt32(JMath.ceil(JMath.hypot((w).toDouble(), (h).toDouble()))));
        final int rows = (heading == 0 ? h : columns);
        final int drawX = jint(x + jint((w - columns)) ~/ 2);
        final int drawY = jint(y + jint((h - rows)) ~/ 2);
        if (jint(drawX + columns) <= graphics.getClipX() || jint(drawY + rows) <= graphics.getClipY() || drawX >= jint(graphics.getClipX() + (graphics.getClipWidth() as int)) || drawY >= jint(graphics.getClipY() + (graphics.getClipHeight() as int))) {
            return;
        }
        if (this.original.length == 0) {
            this.original = jTagJavaArray('INT', List<int>.filled(jint(this.width * this.height), 0));
            this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
        }
        if (this.rotated.length != jint(columns * rows)) {
            this.rotated = jTagJavaArray('INT', List<int>.filled(jint(columns * rows), 0));
        }
        if (this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint) {
            final double cos = JMath.cos(JMath.toRadians((heading).toDouble()));
            final double sin = JMath.sin(JMath.toRadians((heading).toDouble()));
            for (int row = 0; row < rows; row++) {
                final double dy = (row).toDouble() + 0.5 - (rows).toDouble() * 0.5;
                for (int col = 0; col < columns; col++) {
                    final double dx = (col).toDouble() + 0.5 - (columns).toDouble() * 0.5;
                    final int sx = JMath.toInt32(JMath.floor((this.width).toDouble() * 0.5 + (cos * dx + sin * dy) * (this.width).toDouble() / (w).toDouble()));
                    final int sy = JMath.toInt32(JMath.floor((this.height).toDouble() * 0.5 + (-sin * dx + cos * dy) * (this.height).toDouble() / (h).toDouble()));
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

class Source {
        

        Image load(dynamic resource) {
            return Image.createImage("/" + jstr(resource));
        }
}

