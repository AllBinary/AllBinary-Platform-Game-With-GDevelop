// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Graphics

// jclass GDStrokeSurface extends Object
// jfield GDStrokeSurface stride rows pixels left top right bottom color
// jref GDStrokeSurface pixels
GDStrokeSurface__sinit: i64 = 0;
GDStrokeSurface__sv_EMPTY: i64 = 0;
GDStrokeSurface__sget_EMPTY :: proc() -> i64 { if GDStrokeSurface__sinit != 1 { GDStrokeSurface__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDStrokeSurface__sv_EMPTY); }
GDStrokeSurface__sset_EMPTY :: proc(v: i64) -> i64 { if GDStrokeSurface__sinit != 1 { GDStrokeSurface__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDStrokeSurface__sv_EMPTY, v); return v; }
GDStrokeSurface__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDStrokeSurface__sv_EMPTY, GDStrokeSurface__new_2(0, 0));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDStrokeSurface__clinit :: proc() -> i64 {
    if GDStrokeSurface__sinit != 0 { return jr_classInitAgain(GDStrokeSurface__sinit, "org.allbinary.game.layer.GDStrokeSurface"); }
    GDStrokeSurface__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDStrokeSurface__sinit = 2; return 0; }
    GDStrokeSurface__sbody();
    if jexc != 0 { GDStrokeSurface__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDStrokeSurface__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDStrokeSurface__uset_color(this, ji(0xff000000));
    jr_tpop(jfm);
    return 0;
}
GDStrokeSurface__init_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDStrokeSurface__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDStrokeSurface__uset_stride(this, l_width);
        jr_tpop(jfm);
        GDStrokeSurface__uset_rows(this, l_height);
        jr_tpop(jfm);
        GDStrokeSurface__uset_pixels(this, (jx(jr_newArray(ji(l_width * l_height))) or_break jbody));
        jr_tpop(jfm);
        GDStrokeSurface__uset_left(this, l_width);
        jr_tpop(jfm);
        GDStrokeSurface__uset_top(this, l_height);
        jr_tpop(jfm);
    }
    return 0;
}
GDStrokeSurface__new_2 :: proc(p_width: i64, p_height: i64) -> i64 {
    if GDStrokeSurface__sinit != 1 { GDStrokeSurface__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDStrokeSurface, jsize_GDStrokeSurface);
    GDStrokeSurface__init_2(this, p_width, p_height);
    if jexc != 0 { return 0; }
    return this;
}
GDStrokeSurface__m_width_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jr_lmax(0, ji(GDStrokeSurface__uget_right(this) - GDStrokeSurface__uget_left(this))), jfm); }
    return 0;
}
GDStrokeSurface__m_height_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jr_lmax(0, ji(GDStrokeSurface__uget_bottom(this) - GDStrokeSurface__uget_top(this))), jfm); }
    return 0;
}
GDStrokeSurface__m_left_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDStrokeSurface__uget_left(this), jfm); }
    return 0;
}
GDStrokeSurface__m_top_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDStrokeSurface__uget_top(this), jfm); }
    return 0;
}
GDStrokeSurface__m_setColor_1 :: proc(this: i64, p_rgb: i64) -> i64 {
    l_rgb: i64 = p_rgb;
    jfm := jr_enter();
        if jr_tv(jt(jb(this != GDStrokeSurface__sget_EMPTY())), jfm) {
            GDStrokeSurface__uset_color(this, (ji(0xff000000) | l_rgb));
            jr_tpop(jfm);
        }
    return 0;
}
GDStrokeSurface__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_width_0(this)) or_break jbody) == 0)), jfm) {
            { return 0; }
        }
        if true {
            l_y: i64 = GDStrokeSurface__uget_top(this); jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_y < GDStrokeSurface__uget_bottom(this))), jfm) { break; }
            Arrays__s_fill_4(GDStrokeSurface__uget_pixels(this), ji(ji(l_y * GDStrokeSurface__uget_stride(this)) + GDStrokeSurface__uget_left(this)), ji(ji(l_y * GDStrokeSurface__uget_stride(this)) + GDStrokeSurface__uget_right(this)), 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        GDStrokeSurface__uset_left(this, GDStrokeSurface__uget_stride(this));
        jr_tpop(jfm);
        GDStrokeSurface__uset_right(this, 0);
        jr_tpop(jfm);
        GDStrokeSurface__uset_top(this, GDStrokeSurface__uget_rows(this));
        jr_tpop(jfm);
        GDStrokeSurface__uset_bottom(this, 0);
        jr_tpop(jfm);
    }
    return 0;
}
GDStrokeSurface__m_stroke_5 :: proc(this: i64, p_x1: i64, p_y1: i64, p_x2: i64, p_y2: i64, p_diameter: i64) -> i64 {
    l_x1: i64 = p_x1;
    l_y1: i64 = p_y1;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    l_diameter: i64 = p_diameter;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(jf(l_diameter) <= jf(jd(0.0)))) || jt(jb(this == GDStrokeSurface__sget_EMPTY())))), jfm) {
            { return 0; }
        }
        l_radius: i64 = jr_dmax(jd(0.5), jd(jf(l_diameter) / jf(jd(2.0))));
        jr_tpop(jfm);
        l_minX: i64 = jr_lmax(0, jr_d2i(Math__s_floor_1(jd(jf(jr_dmin(l_x1, l_x2)) - jf(l_radius)))));
        jr_tpop(jfm);
        l_minY: i64 = jr_lmax(0, jr_d2i(Math__s_floor_1(jd(jf(jr_dmin(l_y1, l_y2)) - jf(l_radius)))));
        jr_tpop(jfm);
        l_maxX: i64 = jr_lmin(ji(GDStrokeSurface__uget_stride(this) - 1), jr_d2i(Math__s_ceil_1(jd(jf(jr_dmax(l_x1, l_x2)) + jf(l_radius)))));
        jr_tpop(jfm);
        l_maxY: i64 = jr_lmin(ji(GDStrokeSurface__uget_rows(this) - 1), jr_d2i(Math__s_ceil_1(jd(jf(jr_dmax(l_y1, l_y2)) + jf(l_radius)))));
        jr_tpop(jfm);
        l_dx: i64 = jd(jf(l_x2) - jf(l_x1));
        jr_tpop(jfm);
        l_dy: i64 = jd(jf(l_y2) - jf(l_y1));
        jr_tpop(jfm);
        l_squared: i64 = jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy))));
        jr_tpop(jfm);
        if true {
            l_y: i64 = l_minY; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_y <= l_maxY)), jfm) { break; }
            if true {
                l_x: i64 = l_minX; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_x <= l_maxX)), jfm) { break; }
                l_t: i64 = (jd(0.0) if jt(jb(jf(l_squared) == jf(jd(0.0)))) else jr_dmax(jd(0.0), jr_dmin(jd(1.0), jd(jf((jd(jf(jd(jf((jd(jf(jl2d(l_x)) - jf(l_x1)))) * jf(l_dx))) + jf(jd(jf((jd(jf(jl2d(l_y)) - jf(l_y1)))) * jf(l_dy)))))) / jf(l_squared)))));
                jr_tpop(jfm);
                l_rx: i64 = jd(jf(jd(jf(jl2d(l_x)) - jf(l_x1))) - jf(jd(jf(l_t) * jf(l_dx))));
                jr_tpop(jfm);
                l_ry: i64 = jd(jf(jd(jf(jl2d(l_y)) - jf(l_y1))) - jf(jd(jf(l_t) * jf(l_dy))));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jf(jd(jf(jd(jf(l_rx) * jf(l_rx))) + jf(jd(jf(l_ry) * jf(l_ry))))) <= jf(jd(jf(l_radius) * jf(l_radius))))), jfm) {
                    jr_aset(GDStrokeSurface__uget_pixels(this), ji(ji(l_y * GDStrokeSurface__uget_stride(this)) + l_x), GDStrokeSurface__uget_color(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    GDStrokeSurface__uset_left(this, jr_lmin(GDStrokeSurface__uget_left(this), l_x));
                    jr_tpop(jfm);
                    GDStrokeSurface__uset_top(this, jr_lmin(GDStrokeSurface__uget_top(this), l_y));
                    jr_tpop(jfm);
                    GDStrokeSurface__uset_right(this, jr_lmax(GDStrokeSurface__uget_right(this), ji(l_x + 1)));
                    jr_tpop(jfm);
                    GDStrokeSurface__uset_bottom(this, jr_lmax(GDStrokeSurface__uget_bottom(this), ji(l_y + 1)));
                    jr_tpop(jfm);
                }
                }
            }
            }
        }
    return 0;
}
GDStrokeSurface__m_pixel_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x < GDStrokeSurface__uget_left(this))) || jt(jb(l_x >= GDStrokeSurface__uget_right(this))))) || jt(jb(l_y < GDStrokeSurface__uget_top(this))))) || jt(jb(l_y >= GDStrokeSurface__uget_bottom(this))))), jfm) {
            { return 0; }
        }
        { return jr_tv(jr_aget(GDStrokeSurface__uget_pixels(this), ji(ji(l_y * GDStrokeSurface__uget_stride(this)) + l_x)), jfm); }
    return 0;
}
GDStrokeSurface__m_snapshot_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_width_0(this)) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDStrokeSurface__sget_EMPTY(), jfm); }
        }
        l_image: i64 = jr_own(GDStrokeSurface__new_2((jx(jm_width_0(this)) or_break jbody), (jx(jm_height_0(this)) or_break jbody))); defer jr_ldrop(&l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_left(l_image, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_top(l_image, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_right(l_image, (jx(jgetf_stride(l_image)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_bottom(l_image, (jx(jgetf_rows(l_image)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_row: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_row < (jx(jgetf_rows(l_image)) or_break jbody))), jfm) { break; }
            jr_arraycopy(GDStrokeSurface__uget_pixels(this), ji(ji((ji(l_row + GDStrokeSurface__uget_top(this))) * GDStrokeSurface__uget_stride(this)) + GDStrokeSurface__uget_left(this)), jgetf_pixels(l_image), ji(l_row * jgetf_stride(l_image)), (jx(jgetf_stride(l_image)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(l_image, jfm); }
    }
    return 0;
}
GDStrokeSurface__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb((jx(jm_width_0(this)) or_break jbody) > 0)) && jt(jb((jx(jm_height_0(this)) or_break jbody) > 0)))), jfm) {
            jm_drawRGB_8(l_graphics, GDStrokeSurface__uget_pixels(this), ji(ji(GDStrokeSurface__uget_top(this) * GDStrokeSurface__uget_stride(this)) + GDStrokeSurface__uget_left(this)), GDStrokeSurface__uget_stride(this), ji(l_x + GDStrokeSurface__uget_left(this)), ji(l_y + GDStrokeSurface__uget_top(this)), (jx(jm_width_0(this)) or_break jbody), (jx(jm_height_0(this)) or_break jbody), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}

