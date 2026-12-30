// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
::GDStrokeSurface <- class(::JObject) {
    static jclassname = "GDStrokeSurface";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDStrokeSurface"];
    stride = 0;
    rows = 0;
    pixels = null;
    left = 0;
    top = 0;
    right = 0;
    bottom = 0;
    color = 0;

    function initFields_GDStrokeSurface() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.color = ::jint(0xff000000);
    }
    function staticGet_EMPTY() {
        if (::GDStrokeSurface.jclinitstate[0] != 3) {
            ::jclinit(::GDStrokeSurface);
            if (!("GDStrokeSurface.EMPTY" in ::jstatic)) {
                ::jstatic["GDStrokeSurface.EMPTY"] <- null;
                ::jstatic["GDStrokeSurface.EMPTY"] <- ::GDStrokeSurface().jinit_GDStrokeSurface_2(0, 0);
            }
        }
        return ::jstatic["GDStrokeSurface.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDStrokeSurface.jclinitstate[0] != 3) ::jclinit(::GDStrokeSurface);
        ::jstatic["GDStrokeSurface.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDStrokeSurface, ["EMPTY"]);
    }
    

    function jinit_GDStrokeSurface_2(width, height) {
        if (::GDStrokeSurface.jclinitstate[0] != 3) ::jclinit(::GDStrokeSurface);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDStrokeSurface();
        this.stride = width;
        this.rows = height;
        this.pixels = ::jnewarray(::jint(width * height), 0);
        this.left = width;
        this.top = height;
        return this;
    }
    

    function width_0() {
        return ::Math.max_2(0, ::jint(this.right - this.left));
    }
    

    function height_0() {
        return ::Math.max_2(0, ::jint(this.bottom - this.top));
    }
    

    function left_0() {
        return this.left;
    }
    

    function top_0() {
        return this.top;
    }
    

    function setColor_1(rgb) {
        if ((this != ::GDStrokeSurface.staticGet_EMPTY())) {
            this.color = (::jint(0xff000000) | rgb);
        }
    }
    

    function clear_0() {
        if ((this.width_0() == 0)) {
            return;
        }
        for (local y = this.top; (y < this.bottom); y++) {
            ::Arrays.fill_4(this.pixels, ::jint(::jint(y * this.stride) + this.left), ::jint(::jint(y * this.stride) + this.right), 0);
        }
        this.left = this.stride;
        this.right = 0;
        this.top = this.rows;
        this.bottom = 0;
    }
    

    function stroke_5(x1, y1, x2, y2, diameter) {
        if (((diameter <= 0.0) || (this == ::GDStrokeSurface.staticGet_EMPTY()))) {
            return;
        }
        local radius = ::Math.max_2(0.5, (diameter / (2.0).tofloat()));
        local minX = ::Math.max_2(0, ::jd2i(::Math.floor_1((::Math.min_2(x1, x2) - radius))));
        local minY = ::Math.max_2(0, ::jd2i(::Math.floor_1((::Math.min_2(y1, y2) - radius))));
        local maxX = ::Math.min_2(::jint(this.stride - 1), ::jd2i(::Math.ceil_1((::Math.max_2(x1, x2) + radius))));
        local maxY = ::Math.min_2(::jint(this.rows - 1), ::jd2i(::Math.ceil_1((::Math.max_2(y1, y2) + radius))));
        local dx = (x2 - x1);
        local dy = (y2 - y1);
        local squared = ((dx * dx) + (dy * dy));
        for (local y = minY; (y <= maxY); y += (y != 2147483647 ? 1 : -4294967295)) {
            for (local x = minX; (x <= maxX); x += (x != 2147483647 ? 1 : -4294967295)) {
                local t = ((squared == 0.0) ? 0 : ::Math.max_2(0, ::Math.min_2(1, (squared != 0 ? ((((((x).tofloat() - x1)) * dx) + ((((y).tofloat() - y1)) * dy))) / squared : ::jfdiv(((((((x).tofloat() - x1)) * dx) + ((((y).tofloat() - y1)) * dy))), squared)))));
                local rx = (((x).tofloat() - x1) - (t * dx));
                local ry = (((y).tofloat() - y1) - (t * dy));
                if ((((rx * rx) + (ry * ry)) <= (radius * radius))) {
                    this.pixels[::jint(::jint(y * this.stride) + x)] = this.color;
                    this.left = ::Math.min_2(this.left, x);
                    this.top = ::Math.min_2(this.top, y);
                    this.right = ::Math.max_2(this.right, ::jint(x + 1));
                    this.bottom = ::Math.max_2(this.bottom, ::jint(y + 1));
                }
            }
        }
    }
    

    function pixel_2(x, y) {
        if (((((x < this.left) || (x >= this.right)) || (y < this.top)) || (y >= this.bottom))) {
            return 0;
        }
        return this.pixels[::jint(::jint(y * this.stride) + x)];
    }
    

    function snapshot_0() {
        if ((this.width_0() == 0)) {
            return ::GDStrokeSurface.staticGet_EMPTY();
        }
        local image = ::GDStrokeSurface().jinit_GDStrokeSurface_2(this.width_0(), this.height_0());
        image.left = 0;
        image.top = 0;
        image.right = image.stride;
        image.bottom = image.rows;
        for (local row = 0; (row < image.rows); row++) {
            ::System.arraycopy_5(this.pixels, ::jint(::jint((::jint(row + this.top)) * this.stride) + this.left), image.pixels, (row * image.stride), image.stride);
        }
        return image;
    }
    

    function paint_3(graphics, x, y) {
        if (((this.width_0() > 0) && (this.height_0() > 0))) {
            graphics.drawRGB_8(this.pixels, ::jint(::jint(this.top * this.stride) + this.left), this.stride, ::jint(x + this.left), ::jint(y + this.top), this.width_0(), this.height_0(), true);
        }
    }
}


