// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.canvas.GDProjectEditor

// jclass GDRenderView extends Object
// jfield GDRenderView layers left top width height excluded projectPart
// jref GDRenderView layers excluded projectPart
GDRenderView__sinit: i64 = 0;
GDRenderView__sv_EMPTY: i64 = 0;
GDRenderView__sget_EMPTY :: proc() -> i64 { if GDRenderView__sinit != 1 { GDRenderView__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDRenderView__sv_EMPTY); }
GDRenderView__sset_EMPTY :: proc(v: i64) -> i64 { if GDRenderView__sinit != 1 { GDRenderView__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDRenderView__sv_EMPTY, v); return v; }
GDRenderView__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDRenderView__sv_EMPTY, GDRenderView__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRenderView__clinit :: proc() -> i64 {
    if GDRenderView__sinit != 0 { return jr_classInitAgain(GDRenderView__sinit, "org.allbinary.game.layer.GDRenderView"); }
    GDRenderView__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDRenderView__sinit = 2; return 0; }
    GDRenderView__sbody();
    if jexc != 0 { GDRenderView__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDRenderView__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRenderView__uset_layers(this, AllBinaryGameLayerManager__s_getNullInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDRenderView__uset_excluded(this, jr_str(""));
    jr_tpop(jfm);
    GDRenderView__uset_projectPart(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDRenderView__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDRenderView__initFields(this);
}
GDRenderView__new_0 :: proc() -> i64 {
    if GDRenderView__sinit != 1 { GDRenderView__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRenderView, jsize_GDRenderView);
    GDRenderView__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRenderView__m_showProject_3 :: proc(this: i64, p_part: i64, p_width: i64, p_height: i64) -> i64 {
    l_part: i64 = p_part;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        GDRenderView__uset_width(this, l_width);
        jr_tpop(jfm);
        GDRenderView__uset_height(this, l_height);
        jr_tpop(jfm);
        GDRenderView__uset_projectPart(this, l_part);
        jr_tpop(jfm);
    return 0;
}
GDRenderView__m_capture_6 :: proc(this: i64, p_layers: i64, p_left: i64, p_top: i64, p_width: i64, p_height: i64, p_excluded: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_excluded: i64 = p_excluded;
    jfm := jr_enter();
        GDRenderView__uset_layers(this, l_layers);
        jr_tpop(jfm);
        GDRenderView__uset_left(this, l_left);
        jr_tpop(jfm);
        GDRenderView__uset_top(this, l_top);
        jr_tpop(jfm);
        GDRenderView__uset_width(this, l_width);
        jr_tpop(jfm);
        GDRenderView__uset_height(this, l_height);
        jr_tpop(jfm);
        GDRenderView__uset_excluded(this, l_excluded);
        jr_tpop(jfm);
    return 0;
}
GDRenderView__m_paint_5 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_length_0(GDRenderView__uget_projectPart(this))) or_break jbody) > 0)), jfm) {
            l_color: i64 = jm_getColor_0(l_graphics);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_paintPart_6((jx(GDProjectEditor__s_getInstance_0()) or_break jbody), l_graphics, GDRenderView__uget_projectPart(this), l_x, l_y, GDRenderView__uget_width(this), GDRenderView__uget_height(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_graphics, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(GDRenderView__uget_width(this) <= 0)) || jt(jb(GDRenderView__uget_height(this) <= 0)))) || jt(jb(l_width <= 0)))) || jt(jb(l_height <= 0)))), jfm) {
            { return 0; }
        }
        l_clipX: i64 = jm_getClipX_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_clipY: i64 = jm_getClipY_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_clipW: i64 = jm_getClipWidth_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_clipH: i64 = jm_getClipHeight_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x >= ji(l_clipX + l_clipW))) || jt(jb(l_y >= ji(l_clipY + l_clipH))))) || jt(jb(ji(l_x + l_width) <= l_clipX)))) || jt(jb(ji(l_y + l_height) <= l_clipY)))), jfm) {
            { return 1; }
        }
        l_projection: i64 = jr_own(GDCameraProjection__s_getInstance_0()); defer jr_ldrop(&l_projection);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_saved: i64 = jm_clipViewport_5(l_projection, l_graphics, l_x, l_y, l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_mapped: i64 = 0;
        jgo_1: i64 = 0;
        jret_1: i64 = 0;
        jfin_1: {
        jtry_1: {
            l_mapped = (jx(jm_viewport_5(l_projection, l_graphics, l_x, l_y, jd2f(jd(jf(jd2f(jl2d(l_width))) / jf(jd2f(jl2d(GDRenderView__uget_width(this)))))), jd2f(jd(jf(jd2f(jl2d(l_height))) / jf(jd2f(jl2d(GDRenderView__uget_height(this)))))))) or_break jtry_1);
            jr_tpop(jfm);
            if jr_tv(jt(jnot(l_mapped)), jfm) {
                { jret_1 = 0; jgo_1 = 1; break jfin_1; }
            }
            if true {
                l_i: i64 = ji(jm_getSize_0(GDRenderView__uget_layers(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_i = ji(l_i - 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
                if jr_tv(jt(jnot((jb(jisa(jclass((jx(jm_getLayerAt_1(GDRenderView__uget_layers(this), l_i)) or_break jtry_1)), jcid_GDGameLayer))))), jfm) {
                    { continue; }
                }
                l_item: i64 = jr_own(jm_getLayerAt_1(GDRenderView__uget_layers(this), l_i)); defer jr_ldrop(&l_item);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot((jx(jm_isVisible_0(l_item)) or_break jtry_1))) || jt((jx(jm_isDestroyed_0(l_item)) or_break jtry_1)))) || jt(jb((jx(jgetf_renderView(l_item)) or_break jtry_1) != GDRenderView__sget_EMPTY())))) || jt((jx(jm_equals_1(GDRenderView__uget_excluded(this), (jx(jgetf_name(jgetf_gdObject(l_item))) or_break jtry_1))) or_break jtry_1)))), jfm) {
                    { continue; }
                }
                jm_paintView_4(l_item, l_graphics, GDRenderView__uget_left(this), GDRenderView__uget_top(this), 1);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                }
            }
        }
        }
        if true {
            jsave_1 := jr_excTake(); defer jr_ldrop(&jsave_1); jr_tpop(jfm);
            if jr_tv(jt(l_mapped), jfm) {
                jm_transform_2(l_projection, l_graphics, jd(1.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_restoreViewport_6(l_projection, l_graphics, l_saved, l_clipX, l_clipY, l_clipW, l_clipH);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_1; jsave_1 = 0; }
        }
        if jexc != 0 { return 0; }
        if jgo_1 == 1 { return jret_1; }
        { return 1; }
    }
    return 0;
}

