// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Unscaled single-frame scene images, projected around the sprite center. 
::GDWorldImage <- class(::JObject) {
    static jclassname = "GDWorldImage";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDWorldImage"];
    source = null;
    width = 0;
    height = 0;
    original = null;
    suppliedFrame = false;
    rotated = null;
    lastWidth = 0;
    lastHeight = 0;
    lastAngle = 0;
    panelPixels = null;
    panelWidth = 0;
    panelHeight = 0;
    panelBorders = null;
    tiledPanel = false;
    lastAlpha = 0;
    translucent = null;
    repeated = null;
    lastTint = 0;

    function initFields_GDWorldImage() {
        ;
        ;
        ;
        this.original = ::jnewarray(0, 0);
        ;
        this.rotated = ::jnewarray(0, 0);
        ;
        ;
        this.lastAngle = ::jint(-1);
        this.panelPixels = ::jnewarray(0, 0);
        ;
        ;
        this.panelBorders = ::jnewarray(0, 0);
        ;
        this.lastAlpha = 255;
        this.translucent = ::jnewarray(0, null);
        this.repeated = ::jnewarray(0, null);
        this.lastTint = ::jint(0xffffffff);
    }
    function staticGet_loader() {
        if (::GDWorldImage.jclinitstate[0] != 3) {
            ::jclinit(::GDWorldImage);
            if (!("GDWorldImage.loader" in ::jstatic)) {
                ::jstatic["GDWorldImage.loader"] <- null;
                ::jstatic["GDWorldImage.loader"] <- ::GDWorldImage_Source().jinit_GDWorldImage_Source_0();
            }
        }
        return ::jstatic["GDWorldImage.loader"];
    }
    function staticSet_loader(value) {
        if (::GDWorldImage.jclinitstate[0] != 3) ::jclinit(::GDWorldImage);
        ::jstatic["GDWorldImage.loader"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDWorldImage, ["loader"]);
    }
    

    function setFrame_1(pixels) {
        if ((pixels.len() != ::jint(this.width * this.height))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Incorrect frame dimensions");
        }
        if ((this.original.len() != pixels.len())) {
            this.original = ::jnewarray(pixels.len(), 0);
        }
        ::System.arraycopy_5(pixels, 0, this.original, 0, pixels.len());
        this.suppliedFrame = true;
        this.lastAngle = ::jint(-1);
    }
    

    function install_1(loader) {
        if (::GDWorldImage.jclinitstate[0] != 3) ::jclinit(::GDWorldImage);
        ::GDWorldImage.staticSet_loader(loader);
    }
    

    function load_1(resource) {
        if (::GDWorldImage.jclinitstate[0] != 3) ::jclinit(::GDWorldImage);
        return ::GDWorldImage.staticGet_loader().load_1(resource);
    }
    

    // jquirrel overload: String
    function jinit_GDWorldImage_1_jo1(resource) {
        if (::GDWorldImage.jclinitstate[0] != 3) ::jclinit(::GDWorldImage);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDWorldImage();
        this.source = ::GDWorldImage.load_1(resource);
        this.width = this.source.getWidth_0();
        this.height = this.source.getHeight_0();
        return this;
    }
    

    function getSource_0() {
        return this.source;
    }
    

    // jquirrel overload: Image
    function jinit_GDWorldImage_1_jo2(image) {
        if (::GDWorldImage.jclinitstate[0] != 3) ::jclinit(::GDWorldImage);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDWorldImage();
        this.source = image;
        this.width = image.getWidth_0();
        this.height = image.getHeight_0();
        return this;
    }

    // Quirrel: Java overloads of jinit_GDWorldImage_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_GDWorldImage_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_GDWorldImage_1_jo1(jarg0);
        return this.jinit_GDWorldImage_1_jo2(jarg0);
    }
    

    function filter_3(type_, amount, color) {
        local pixels = ::jnewarray(::jint(this.width * this.height), 0);
        local result = ::jnewarray(pixels.len(), 0);
        this.source.getRGB_7(pixels, 0, this.width, 0, 0, this.width, this.height);
        local size = ::Math.max_2(1, ::Math.min_2(amount, ::Math.max_2(this.width, this.height)));
        local pixelate = ::jcall(type_, "equals_1", "Pixelate");
        for (local y = 0; (y < this.height); y++) {
            for (local x = 0; (x < this.width); x++) {
                local index = ::jint(::jint(y * this.width) + x);
                if (pixelate) {
                    local sx = ::Math.min_2(::jint(this.width - 1), ::jint(::jint(::jint(x / size) * size) + (size / 2)));
                    local sy = ::Math.min_2(::jint(this.height - 1), ::jint(::jint(::jint(y / size) * size) + (size / 2)));
                    result[index] = pixels[::jint(::jint(sy * this.width) + sx)];
                } else {
                    result[index] = pixels[index];
                    if (((::jint((pixels[index] & 0xFFFFFFFF) >>> (24 & 31))) > 0)) {
                        continue;
                    }
                    for (local row = ::Math.max_2(0, ::jint(y - size)); (row <= ::Math.min_2(::jint(this.height - 1), ::jint(y + size))); row += (row != 2147483647 ? 1 : -4294967295)) {
                        for (local col = ::Math.max_2(0, ::jint(x - size)); (col <= ::Math.min_2(::jint(this.width - 1), ::jint(x + size))); col += (col != 2147483647 ? 1 : -4294967295)) {
                            if (((::jint(::jint((::jint(col - x)) * (::jint(col - x))) + ::jint((::jint(row - y)) * (::jint(row - y)))) <= ::jint(size * size)) && ((::jint((pixels[::jint(::jint(row * this.width) + col)] & 0xFFFFFFFF) >>> (24 & 31))) > 0))) {
                                result[index] = color;
                                break;
                            }
                        }
                        if ((result[index] == color)) {
                            break;
                        }
                    }
                }
            }
        }
        return ::GDWorldImage().jinit_GDWorldImage_1(::Image.createRGBImage_4(result, this.width, this.height, true));
    }
    

    function panelCoordinate_6(position, span, sourceSpan, start, end, tiled) {
        if (::GDWorldImage.jclinitstate[0] != 3) ::jclinit(::GDWorldImage);
        local first = ::Math.max_2(0, ::Math.min_2(start, ::Math.min_2(sourceSpan, span)));
        local last = ::Math.max_2(0, ::Math.min_2(end, (::Math.min_2(sourceSpan, span) - first)));
        if ((position < first)) {
            return position;
        }
        if ((position >= ::jint(span - last))) {
            return ::jint(sourceSpan - (::jint(span - position)));
        }
        local center = ::jint(::jint(sourceSpan - first) - last);
        if ((center <= 0)) {
            return ::Math.min_2(first, ::jint(sourceSpan - 1));
        }
        return ::jint(first + ((tiled ? ((::jint(position - first)) % center) : ::jint(::jint((::jint(position - first)) * center) / (::jint(::jint(span - first) - last))))));
    }
    

    function panel_7(graphics, x, y, w, h, borders, tiled) {
        if ((((w <= 0) || (h <= 0)) || ((w * h) > 4194304))) {
            return;
        }
        if (((((this.panelWidth != w) || (this.panelHeight != h)) || (this.panelBorders != borders)) || (this.tiledPanel != tiled))) {
            if ((this.original.len() == 0)) {
                this.original = ::jnewarray(::jint(this.width * this.height), 0);
                this.source.getRGB_7(this.original, 0, this.width, 0, 0, this.width, this.height);
            }
            if ((this.panelPixels.len() != ::jint(w * h))) {
                this.panelPixels = ::jnewarray(::jint(w * h), 0);
            }
            for (local row = 0; (row < h); row++) {
                local sy = ::GDWorldImage.panelCoordinate_6(row, h, this.height, borders[1], borders[3], tiled);
                for (local col = 0; (col < w); col++) {
                    local sx = ::GDWorldImage.panelCoordinate_6(col, w, this.width, borders[0], borders[2], tiled);
                    this.panelPixels[::jint(::jint(row * w) + col)] = this.original[::jint(::jint(sy * this.width) + sx)];
                }
            }
            this.panelWidth = w;
            this.panelHeight = h;
            this.panelBorders = borders;
            this.tiledPanel = tiled;
        }
        graphics.drawRGB_8(this.panelPixels, 0, w, x, y, w, h, true);
    }
    

    function tileImage_1(opacity) {
        if ((opacity >= 255)) {
            return this.source;
        }
        if ((this.lastAlpha != opacity)) {
            local tinted = ::jnewarray(::jint(this.width * this.height), 0);
            this.source.getRGB_7(tinted, 0, this.width, 0, 0, this.width, this.height);
            for (local i = 0; (i < tinted.len()); i++) {
                local alpha = (::jint((::jint((tinted[i] & 0xFFFFFFFF) >>> (24 & 31))) * opacity) / 255);
                tinted[i] = (((tinted[i] & 0xffffff)) | (::jint(alpha << (24 & 31))));
            }
            this.translucent = [::Image.createRGBImage_4(tinted, this.width, this.height, true)];
            this.lastAlpha = opacity;
        }
        return this.translucent[0];
    }
    

    function repeatedTile_0() {
        if ((this.repeated.len() == 0)) {
            local width = ::jint(::jint(256 / this.width) * this.width);
            local height = ::jint(::jint(256 / this.height) * this.height);
            local sourcePixels = ::jnewarray(::jint(this.width * this.height), 0);
            this.source.getRGB_7(sourcePixels, 0, this.width, 0, 0, this.width, this.height);
            local pixels = ::jnewarray(::jint(width * height), 0);
            for (local y = 0; (y < height); y++) {
                for (local x = 0; (x < width); x = ::jint(x + this.width)) {
                    ::System.arraycopy_5(sourcePixels, ::jint(((y % this.height)) * this.width), pixels, ::jint(::jint(y * width) + x), this.width);
                }
            }
            this.repeated = [::Image.createRGBImage_4(pixels, width, height, true)];
        }
        return this.repeated[0];
    }
    

    function tile_8(graphics, x, y, w, h, offsetX, offsetY, opacity) {
        if ((opacity <= 0)) {
            return;
        }
        local repeat = ((((((!this.suppliedFrame && (opacity >= 255)) && (this.width > 0)) && (this.height > 0)) && (this.width <= 128)) && (this.height <= 128)) && ((w * h) > (256 * 256)));
        local tile = (this.suppliedFrame ? this.source : (repeat ? this.repeatedTile_0() : this.tileImage_1(opacity)));
        local tileWidth = tile.getWidth_0();
        local tileHeight = tile.getHeight_0();
        local left = ::Math.max_2(x, graphics.getClipX_0());
        local top = ::Math.max_2(y, graphics.getClipY_0());
        local right = ::Math.min_2(::jint(x + w), (graphics.getClipX_0() + graphics.getClipWidth_0()));
        local bottom = ::Math.min_2(::jint(y + h), (graphics.getClipY_0() + graphics.getClipHeight_0()));
        for (local row = top; (row < bottom); ) {
            local sy = ::Math.floorMod_2(::jint(::jint(row - y) + offsetY), tileHeight);
            local rows = ::Math.min_2(::jint(tileHeight - sy), ::jint(bottom - row));
            for (local col = left; (col < right); ) {
                local sx = ::Math.floorMod_2(::jint(::jint(col - x) + offsetX), tileWidth);
                local columns = ::Math.min_2(::jint(tileWidth - sx), ::jint(right - col));
                if (this.suppliedFrame) {
                    graphics.drawRGB_8(this.original, ::jint(::jint(sy * tileWidth) + sx), tileWidth, col, row, columns, rows, true);
                } else {
                    graphics.drawRegion_9(tile, sx, sy, columns, rows, 0, col, row, (::Graphics.staticGet_LEFT() | ::Graphics.staticGet_TOP()));
                }
                col = ::jint(col + columns);
            }
            row = ::jint(row + rows);
        }
    }
    

    function region_7(graphics, x, y, maskX, maskY, maskWidth, maskHeight) {
        local left = ::Math.max_2(x, maskX);
        local top = ::Math.max_2(y, maskY);
        local right = ::Math.min_2(::jint(x + this.width), ::jint(maskX + maskWidth));
        local bottom = ::Math.min_2(::jint(y + this.height), ::jint(maskY + maskHeight));
        if (((left < right) && (top < bottom))) {
            graphics.drawRegion_9(this.source, ::jint(left - x), ::jint(top - y), ::jint(right - left), ::jint(bottom - top), 0, left, top, (::Graphics.staticGet_LEFT() | ::Graphics.staticGet_TOP()));
        }
    }
    

    function tint_2(pixel, tint) {
        if (::GDWorldImage.jclinitstate[0] != 3) ::jclinit(::GDWorldImage);
        if ((tint == ::jint(0xffffffff))) {
            return pixel;
        }
        local alpha = (::jint((::jint((pixel & 0xFFFFFFFF) >>> (24 & 31))) * (::jint((tint & 0xFFFFFFFF) >>> (24 & 31)))) / 255);
        local red = (::jint((((pixel >> (16 & 31)) & 255)) * (((tint >> (16 & 31)) & 255))) / 255);
        local green = (::jint((((pixel >> (8 & 31)) & 255)) * (((tint >> (8 & 31)) & 255))) / 255);
        local blue = (::jint(((pixel & 255)) * ((tint & 255))) / 255);
        return (((::jint(alpha << (24 & 31)) | ::jint(red << (16 & 31))) | ::jint(green << (8 & 31))) | blue);
    }
    

    function draw_6(graphics, x, y, angle, w, h) {
        this.draw_7(graphics, x, y, angle, w, h, ::jint(0xffffffff));
    }
    

    function draw_7(graphics, x, y, angle, w, h, tint) {
        if (((w <= 0) || (h <= 0))) {
            return;
        }
        local heading = ::Math.floorMod_2(angle, 360);
        if (((((this.suppliedFrame && (heading == 0)) && (w == this.width)) && (h == this.height)) && (tint == ::jint(0xffffffff)))) {
            graphics.drawRGB_8(this.original, 0, w, x, y, w, h, true);
            return;
        }
        if ((!this.suppliedFrame && (((((((tint == ::jint(0xffffffff)) && (heading == 0)) && (w == this.width)) && (h == this.height))) || ((w * h) > 1048576))))) {
            local left = ::Math.max_2(x, graphics.getClipX_0());
            local top = ::Math.max_2(y, graphics.getClipY_0());
            local right = ::Math.min_2(::jint(x + this.width), (graphics.getClipX_0() + graphics.getClipWidth_0()));
            local bottom = ::Math.min_2(::jint(y + this.height), (graphics.getClipY_0() + graphics.getClipHeight_0()));
            if (((left < right) && (top < bottom))) {
                graphics.drawRegion_9(this.source, ::jint(left - x), ::jint(top - y), ::jint(right - left), ::jint(bottom - top), 0, left, top, (::Graphics.staticGet_LEFT() | ::Graphics.staticGet_TOP()));
            }
            return;
        }
        local columns = ((heading == 0) ? w : ::jd2i(::Math.ceil_1(::Math.hypot_2(w, h))));
        local rows = ((heading == 0) ? h : columns);
        local drawX = ::jint(x + ((::jint(w - columns)) / 2));
        local drawY = ::jint(y + ((::jint(h - rows)) / 2));
        if (((((::jint(drawX + columns) <= graphics.getClipX_0()) || (::jint(drawY + rows) <= graphics.getClipY_0())) || (drawX >= (graphics.getClipX_0() + graphics.getClipWidth_0()))) || (drawY >= (graphics.getClipY_0() + graphics.getClipHeight_0())))) {
            return;
        }
        if ((this.original.len() == 0)) {
            this.original = ::jnewarray(::jint(this.width * this.height), 0);
            this.source.getRGB_7(this.original, 0, this.width, 0, 0, this.width, this.height);
        }
        if ((this.rotated.len() != ::jint(columns * rows))) {
            this.rotated = ::jnewarray(::jint(columns * rows), 0);
        }
        if (((((this.lastAngle != heading) || (this.lastWidth != w)) || (this.lastHeight != h)) || (this.lastTint != tint))) {
            local cos = ::Math.cos_1(::Math.toRadians_1(heading));
            local sin = ::Math.sin_1(::Math.toRadians_1(heading));
            for (local row = 0; (row < rows); row++) {
                local dy = (((row).tofloat() + 0.5) - ((rows).tofloat() * 0.5));
                for (local col = 0; (col < columns); col++) {
                    local dx = (((col).tofloat() + 0.5) - ((columns).tofloat() * 0.5));
                    local sx = ::jd2i(::Math.floor_1((((this.width).tofloat() * 0.5) + ::jfdiv(((((cos * dx) + (sin * dy))) * (this.width).tofloat()), ((w).tofloat()).tofloat()))));
                    local sy = ::jd2i(::Math.floor_1((((this.height).tofloat() * 0.5) + ::jfdiv(((((-sin * dx) + (cos * dy))) * (this.height).tofloat()), ((h).tofloat()).tofloat()))));
                    this.rotated[::jint(::jint(row * columns) + col)] = (((((sx < 0) || (sy < 0)) || (sx >= this.width)) || (sy >= this.height)) ? 0 : ::GDWorldImage.tint_2(this.original[::jint(::jint(sy * this.width) + sx)], tint));
                }
            }
            this.lastWidth = w;
            this.lastHeight = h;
            this.lastAngle = heading;
            this.lastTint = tint;
        }
        graphics.drawRGB_8(this.rotated, 0, columns, drawX, drawY, columns, rows, true);
    }
}

::GDWorldImage_Source <- class(::JObject) {
    static jclassname = "GDWorldImage_Source";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_GDWorldImage_Source() {
    }

    function jinit_GDWorldImage_Source_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDWorldImage_Source();
        return this;
    }
        

        function load_1(resource) {
            return ::Image.createImage_1(("/" + resource));
        }
}


