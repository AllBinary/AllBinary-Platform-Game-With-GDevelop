// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.util.BasicArrayList

// jclass GDCameraProjection extends Object
GDCameraProjection__sinit: i64 = 0;
GDCameraProjection__sv_instance: i64 = 0;
GDCameraProjection__sget_instance :: proc() -> i64 { if GDCameraProjection__sinit != 1 { GDCameraProjection__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDCameraProjection__sv_instance); }
GDCameraProjection__sset_instance :: proc(v: i64) -> i64 { if GDCameraProjection__sinit != 1 { GDCameraProjection__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDCameraProjection__sv_instance, v); return v; }
GDCameraProjection__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDCameraProjection__sv_instance, GDCameraProjection__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDCameraProjection__clinit :: proc() -> i64 {
    if GDCameraProjection__sinit != 0 { return jr_classInitAgain(GDCameraProjection__sinit, "org.allbinary.game.layer.GDCameraProjection"); }
    GDCameraProjection__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDCameraProjection__sinit = 2; return 0; }
    GDCameraProjection__sbody();
    if jexc != 0 { GDCameraProjection__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDCameraProjection__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDCameraProjection__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDCameraProjection__initFields(this);
}
GDCameraProjection__new_0 :: proc() -> i64 {
    if GDCameraProjection__sinit != 1 { GDCameraProjection__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDCameraProjection, jsize_GDCameraProjection);
    GDCameraProjection__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDCameraProjection__s_getInstance_0 :: proc() -> i64 {
    if GDCameraProjection__sinit != 1 { GDCameraProjection__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDCameraProjection__sget_instance(), jfm); }
    return 0;
}
GDCameraProjection__s_install_1 :: proc(p_projection: i64) -> i64 {
    if GDCameraProjection__sinit != 1 { GDCameraProjection__clinit(); if jexc != 0 { return 0; } }
    l_projection: i64 = p_projection;
    jfm := jr_enter();
        GDCameraProjection__sset_instance(l_projection);
        jr_tpop(jfm);
    return 0;
}
GDCameraProjection__m_prepareSprite_1 :: proc(this: i64, p_animation: i64) -> i64 {
    l_animation: i64 = p_animation;
    return 0;
}
GDCameraProjection__m_beginOpacity_2 :: proc(this: i64, p_graphics: i64, p_fraction: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_fraction: i64 = p_fraction;
        { return jd(1.0); }
    return 0;
}
GDCameraProjection__m_endOpacity_2 :: proc(this: i64, p_graphics: i64, p_previous: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_previous: i64 = p_previous;
    return 0;
}
GDCameraProjection__m_textBackdrop_2 :: proc(this: i64, p_layer: i64, p_resource: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_resource: i64 = p_resource;
    return 0;
}
GDCameraProjection__m_labelButtons_1 :: proc(this: i64, p_buttons: i64) -> i64 {
    l_buttons: i64 = p_buttons;
    return 0;
}
GDCameraProjection__m_beginLighting_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
        { return jr_ret(l_graphics, jfm); }
    return 0;
}
GDCameraProjection__m_finishLighting_2 :: proc(this: i64, p_screen: i64, p_scene: i64) -> i64 {
    l_screen: i64 = p_screen;
    l_scene: i64 = p_scene;
    return 0;
}
GDCameraProjection__m_publishFrame_1 :: proc(this: i64, p_scene: i64) -> i64 {
    l_scene: i64 = p_scene;
    return 0;
}
GDCameraProjection__m_readFrame_4 :: proc(this: i64, p_graphics: i64, p_pixels: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_pixels: i64 = p_pixels;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
        { return 0; }
    return 0;
}
GDCameraProjection__m_clipViewport_5 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        jm_clipRect_4(l_graphics, l_x, l_y, l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GDCameraProjection__m_restoreViewport_6 :: proc(this: i64, p_graphics: i64, p_saved: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_saved: i64 = p_saved;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        jm_setClip_4(l_graphics, l_x, l_y, l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDCameraProjection__m_viewport_5 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_scaleX: i64, p_scaleY: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
        { return 0; }
    return 0;
}
GDCameraProjection__m_supportsSliderRotation_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDCameraProjection__m_rotateSlider_5 :: proc(this: i64, p_graphics: i64, p_zoom: i64, p_angle: i64, p_centerX: i64, p_centerY: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_zoom: i64 = p_zoom;
    l_angle: i64 = p_angle;
    l_centerX: i64 = p_centerX;
    l_centerY: i64 = p_centerY;
    return 0;
}
GDCameraProjection__m_supportsWidthScale_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDCameraProjection__m_scaleWidth_3 :: proc(this: i64, p_graphics: i64, p_widthScale: i64, p_originX: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_widthScale: i64 = p_widthScale;
    l_originX: i64 = p_originX;
    jfm := jr_enter();
        { return jr_ret(l_graphics, jfm); }
    return 0;
}
GDCameraProjection__m_reflect_4 :: proc(this: i64, p_graphics: i64, p_zoom: i64, p_y: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_zoom: i64 = p_zoom;
    l_y: i64 = p_y;
    l_height: i64 = p_height;
    jfm := jr_enter();
        jm_transform_2(this, l_graphics, l_zoom);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDCameraProjection__m_transform_2 :: proc(this: i64, p_graphics: i64, p_zoom: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_zoom: i64 = p_zoom;
    return 0;
}

