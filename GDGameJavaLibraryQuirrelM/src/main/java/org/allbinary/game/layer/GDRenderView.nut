// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
::GDRenderView <- class(::JObject) {
    static jclassname = "GDRenderView";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDRenderView"];
    layers = null;
    left = 0;
    top = 0;
    width = 0;
    height = 0;
    excluded = null;
    projectPart = null;

    function initFields_GDRenderView() {
        this.layers = ::AllBinaryGameLayerManager.getNullInstance_0();
        ;
        ;
        ;
        ;
        this.excluded = "";
        this.projectPart = "";
    }

    function jinit_GDRenderView_0() {
        if (::GDRenderView.jclinitstate[0] != 3) ::jclinit(::GDRenderView);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRenderView();
        return this;
    }
    function staticGet_EMPTY() {
        if (::GDRenderView.jclinitstate[0] != 3) {
            ::jclinit(::GDRenderView);
            if (!("GDRenderView.EMPTY" in ::jstatic)) {
                ::jstatic["GDRenderView.EMPTY"] <- null;
                ::jstatic["GDRenderView.EMPTY"] <- ::GDRenderView().jinit_GDRenderView_0();
            }
        }
        return ::jstatic["GDRenderView.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDRenderView.jclinitstate[0] != 3) ::jclinit(::GDRenderView);
        ::jstatic["GDRenderView.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDRenderView, ["EMPTY"]);
    }
    

    function showProject_3(part, width, height) {
        this.width = width;
        this.height = height;
        this.projectPart = part;
    }
    

    function capture_6(layers, left, top, width, height, excluded) {
        this.layers = layers;
        this.left = left;
        this.top = top;
        this.width = width;
        this.height = height;
        this.excluded = excluded;
    }
    

    function paint_5(graphics, x, y, width, height) {
        if ((::jcall(this.projectPart, "length_0") > 0)) {
            local color = graphics.getColor_0();
            ::GDProjectEditor.getInstance_0().paintPart_6(graphics, this.projectPart, x, y, this.width, this.height);
            graphics.setColor_1(color);
            return true;
        }
        if (((((this.width <= 0) || (this.height <= 0)) || (width <= 0)) || (height <= 0))) {
            return false;
        }
        local clipX = graphics.getClipX_0();
        local clipY = graphics.getClipY_0();
        local clipW = graphics.getClipWidth_0();
        local clipH = graphics.getClipHeight_0();
        if (((((x >= ::jint(clipX + clipW)) || (y >= ::jint(clipY + clipH))) || (::jint(x + width) <= clipX)) || (::jint(y + height) <= clipY))) {
            return true;
        }
        local projection = ::GDCameraProjection.getInstance_0();
        local saved = projection.clipViewport_5(graphics, x, y, width, height);
        local mapped = false;
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            mapped = projection.viewport_5(graphics, x, y, ::jtofloat(::jfdiv(::jtofloat(width), (::jtofloat(this.width)).tofloat())), ::jtofloat(::jfdiv(::jtofloat(height), (::jtofloat(this.height)).tofloat())));
            if (!mapped) {
                { jret0 = false; jfin0 = "r:"; throw ::jfinallyjump; }
            }
            for (local i = ::jint(this.layers.getSize_0() - 1); (i >= 0); i--) {
                if (!(::jinstanceof(this.layers.getLayerAt_1(i), "GDGameLayer"))) {
                    continue;
                }
                local item = this.layers.getLayerAt_1(i);
                if ((((!item.isVisible_0() || item.isDestroyed_0()) || (item.renderView != ::GDRenderView.staticGet_EMPTY())) || ::jcall(this.excluded, "equals_1", item.gdObject.name))) {
                    continue;
                }
                item.paintView_4(graphics, this.left, this.top, true);
            }
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
            if (mapped) {
                projection.transform_2(graphics, 1.0);
            }
            projection.restoreViewport_6(graphics, saved, clipX, clipY, clipW, clipH);
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
        return true;
    }
}


