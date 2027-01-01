// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.init
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.game.layer.GDCameraProjection
// jimport org.allbinary.game.layout.GDUtil
// jimport org.eclipse.swt.graphics.Transform
// jimport org.eclipse.swt.graphics.ImageData
// jimport org.microemu.device.swt.SwtMutableImage
// jimport org.eclipse.swt.widgets.Display
// jimport org.microemu.device.swt.SwtDisplayGraphics

// jclass GDSwtCameraProjection extends GDCameraProjection
GDSwtCameraProjection__sinit: i64 = 0;
GDSwtCameraProjection__clinit :: proc() -> i64 {
    if GDSwtCameraProjection__sinit != 0 { return jr_classInitAgain(GDSwtCameraProjection__sinit, "org.allbinary.game.init.GDSwtCameraProjection"); }
    GDSwtCameraProjection__sinit = 1;
    GDCameraProjection__clinit();
    if jexc != 0 { GDSwtCameraProjection__sinit = 2; }
    return 0;
}
GDSwtCameraProjection__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtCameraProjection__init_0 :: proc(this: i64) -> i64 {
    GDCameraProjection__init_0(this);
    if jexc != 0 { return 0; }
    return GDSwtCameraProjection__initFields(this);
}
GDSwtCameraProjection__new_0 :: proc() -> i64 {
    if GDSwtCameraProjection__sinit != 1 { GDSwtCameraProjection__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSwtCameraProjection, jsize_GDSwtCameraProjection);
    GDSwtCameraProjection__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtCameraProjection__m_readFrame_4 :: proc(this: i64, p_graphics: i64, p_pixels: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_pixels: i64 = jr_own(p_pixels); defer jr_ldrop(&l_pixels);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jb(jisa(jclass(l_graphics), jcid_SwtDisplayGraphics))))), jfm) {
            { return 0; }
        }
        l_display: i64 = jr_own(l_graphics); defer jr_ldrop(&l_display);
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jb(jisa(jclass((jx(jm_getImage_0(l_display)) or_break jbody)), jcid_SwtMutableImage))))), jfm) {
            { return 0; }
        }
        l_image: i64 = jr_own(jm_getImage_0(l_display)); defer jr_ldrop(&l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb((jx(jm_getWidth_0(l_image)) or_break jbody) < l_width)) || jt(jb((jx(jm_getHeight_0(l_image)) or_break jbody) < l_height)))), jfm) {
            { return 0; }
        }
        l_data: i64 = jr_own(jm_getImageData_0(((jx(jm_getImage_0(l_image)) or_break jbody)))); defer jr_ldrop(&l_data);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jgetf_isDirect(jgetf_palette(l_data))) or_break jbody))), jfm) {
            { return 0; }
        }
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_y < l_height)), jfm) { break; }
            jm_getPixels_b_5(l_data, 0, l_y, l_width, l_pixels, ji(l_y * l_width));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_red: i64 = jgetf_redMask(jgetf_palette(l_data));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_green: i64 = jgetf_greenMask(jgetf_palette(l_data));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_blue: i64 = jgetf_blueMask(jgetf_palette(l_data));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_red != 0xff0000)) || jt(jb(l_green != 0xff00)))) || jt(jb(l_blue != 0xff)))), jfm) {
            l_r: i64 = Integer__s_numberOfTrailingZeros_1(l_red);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_g: i64 = Integer__s_numberOfTrailingZeros_1(l_green);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_b: i64 = Integer__s_numberOfTrailingZeros_1(l_blue);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_i < ji(l_width * l_height))), jfm) { break; }
                l_pixel: i64 = jr_aget(l_pixels, l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(l_pixels, l_i, (((jishl((jiushr(((l_pixel & l_red)), l_r)), 16)) | (jishl((jiushr(((l_pixel & l_green)), l_g)), 8))) | (jiushr(((l_pixel & l_blue)), l_b))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        { return 1; }
    }
    return 0;
}
GDSwtCameraProjection__m_viewport_5 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_scaleX: i64, p_scaleY: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jb(jisa(jclass(l_graphics), jcid_SwtDisplayGraphics))))), jfm) {
            { return 0; }
        }
        l_transform: i64 = jr_own(Transform__new_1((jx(Display__s_getDefault_0()) or_break jbody))); defer jr_ldrop(&l_transform);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_3: {
        jtry_3: {
            jm_setElements_6(l_transform, l_scaleX, jd(0.0), jd(0.0), l_scaleY, jd2f(jl2d(l_x)), jd2f(jl2d(l_y)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
            jm_setTransform_1((jx(jgetf_g((l_graphics))) or_break jtry_3), l_transform);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
        }
        }
        if true {
            jsave_3 := jr_excTake(); defer jr_ldrop(&jsave_3); jr_tpop(jfm);
            jm_dispose_0(l_transform);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_3; jsave_3 = 0; }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDSwtCameraProjection__m_supportsSliderRotation_0 :: proc(this: i64) -> i64 {
        { return 1; }
    return 0;
}
GDSwtCameraProjection__m_rotateSlider_5 :: proc(this: i64, p_graphics: i64, p_zoom: i64, p_angle: i64, p_centerX: i64, p_centerY: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_zoom: i64 = p_zoom;
    l_angle: i64 = p_angle;
    l_centerX: i64 = p_centerX;
    l_centerY: i64 = p_centerY;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jb(jisa(jclass(l_graphics), jcid_SwtDisplayGraphics))))), jfm) {
            { return 0; }
        }
        l_matrix: i64 = jr_own(Transform__new_1((jx(Display__s_getDefault_0()) or_break jbody))); defer jr_ldrop(&l_matrix);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_5: {
        jtry_5: {
            l_swt: i64 = jr_own(l_graphics); defer jr_ldrop(&l_swt);
            jr_tpop(jfm);
            l_util: i64 = jr_own(GDUtil__s_getInstance_0()); defer jr_ldrop(&l_util);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            l_scale: i64 = jd2f(l_zoom);
            jm_setElements_6(l_matrix, l_scale, jd(0.0), jd(0.0), l_scale, jd2f(jd(jf(jd2f(jd(jf((jx(jd2f(jl2d(jm_SceneWindowWidth_0(l_util)))) or_break jtry_5)) * jf((jd2f(jd(jf(jd(1.0)) - jf(l_scale)))))))) / jf(jd(2.0)))), jd2f(jd(jf(jd2f(jd(jf((jx(jd2f(jl2d(jm_SceneWindowHeight_0(l_util)))) or_break jtry_5)) * jf((jd2f(jd(jf(jd(1.0)) - jf(l_scale)))))))) / jf(jd(2.0)))));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            jm_translate_2(l_matrix, jd2f(jl2d(l_centerX)), jd2f(jl2d(l_centerY)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            jm_rotate_1(l_matrix, jd2f(jl2d(l_angle)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            jm_translate_2(l_matrix, jd2f(jl2d(ji(0 - l_centerX))), jd2f(jl2d(ji(0 - l_centerY))));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            jm_setTransform_1((jx(jgetf_g(l_swt)) or_break jtry_5), l_matrix);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
        }
        }
        if true {
            jsave_5 := jr_excTake(); defer jr_ldrop(&jsave_5); jr_tpop(jfm);
            jm_dispose_0(l_matrix);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_5; jsave_5 = 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtCameraProjection__m_supportsWidthScale_0 :: proc(this: i64) -> i64 {
        { return 1; }
    return 0;
}
GDSwtCameraProjection__m_scaleWidth_3 :: proc(this: i64, p_graphics: i64, p_widthScale: i64, p_originX: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_widthScale: i64 = p_widthScale;
    l_originX: i64 = p_originX;
    jfm := jr_enter();
        if jr_tv(jt(jnot((jb(jisa(jclass(l_graphics), jcid_SwtDisplayGraphics))))), jfm) {
            { return jr_ret(l_graphics, jfm); }
        }
        { return jr_ret(WidthGraphics__new_3(l_graphics, l_widthScale, l_originX), jfm); }
    return 0;
}
GDSwtCameraProjection__m_reflect_4 :: proc(this: i64, p_graphics: i64, p_zoom: i64, p_y: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_zoom: i64 = p_zoom;
    l_y: i64 = p_y;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jb(jisa(jclass(l_graphics), jcid_SwtDisplayGraphics))))), jfm) {
            { return 0; }
        }
        l_matrix: i64 = jr_own(Transform__new_1((jx(Display__s_getDefault_0()) or_break jbody))); defer jr_ldrop(&l_matrix);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_7: {
        jtry_7: {
            l_util: i64 = jr_own(GDUtil__s_getInstance_0()); defer jr_ldrop(&l_util);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            l_scale: i64 = jd2f(l_zoom);
            jm_setElements_6(l_matrix, l_scale, jd(0.0), jd(0.0), jd(-jf(l_scale)), jd2f(jd(jf(jd2f(jd(jf((jx(jd2f(jl2d(jm_SceneWindowWidth_0(l_util)))) or_break jtry_7)) * jf((jd2f(jd(jf(jd(1.0)) - jf(l_scale)))))))) / jf(jd(2.0)))), jd2f(jd(jf(jd2f(jd(jf(jd2f(jd(jf((jx(jd2f(jl2d(jm_SceneWindowHeight_0(l_util)))) or_break jtry_7)) * jf((jd2f(jd(jf(jd(1.0)) - jf(l_scale)))))))) / jf(jd(2.0))))) + jf(jd2f(jd(jf(jd2f(jl2d((ji(ji(2 * l_y) + l_height))))) * jf(l_scale)))))));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            jm_setTransform_1((jx(jgetf_g((l_graphics))) or_break jtry_7), l_matrix);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
        }
        }
        if true {
            jsave_7 := jr_excTake(); defer jr_ldrop(&jsave_7); jr_tpop(jfm);
            jm_dispose_0(l_matrix);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_7; jsave_7 = 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtCameraProjection__m_transform_2 :: proc(this: i64, p_graphics: i64, p_zoom: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_zoom: i64 = p_zoom;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jb(jisa(jclass(l_graphics), jcid_SwtDisplayGraphics))))), jfm) {
            { return 0; }
        }
        l_matrix: i64 = jr_own(Transform__new_1((jx(Display__s_getDefault_0()) or_break jbody))); defer jr_ldrop(&l_matrix);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_9: {
        jtry_9: {
            l_util: i64 = jr_own(GDUtil__s_getInstance_0()); defer jr_ldrop(&l_util);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_9; }
            l_scale: i64 = jd2f(l_zoom);
            jm_setElements_6(l_matrix, l_scale, jd(0.0), jd(0.0), l_scale, jd2f(jd(jf(jd2f(jd(jf((jx(jd2f(jl2d(jm_SceneWindowWidth_0(l_util)))) or_break jtry_9)) * jf((jd2f(jd(jf(jd(1.0)) - jf(l_scale)))))))) / jf(jd(2.0)))), jd2f(jd(jf(jd2f(jd(jf((jx(jd2f(jl2d(jm_SceneWindowHeight_0(l_util)))) or_break jtry_9)) * jf((jd2f(jd(jf(jd(1.0)) - jf(l_scale)))))))) / jf(jd(2.0)))));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_9; }
            jm_setTransform_1((jx(jgetf_g((l_graphics))) or_break jtry_9), l_matrix);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_9; }
        }
        }
        if true {
            jsave_9 := jr_excTake(); defer jr_ldrop(&jsave_9); jr_tpop(jfm);
            jm_dispose_0(l_matrix);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_9; jsave_9 = 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass WidthGraphics extends SwtDisplayGraphics
// jfield WidthGraphics scale origin
// jouter WidthGraphics GDSwtCameraProjection
WidthGraphics__sinit: i64 = 0;
WidthGraphics__clinit :: proc() -> i64 {
    if WidthGraphics__sinit != 0 { return jr_classInitAgain(WidthGraphics__sinit, "org.allbinary.game.init.GDSwtCameraProjection$WidthGraphics"); }
    WidthGraphics__sinit = 1;
    SwtDisplayGraphics__clinit();
    if jexc != 0 { WidthGraphics__sinit = 2; }
    return 0;
}
WidthGraphics__initFields :: proc(this: i64) -> i64 {
    return 0;
}
WidthGraphics__init_3 :: proc(this: i64, p_graphics: i64, p_scale: i64, p_origin: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_scale: i64 = p_scale;
    l_origin: i64 = p_origin;
    jfm := jr_enter();
    jbody: {
            SwtDisplayGraphics__init_2(this, (jx(jgetf_g(l_graphics)) or_break jbody), (jx(jm_getImage_0(l_graphics)) or_break jbody));
            if jexc != 0 { return 0; }
            WidthGraphics__initFields(this);
            jr_tpop(jfm);
            WidthGraphics__uset_scale(this, l_scale);
            jr_tpop(jfm);
            WidthGraphics__uset_origin(this, l_origin);
            jr_tpop(jfm);
    }
    return 0;
}
WidthGraphics__new_3 :: proc(p_graphics: i64, p_scale: i64, p_origin: i64) -> i64 {
    if WidthGraphics__sinit != 1 { WidthGraphics__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_WidthGraphics, jsize_WidthGraphics);
    WidthGraphics__init_3(this, p_graphics, p_scale, p_origin);
    if jexc != 0 { return 0; }
    return this;
}
WidthGraphics__m_drawImage_4 :: proc(this: i64, p_image: i64, p_x: i64, p_y: i64, p_anchor: i64) -> i64 {
    l_image: i64 = p_image;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_anchor: i64 = p_anchor;
    jfm := jr_enter();
    jbody: {
            l_sourceWidth: i64 = jm_getWidth_0(l_image);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_height: i64 = jm_getHeight_0(l_image);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_width: i64 = Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(l_sourceWidth))) * jf(WidthGraphics__uget_scale(this)))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(l_width <= 0)), jfm) {
                { return 0; }
            }
            l_left: i64 = ji(WidthGraphics__uget_origin(this) + Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d((ji(l_x - WidthGraphics__uget_origin(this)))))) * jf(WidthGraphics__uget_scale(this))))));
            jr_tpop(jfm);
            l_dx: i64 = (l_width if jt(jb(((l_anchor & Graphics__sget_RIGHT())) != 0)) else (jidiv(l_width, 2) if jt(jb(((l_anchor & Graphics__sget_HCENTER())) != 0)) else 0));
            jr_tpop(jfm);
            l_dy: i64 = (l_height if jt(jb(((l_anchor & Graphics__sget_BOTTOM())) != 0)) else (jidiv(l_height, 2) if jt(jb(((l_anchor & Graphics__sget_VCENTER())) != 0)) else 0));
            jr_tpop(jfm);
            jm_drawImage_9(WidthGraphics__uget_g(this), (jx(jm_getImage_0(l_image)) or_break jbody), 0, 0, l_sourceWidth, l_height, ji(l_left - l_dx), ji(l_y - l_dy), l_width, l_height);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}

