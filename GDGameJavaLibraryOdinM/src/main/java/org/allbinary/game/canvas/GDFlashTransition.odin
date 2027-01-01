// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Graphics

// jclass GDFlashTransition extends Object
// jfield GDFlashTransition clock start duration color opacity type direction row
// jref GDFlashTransition clock type direction row
GDFlashTransition__sinit: i64 = 0;
GDFlashTransition__sv_NONE: i64 = 0;
GDFlashTransition__sget_NONE :: proc() -> i64 { if GDFlashTransition__sinit != 1 { GDFlashTransition__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDFlashTransition__sv_NONE); }
GDFlashTransition__sset_NONE :: proc(v: i64) -> i64 { if GDFlashTransition__sinit != 1 { GDFlashTransition__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDFlashTransition__sv_NONE, v); return v; }
GDFlashTransition__clinit :: proc() -> i64 {
    if GDFlashTransition__sinit != 0 { return jr_classInitAgain(GDFlashTransition__sinit, "org.allbinary.game.canvas.GDFlashTransition"); }
    GDFlashTransition__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&GDFlashTransition__sv_NONE, jr_newArrayR(0));
    jr_tpop(jfm);
    if jexc != 0 { GDFlashTransition__sinit = 2; }
    return 0;
}
GDFlashTransition__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDFlashTransition__uset_row(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDFlashTransition__init_6 :: proc(this: i64, p_clock: i64, p_color: i64, p_seconds: i64, p_type: i64, p_direction: i64, p_opacity: i64) -> i64 {
    l_clock: i64 = p_clock;
    l_color: i64 = p_color;
    l_seconds: i64 = p_seconds;
    l_type: i64 = p_type;
    l_direction: i64 = p_direction;
    l_opacity: i64 = p_opacity;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDFlashTransition__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDFlashTransition__uset_clock(this, l_clock);
        jr_tpop(jfm);
        GDFlashTransition__uset_start(this, (jx(jm_sceneTime_0(l_clock)) or_break jbody));
        jr_tpop(jfm);
        GDFlashTransition__uset_duration(this, jr_lmax(0, Math__s_round_1(jd(jf(l_seconds) * jf(jd(1000.0))))));
        jr_tpop(jfm);
        GDFlashTransition__uset_color(this, (l_color & 0xffffff));
        jr_tpop(jfm);
        GDFlashTransition__uset_opacity(this, (255 if jt(jb(l_opacity <= 0)) else jr_lmin(255, l_opacity)));
        jr_tpop(jfm);
        GDFlashTransition__uset_type(this, (jr_str("Flash") if jt((jx(jm_isEmpty_0(l_type)) or_break jbody)) else l_type));
        jr_tpop(jfm);
        GDFlashTransition__uset_direction(this, l_direction);
        jr_tpop(jfm);
    }
    return 0;
}
GDFlashTransition__new_6 :: proc(p_clock: i64, p_color: i64, p_seconds: i64, p_type: i64, p_direction: i64, p_opacity: i64) -> i64 {
    if GDFlashTransition__sinit != 1 { GDFlashTransition__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDFlashTransition, jsize_GDFlashTransition);
    GDFlashTransition__init_6(this, p_clock, p_color, p_seconds, p_type, p_direction, p_opacity);
    if jexc != 0 { return 0; }
    return this;
}
GDFlashTransition__m_ended_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(jlsub(jm_sceneTime_0(GDFlashTransition__uget_clock(this)), GDFlashTransition__uget_start(this)) >= GDFlashTransition__uget_duration(this)), jfm); }
    return 0;
}
GDFlashTransition__m_progress_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_elapsed: i64 = jr_lmax(0, jlsub(jm_sceneTime_0(GDFlashTransition__uget_clock(this)), GDFlashTransition__uget_start(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_t: i64 = (jd(1.0) if jt(jb(GDFlashTransition__uget_duration(this) == 0)) else jr_dmin(jd(1.0), jd(jf(jl2d(l_elapsed)) / jf(jl2d(GDFlashTransition__uget_duration(this))))));
        jr_tpop(jfm);
        if jr_tv(jt((jx(jm_equals_1(GDFlashTransition__uget_direction(this), jr_str("Backward"))) or_break jbody)), jfm) {
            { return jr_tv(jd(jf(jd(1.0)) - jf(l_t)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDFlashTransition__uget_direction(this), jr_str("Both"))) or_break jbody)), jfm) {
            { return jr_tv(jr_dmin(jd(jf(jd(2.0)) * jf(l_t)), jd(jf(jd(2.0)) * jf((jd(jf(jd(1.0)) - jf(l_t)))))), jfm); }
        }
        { return jr_tv(l_t, jfm); }
    }
    return 0;
}
GDFlashTransition__m_paint_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
    jbody: {
        l_progress: i64 = jm_progress_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf(l_progress) <= jf(jd(0.0)))), jfm) {
            { return 0; }
        }
        l_left: i64 = jm_getClipX_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = jm_getClipY_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jm_getClipWidth_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jm_getClipHeight_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_width <= 0)) || jt(jb(l_height <= 0)))), jfm) {
            { return 0; }
        }
        l_alpha: i64 = (ji(Math__s_round_1(jd(jf(l_progress) * jf(jl2d(GDFlashTransition__uget_opacity(this)))))) if jt(jm_equals_1(GDFlashTransition__uget_type(this), jr_str("Flash"))) else GDFlashTransition__uget_opacity(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_alpha == 0)), jfm) {
            { return 0; }
        }
        l_w: i64 = (ji(Math__s_round_1(jd(jf(l_progress) * jf(jl2d(l_width))))) if jt(jm_equals_1(GDFlashTransition__uget_type(this), jr_str("Horizontal"))) else l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_h: i64 = (ji(Math__s_round_1(jd(jf(l_progress) * jf(jl2d(l_height))))) if jt(jm_equals_1(GDFlashTransition__uget_type(this), jr_str("Vertical"))) else l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_w == 0)) || jt(jb(l_h == 0)))), jfm) {
            { return 0; }
        }
        l_circle: i64 = jb(jt(jm_equals_1(GDFlashTransition__uget_type(this), jr_str("Circular"))) && jt(jb(jf(l_progress) < jf(jd(1.0)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_radius: i64 = jr_d2i(Math__s_ceil_1(jd(jf((jd(jf(jd(jf(Math__s_hypot_2(jl2d(l_width), jl2d(l_height))) * jf(jd(0.5)))) + jf(jd(1.0))))) * jf(l_progress))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_alpha == 255)), jfm) {
            l_original: i64 = jm_getColor_0(l_graphics);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfin_1: {
            jtry_1: {
                jm_setColor_1(l_graphics, (ji(0xff000000) | GDFlashTransition__uget_color(this)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                if jr_tv(jt(l_circle), jfm) {
                    jm_fillArc_6(l_graphics, ji(ji(l_left + jidiv(l_width, 2)) - l_radius), ji(ji(l_top + jidiv(l_height, 2)) - l_radius), ji(l_radius * 2), ji(l_radius * 2), 0, 360);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_1; }
                } else {
                    jm_fillRect_4(l_graphics, l_left, l_top, l_w, l_h);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_1; }
                }
            }
            }
            if true {
                jsave_1 := jr_excTake(); defer jr_ldrop(&jsave_1); jr_tpop(jfm);
                jm_setColor_1(l_graphics, l_original);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jexc == 0 { jexc = jsave_1; jsave_1 = 0; }
            }
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jr_alen(GDFlashTransition__uget_row(this))) or_break jbody) < l_w)), jfm) {
            GDFlashTransition__uset_row(this, (jx(jr_newArray(l_w)) or_break jbody));
            jr_tpop(jfm);
        }
        Arrays__s_fill_2(GDFlashTransition__uget_row(this), ((jishl(l_alpha, 24)) | GDFlashTransition__uget_color(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_y < l_h)), jfm) { break; }
            l_inset: i64 = 0;
            if jr_tv(jt(l_circle), jfm) {
                l_dy: i64 = ji(l_y - jidiv(l_height, 2));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jr_iabs(l_dy) >= l_radius)), jfm) {
                    { continue; }
                }
                l_half: i64 = jr_d2i(Math__s_sqrt_1(jd(jf(jd(jf(jl2d(l_radius)) * jf(jl2d(l_radius)))) - jf(jd(jf(jl2d(l_dy)) * jf(jl2d(l_dy)))))));
                jr_tpop(jfm);
                l_inset = jr_lmax(0, ji(jidiv(l_width, 2) - l_half));
                jr_tpop(jfm);
            }
            jm_drawRGB_8(l_graphics, GDFlashTransition__uget_row(this), 0, l_w, ji(l_left + l_inset), ji(l_top + l_y), ji(l_w - ji(2 * l_inset)), 1, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}

