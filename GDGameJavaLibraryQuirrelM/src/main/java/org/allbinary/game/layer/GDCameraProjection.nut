// Generated Code Do Not Modify
// package org.allbinary.game.layer

::GDCameraProjection <- class(::JObject) {
    static jclassname = "GDCameraProjection";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDCameraProjection"];

    function initFields_GDCameraProjection() {
    }

    function jinit_GDCameraProjection_0() {
        if (::GDCameraProjection.jclinitstate[0] != 3) ::jclinit(::GDCameraProjection);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDCameraProjection();
        return this;
    }
    function staticGet_instance() {
        if (::GDCameraProjection.jclinitstate[0] != 3) {
            ::jclinit(::GDCameraProjection);
            if (!("GDCameraProjection.instance" in ::jstatic)) {
                ::jstatic["GDCameraProjection.instance"] <- null;
                ::jstatic["GDCameraProjection.instance"] <- ::GDCameraProjection().jinit_GDCameraProjection_0();
            }
        }
        return ::jstatic["GDCameraProjection.instance"];
    }
    function staticSet_instance(value) {
        if (::GDCameraProjection.jclinitstate[0] != 3) ::jclinit(::GDCameraProjection);
        ::jstatic["GDCameraProjection.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDCameraProjection, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDCameraProjection.staticGet_instance();
    }
    

    function install_1(projection) {
        if (::GDCameraProjection.jclinitstate[0] != 3) ::jclinit(::GDCameraProjection);
        ::GDCameraProjection.staticSet_instance(projection);
    }
    

    function prepareSprite_1(animation) {
    }
    

    function beginOpacity_2(graphics, fraction) {
        return ::jtofloat(1.0);
    }
    

    function endOpacity_2(graphics, previous) {
    }
    

    function textBackdrop_2(layer, resource) {
    }
    

    function labelButtons_1(buttons) {
    }
    

    function beginLighting_1(graphics) {
        return graphics;
    }
    

    function finishLighting_2(screen, scene) {
    }
    

    function publishFrame_1(scene) {
    }
    

    function readFrame_4(graphics, pixels, width, height) {
        return false;
    }
    

    function clipViewport_5(graphics, x, y, width, height) {
        graphics.clipRect_4(x, y, width, height);
        return 0;
    }
    

    function restoreViewport_6(graphics, saved, x, y, width, height) {
        graphics.setClip_4(x, y, width, height);
    }
    

    function viewport_5(graphics, x, y, scaleX, scaleY) {
        return false;
    }
    

    function supportsSliderRotation_0() {
        return false;
    }
    

    function rotateSlider_5(graphics, zoom, angle, centerX, centerY) {
    }
    

    function supportsWidthScale_0() {
        return false;
    }
    

    function scaleWidth_3(graphics, widthScale, originX) {
        return graphics;
    }
    

    function reflect_4(graphics, zoom, y, height) {
        this.transform_2(graphics, zoom);
    }
    

    function transform_2(graphics, zoom) {
    }
}


