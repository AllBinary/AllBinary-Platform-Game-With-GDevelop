// Generated Code Do Not Modify
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

// Unscaled single-frame scene images, projected around the sprite center. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.layer) class GDWorldImage {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_loader = new GDWorldImage_Source();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    private var source : Image;
    private var width : Int;
    private var height : Int;
    private var original : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var suppliedFrame : Bool = false;
    // synchronized
    public function setFrame(pixels : haxe.ds.Vector<Int>) : Void {
        if (pixels.length != this.width * this.height) {
            throw new IllegalArgumentException("Incorrect frame dimensions");
        }
        if (this.original.length != pixels.length) {
            this.original = haxe.ds.Vector.fromArrayCopy([for (index in 0...pixels.length) 0]);
        }
        haxe.ds.Vector.blit(pixels, 0, this.original, 0, pixels.length);
        this.suppliedFrame = true;
        this.lastAngle = -1;
    }

    private var rotated : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var lastWidth : Int = 0;
    private var lastHeight : Int = 0;
    private var lastAngle : Int = -1;
    #if cpp
    private static var jvalue_loader : GDWorldImage_Source;
    private static function get_loader() : GDWorldImage_Source { ensureJavaStaticFields(); return jvalue_loader; }
    private static function set_loader(v : GDWorldImage_Source) : GDWorldImage_Source { ensureJavaStaticFields(); return jvalue_loader = v; }
    private static var loader(get, set) : GDWorldImage_Source
    #else
    private static var loader : GDWorldImage_Source = new GDWorldImage_Source()
    #end
    ;
    public static function install(loader : GDWorldImage_Source) : Void {
        GDWorldImage.loader = loader;
    }

    // throws Exception
    public static function load(resource : String) : Image {
        return GDWorldImage.loader.load(resource);
    }

    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDWorldImage);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final resource : String = args[0];
            this._newGDWorldImage0(resource);
        }
        else if (args.length == 1) {
            final image : Image = args[0];
            this._newGDWorldImage1(image);
        }
    }

    private function _newGDWorldImage0(resource : String) : Void {
        this.source = GDWorldImage.load(resource);
        this.width = this.source.getWidth();
        this.height = this.source.getHeight();
    }

    public function getSource() : Image {
        return this.source;
    }

    private function _newGDWorldImage1(image : Image) : Void {
        this.source = image;
        this.width = image.getWidth();
        this.height = image.getHeight();
    }

    public function filter(type : String, amount : Int, color : Int) : GDWorldImage {
        final pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.width * this.height) 0]);
        final result : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...pixels.length) 0]);
        this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height);
        final size : Int = jre.lang.JavaMath.max(1, jre.lang.JavaMath.min(amount, jre.lang.JavaMath.imax(this.width, this.height)));
        final pixelate : Bool = (type == "Pixelate");
        for (y in 0...this.height) {
            for (x in 0...this.width) {
                final index : Int = y * this.width + x;
                if (pixelate) {
                    final sx : Int = jre.lang.JavaMath.imin(this.width - 1, jre.lang.JavaMath.idiv(x, size) * size + Std.int(size / 2));
                    final sy : Int = jre.lang.JavaMath.imin(this.height - 1, jre.lang.JavaMath.idiv(y, size) * size + Std.int(size / 2));
                    result[index] = pixels[sy * this.width + sx];
                } else {
                    result[index] = pixels[index];
                    if ((pixels[index] >>> 24) > 0) {
                        continue;
                    }
                    for (row in jre.lang.JavaMath.imax(0, y - size)...jre.lang.JavaMath.imin(this.height - 1, y + size) + 1) {
                        for (col in jre.lang.JavaMath.imax(0, x - size)...jre.lang.JavaMath.imin(this.width - 1, x + size) + 1) {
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

    private static function panelCoordinate(position : Int, span : Int, sourceSpan : Int, start : Int, end : Int, tiled : Bool) : Int {
        final first : Int = jre.lang.JavaMath.max(0, jre.lang.JavaMath.min(start, jre.lang.JavaMath.imin(sourceSpan, span)));
        final last : Int = jre.lang.JavaMath.max(0, jre.lang.JavaMath.min(end, cast (jre.lang.JavaMath.imin(sourceSpan, span) - first)));
        if (position < first) {
            return position;
        }
        if (position >= span - last) {
            return sourceSpan - (span - position);
        }
        final center : Int = sourceSpan - first - last;
        if (center <= 0) {
            return jre.lang.JavaMath.imin(first, sourceSpan - 1);
        }
        return first + ((tiled ? jre.lang.JavaMath.irem((position - first), center) : jre.lang.JavaMath.idiv((position - first) * center, (span - first - last))));
    }

    private var panelPixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var panelWidth : Int = 0;
    private var panelHeight : Int = 0;
    private var panelBorders : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var tiledPanel : Bool = false;
    public function panel(graphics : Graphics, x : Int, y : Int, w : Int, h : Int, borders : haxe.ds.Vector<Int>, tiled : Bool) : Void {
        if (w <= 0 || h <= 0 || haxe.Int64.ofInt(w) * haxe.Int64.ofInt(h) > haxe.Int64.ofInt(4194304)) {
            return;
        }
        if (this.panelWidth != w || this.panelHeight != h || this.panelBorders != borders || this.tiledPanel != tiled) {
            if (this.original.length == 0) {
                this.original = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.width * this.height) 0]);
                this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
            }
            if (this.panelPixels.length != w * h) {
                this.panelPixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...w * h) 0]);
            }
            for (row in 0...h) {
                final sy : Int = GDWorldImage.panelCoordinate(row, h, this.height, borders[1], borders[3], tiled);
                for (col in 0...w) {
                    final sx : Int = GDWorldImage.panelCoordinate(col, w, this.width, borders[0], borders[2], tiled);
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

    private var lastAlpha : Int = 255;
    private var translucent : haxe.ds.Vector<Image> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private function tileImage(opacity : Int) : Image {
        if (opacity >= 255) {
            return this.source;
        }
        if (this.lastAlpha != opacity) {
            final tinted : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.width * this.height) 0]);
            this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height);
            for (i in 0...tinted.length) {
                final alpha : Int = Std.int((tinted[i] >>> 24) * opacity / 255);
                tinted[i] = (tinted[i] & 0xffffff) | (alpha << 24);
            }
            this.translucent = haxe.ds.Vector.fromArrayCopy(([Image.createRGBImage(tinted, this.width, this.height, true)] : Array<Image>));
            this.lastAlpha = opacity;
        }
        return this.translucent[0];
    }

    private var repeated : haxe.ds.Vector<Image> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private function repeatedTile() : Image {
        if (this.repeated.length == 0) {
            final width : Int = jre.lang.JavaMath.idiv(256, this.width) * this.width;
            final height : Int = jre.lang.JavaMath.idiv(256, this.height) * this.height;
            final sourcePixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.width * this.height) 0]);
            this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height);
            final pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
            for (y in 0...height) {
                {
                    var x : Int = 0;
                    while (x < width) {
                    haxe.ds.Vector.blit(sourcePixels, (jre.lang.JavaMath.irem(y, this.height)) * this.width, pixels, y * width + x, this.width);
                        x += this.width;
                    }
                }
            }
            this.repeated = haxe.ds.Vector.fromArrayCopy(([Image.createRGBImage(pixels, width, height, true)] : Array<Image>));
        }
        return this.repeated[0];
    }

    public function tile(graphics : Graphics, x : Int, y : Int, w : Int, h : Int, offsetX : Int, offsetY : Int, opacity : Int) : Void {
        if (opacity <= 0) {
            return;
        }
        final repeat : Bool = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && haxe.Int64.ofInt(w) * haxe.Int64.ofInt(h) > haxe.Int64.ofInt(256) * 256;
        final tile : Image = (this.suppliedFrame ? this.source : (repeat ? this.repeatedTile() : this.tileImage(opacity)));
        final tileWidth : Int = tile.getWidth();
        final tileHeight : Int = tile.getHeight();
        final left : Int = jre.lang.JavaMath.max(x, graphics.getClipX());
        final top : Int = jre.lang.JavaMath.max(y, graphics.getClipY());
        final right : Int = jre.lang.JavaMath.min(x + w, graphics.getClipX() + graphics.getClipWidth());
        final bottom : Int = jre.lang.JavaMath.min(y + h, graphics.getClipY() + graphics.getClipHeight());
        {
            var row : Int = top;
            while (row < bottom) {
            final sy : Int = jre.lang.JavaMath.floorMod(row - y + offsetY, tileHeight)
            ;
            final rows : Int = jre.lang.JavaMath.imin(tileHeight - sy, bottom - row);
            {
                var col : Int = left;
                while (col < right) {
                final sx : Int = jre.lang.JavaMath.floorMod(col - x + offsetX, tileWidth)
            ;
                final columns : Int = jre.lang.JavaMath.imin(tileWidth - sx, right - col);
                if (this.suppliedFrame) {
                    graphics.drawRGB(this.original, sy * tileWidth + sx, tileWidth, col, row, columns, rows, true);
                } else {
                    graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics.LEFT | Graphics.TOP);
                }
                col += columns;
                }
            }
            row += rows;
            }
        }
    }

    public function region(graphics : Graphics, x : Int, y : Int, maskX : Int, maskY : Int, maskWidth : Int, maskHeight : Int) : Void {
        final left : Int = jre.lang.JavaMath.imax(x, maskX);
        final top : Int = jre.lang.JavaMath.imax(y, maskY);
        final right : Int = jre.lang.JavaMath.imin(x + this.width, maskX + maskWidth);
        final bottom : Int = jre.lang.JavaMath.imin(y + this.height, maskY + maskHeight);
        if (left < right && top < bottom) {
            graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP);
        }
    }

    private var lastTint : Int = 0xffffffff;
    private static function tint(pixel : Int, tint : Int) : Int {
        if (tint == 0xffffffff) {
            return pixel;
        }
        final alpha : Int = Std.int((pixel >>> 24) * (tint >>> 24) / 255);
        final red : Int = Std.int((pixel >> 16 & 255) * (tint >> 16 & 255) / 255);
        final green : Int = Std.int((pixel >> 8 & 255) * (tint >> 8 & 255) / 255);
        final blue : Int = Std.int((pixel & 255) * (tint & 255) / 255);
        return alpha << 24 | red << 16 | green << 8 | blue;
    }

    public function draw(...args : Dynamic) : Dynamic {
        if (args.length == 6) {
            this.draw_Graphics_int_int_int_int_int(args[0], args[1], args[2], args[3], args[4], args[5]);
            return null;
        }
        if (args.length == 7) {
            this.draw_Graphics_int_int_int_int_int_int(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: draw");
    }

    public function draw_Graphics_int_int_int_int_int(graphics : Graphics, x : Int, y : Int, angle : Int, w : Int, h : Int) : Void {
        this.draw_Graphics_int_int_int_int_int_int(graphics, x, y, angle, w, h, 0xffffffff);
    }

    // synchronized
    public function draw_Graphics_int_int_int_int_int_int(graphics : Graphics, x : Int, y : Int, angle : Int, w : Int, h : Int, tint : Int) : Void {
        if (w <= 0 || h <= 0) {
            return;
        }
        final heading : Int = jre.lang.JavaMath.floorMod(angle, 360)
            ;
        if (this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == 0xffffffff) {
            graphics.drawRGB(this.original, 0, w, x, y, w, h, true);
            return;
        }
        if (!this.suppliedFrame && ((tint == 0xffffffff && heading == 0 && w == this.width && h == this.height) || haxe.Int64.ofInt(w) * haxe.Int64.ofInt(h) > 1048576)) {
            final left : Int = jre.lang.JavaMath.max(x, graphics.getClipX());
            final top : Int = jre.lang.JavaMath.max(y, graphics.getClipY());
            final right : Int = jre.lang.JavaMath.min(x + this.width, graphics.getClipX() + graphics.getClipWidth());
            final bottom : Int = jre.lang.JavaMath.min(y + this.height, graphics.getClipY() + graphics.getClipHeight());
            if (left < right && top < bottom) {
                graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP);
            }
            return;
        }
        final columns : Int = (heading == 0 ? w : jre.lang.JavaMath.d2i(Math.fceil(jre.lang.JavaMath.hypot(w, h)
            )));
        final rows : Int = (heading == 0 ? h : columns);
        final drawX : Int = x + Std.int((w - columns) / 2);
        final drawY : Int = y + Std.int((h - rows) / 2);
        if (drawX + columns <= graphics.getClipX() || drawY + rows <= graphics.getClipY() || drawX >= graphics.getClipX() + graphics.getClipWidth() || drawY >= graphics.getClipY() + graphics.getClipHeight()) {
            return;
        }
        if (this.original.length == 0) {
            this.original = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.width * this.height) 0]);
            this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
        }
        if (this.rotated.length != columns * rows) {
            this.rotated = haxe.ds.Vector.fromArrayCopy([for (index in 0...columns * rows) 0]);
        }
        if (this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint) {
            final cos : Float = Math.cos(((heading) * Math.PI / 180));
            final sin : Float = Math.sin(((heading) * Math.PI / 180));
            for (row in 0...rows) {
                final dy : Float = row + 0.5 - rows * 0.5;
                for (col in 0...columns) {
                    final dx : Float = col + 0.5 - columns * 0.5;
                    final sx : Int = jre.lang.JavaMath.d2i(Math.ffloor(this.width * 0.5 + (cos * dx + sin * dy) * this.width / w));
                    final sy : Int = jre.lang.JavaMath.d2i(Math.ffloor(this.height * 0.5 + (-sin * dx + cos * dy) * this.height / h));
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

