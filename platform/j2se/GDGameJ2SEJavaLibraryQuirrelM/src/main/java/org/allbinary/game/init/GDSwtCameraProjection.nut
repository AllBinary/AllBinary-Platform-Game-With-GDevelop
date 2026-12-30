// Generated Code Do Not Modify
// package org.allbinary.game.init

::GDSwtCameraProjection <- class(::GDCameraProjection) {
    static jclassname = "GDSwtCameraProjection";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";

    function initFields_GDSwtCameraProjection() {
    }

    function jinit_GDSwtCameraProjection_0() {
        ::GDCameraProjection.jinit_GDCameraProjection_0.call(this);
        this.initFields_GDSwtCameraProjection();
        return this;
    }
    

    function readFrame_4(graphics, pixels, width, height) {
        if (!(::jinstanceof(graphics, "SwtDisplayGraphics"))) {
            return false;
        }
        local display = graphics;
        if (!(::jinstanceof(display.getImage_0(), "SwtMutableImage"))) {
            return false;
        }
        local image = display.getImage_0();
        if (((image.getWidth_0() < width) || (image.getHeight_0() < height))) {
            return false;
        }
        local data = (image.getImage_0()).getImageData_0();
        if (!data.palette.isDirect) {
            return false;
        }
        for (local y = 0; (y < height); y++) {
            data.getPixels_5(0, y, width, pixels, ::jint(y * width));
        }
        local red = data.palette.redMask;
        local green = data.palette.greenMask;
        local blue = data.palette.blueMask;
        if ((((red != 0xff0000) || (green != 0xff00)) || (blue != 0xff))) {
            local r = ::Integer.numberOfTrailingZeros_1(red);
            local g = ::Integer.numberOfTrailingZeros_1(green);
            local b = ::Integer.numberOfTrailingZeros_1(blue);
            for (local i = 0; (i < ::jint(width * height)); i++) {
                local pixel = pixels[i];
                pixels[i] = (((::jint((::jint((((pixel & red)) & 0xFFFFFFFF) >>> (r & 31))) << (16 & 31))) | (::jint((::jint((((pixel & green)) & 0xFFFFFFFF) >>> (g & 31))) << (8 & 31)))) | (::jint((((pixel & blue)) & 0xFFFFFFFF) >>> (b & 31))));
            }
        }
        return true;
    }
    

    function viewport_5(graphics, x, y, scaleX, scaleY) {
        if (!(::jinstanceof(graphics, "SwtDisplayGraphics"))) {
            return false;
        }
        local transform = ::Transform().jinit_Transform_1(::EclipseDisplay.getDefault_0());
        local jthrown0 = null;
        try {
            try {
            transform.setElements_6(scaleX, 0, 0, scaleY, x, y);
            (graphics).g.setTransform_1(transform);
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            transform.dispose_0();
        if (jthrown0 != null) throw jthrown0;
        return true;
    }
    

    function supportsSliderRotation_0() {
        return true;
    }
    

    function rotateSlider_5(graphics, zoom, angle, centerX, centerY) {
        if (!(::jinstanceof(graphics, "SwtDisplayGraphics"))) {
            return;
        }
        local matrix = ::Transform().jinit_Transform_1(::EclipseDisplay.getDefault_0());
        local jthrown1 = null;
        try {
            try {
            local swt = graphics;
            local util = ::GDUtil.getInstance_0();
            local scale = ::jtofloat(zoom);
            matrix.setElements_6(scale, 0, 0, scale, ::jtofloat((::jtofloat(::jtofloat(util.SceneWindowWidth_0()) * (::jtofloat(1.0 - scale))) / (2.0).tofloat())), ::jtofloat((::jtofloat(::jtofloat(util.SceneWindowHeight_0()) * (::jtofloat(1.0 - scale))) / (2.0).tofloat())));
            matrix.translate_2(centerX, centerY);
            matrix.rotate_1(angle);
            matrix.translate_2(::jint(-centerX), ::jint(-centerY));
            swt.g.setTransform_1(matrix);
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            matrix.dispose_0();
        if (jthrown1 != null) throw jthrown1;
    }
    

    function supportsWidthScale_0() {
        return true;
    }
    

    function scaleWidth_3(graphics, widthScale, originX) {
        if (!(::jinstanceof(graphics, "SwtDisplayGraphics"))) {
            return graphics;
        }
        return ::GDSwtCameraProjection_WidthGraphics().jinit_GDSwtCameraProjection_WidthGraphics_3(graphics, widthScale, originX);
    }
    

    function reflect_4(graphics, zoom, y, height) {
        if (!(::jinstanceof(graphics, "SwtDisplayGraphics"))) {
            return;
        }
        local matrix = ::Transform().jinit_Transform_1(::EclipseDisplay.getDefault_0());
        local jthrown2 = null;
        try {
            try {
            local util = ::GDUtil.getInstance_0();
            local scale = ::jtofloat(zoom);
            matrix.setElements_6(scale, 0, 0, -scale, ::jtofloat((::jtofloat(::jtofloat(util.SceneWindowWidth_0()) * (::jtofloat(1.0 - scale))) / (2.0).tofloat())), ::jtofloat(::jtofloat((::jtofloat(::jtofloat(util.SceneWindowHeight_0()) * (::jtofloat(1.0 - scale))) / (2.0).tofloat())) + ::jtofloat(::jtofloat((::jint(::jint(2 * y) + height))) * scale)));
            (graphics).g.setTransform_1(matrix);
        } catch (jcaught2) {
            throw jcaught2;
        }
        } catch (jfinally2) {
            jthrown2 = jfinally2;
        }
            matrix.dispose_0();
        if (jthrown2 != null) throw jthrown2;
    }
    

    function transform_2(graphics, zoom) {
        if (!(::jinstanceof(graphics, "SwtDisplayGraphics"))) {
            return;
        }
        local matrix = ::Transform().jinit_Transform_1(::EclipseDisplay.getDefault_0());
        local jthrown3 = null;
        try {
            try {
            local util = ::GDUtil.getInstance_0();
            local scale = ::jtofloat(zoom);
            matrix.setElements_6(scale, 0, 0, scale, ::jtofloat((::jtofloat(::jtofloat(util.SceneWindowWidth_0()) * (::jtofloat(1.0 - scale))) / (2.0).tofloat())), ::jtofloat((::jtofloat(::jtofloat(util.SceneWindowHeight_0()) * (::jtofloat(1.0 - scale))) / (2.0).tofloat())));
            (graphics).g.setTransform_1(matrix);
        } catch (jcaught3) {
            throw jcaught3;
        }
        } catch (jfinally3) {
            jthrown3 = jfinally3;
        }
            matrix.dispose_0();
        if (jthrown3 != null) throw jthrown3;
    }
}

::GDSwtCameraProjection_WidthGraphics <- class(::SwtDisplayGraphics) {
    static jclassname = "GDSwtCameraProjection_WidthGraphics";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    scale = 0.0;
    origin = 0;

    function initFields_GDSwtCameraProjection_WidthGraphics() {
            ;
            ;
    }
        

        function jinit_GDSwtCameraProjection_WidthGraphics_3(graphics, scale, origin) {
            ::SwtDisplayGraphics.jinit_SwtDisplayGraphics_2.call(this, graphics.g, graphics.getImage_0());
            this.initFields_GDSwtCameraProjection_WidthGraphics();
            this.scale = scale;
            this.origin = origin;
            return this;
        }
        

        function drawImage_4(image, x, y, anchor) {
            local sourceWidth = image.getWidth_0();
            local height = image.getHeight_0();
            local width = ::Math.round_1(::jtofloat(::jtofloat(sourceWidth) * this.scale));
            if ((width <= 0)) {
                return;
            }
            local left = (this.origin + ::Math.round_1(::jtofloat(::jtofloat((::jint(x - this.origin))) * this.scale)));
            local dx = ((((anchor & ::Graphics.staticGet_RIGHT())) != 0) ? width : ((((anchor & ::Graphics.staticGet_HCENTER())) != 0) ? (width / 2) : 0));
            local dy = ((((anchor & ::Graphics.staticGet_BOTTOM())) != 0) ? height : ((((anchor & ::Graphics.staticGet_VCENTER())) != 0) ? (height / 2) : 0));
            this.g.drawImage_9(image.getImage_0(), 0, 0, sourceWidth, height, ::jint(left - dx), ::jint(y - dy), width, height);
        }
}


