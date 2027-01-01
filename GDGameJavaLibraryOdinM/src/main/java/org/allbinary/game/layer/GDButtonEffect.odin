// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image

// jclass GDButtonEffect extends Object
// jfield GDButtonEffect mode state target easing start duration from to value color fromColor toColor source output width height drawWidth drawHeight thickness edge outlined outline
// jref GDButtonEffect mode state target easing source output outline
// jprivate GDButtonEffect ease_1
// jprivate GDButtonEffect rasterize_1
GDButtonEffect__sinit: i64 = 0;
GDButtonEffect__sv_EMPTY: i64 = 0;
GDButtonEffect__sget_EMPTY :: proc() -> i64 { if GDButtonEffect__sinit != 1 { GDButtonEffect__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDButtonEffect__sv_EMPTY); }
GDButtonEffect__sset_EMPTY :: proc(v: i64) -> i64 { if GDButtonEffect__sinit != 1 { GDButtonEffect__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDButtonEffect__sv_EMPTY, v); return v; }
GDButtonEffect__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDButtonEffect__sv_EMPTY, GDButtonEffect__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDButtonEffect__clinit :: proc() -> i64 {
    if GDButtonEffect__sinit != 0 { return jr_classInitAgain(GDButtonEffect__sinit, "org.allbinary.game.layer.GDButtonEffect"); }
    GDButtonEffect__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDButtonEffect__sinit = 2; return 0; }
    GDButtonEffect__sbody();
    if jexc != 0 { GDButtonEffect__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDButtonEffect__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDButtonEffect__uset_mode(this, jr_str(""));
    jr_tpop(jfm);
    GDButtonEffect__uset_state(this, jr_str(""));
    jr_tpop(jfm);
    GDButtonEffect__uset_target(this, jr_str(""));
    jr_tpop(jfm);
    GDButtonEffect__uset_easing(this, jr_str(""));
    jr_tpop(jfm);
    GDButtonEffect__uset_color(this, 0xffffff);
    jr_tpop(jfm);
    GDButtonEffect__uset_source(this, jr_newArray(0));
    jr_tpop(jfm);
    GDButtonEffect__uset_output(this, jr_newArray(0));
    jr_tpop(jfm);
    GDButtonEffect__uset_outline(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDButtonEffect__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDButtonEffect__initFields(this);
    return 0;
}
GDButtonEffect__new_0 :: proc() -> i64 {
    if GDButtonEffect__sinit != 1 { GDButtonEffect__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDButtonEffect, jsize_GDButtonEffect);
    GDButtonEffect__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDButtonEffect__init_4 :: proc(this: i64, p_mode: i64, p_asset: i64, p_thickness: i64, p_outline: i64) -> i64 {
    l_mode: i64 = p_mode;
    l_asset: i64 = p_asset;
    l_thickness: i64 = p_thickness;
    l_outline: i64 = p_outline;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDButtonEffect__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDButtonEffect__uset_mode(this, l_mode);
        jr_tpop(jfm);
        GDButtonEffect__uset_thickness(this, l_thickness);
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_outline)) or_break jbody))), jfm) {
            GDButtonEffect__uset_edge(this, (jx(GDRichText__s_rgb_1(l_outline)) or_break jbody));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_mode, jr_str("ButtonAnimationName"))) or_break jbody)) || jt((jx(jm_endsWith_1(l_mode, jr_str("ButtonAngleTween"))) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_image: i64 = jr_own(GDWorldImage__s_load_1(l_asset)); defer jr_ldrop(&l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDButtonEffect__uset_width(this, (jx(jm_getWidth_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        GDButtonEffect__uset_height(this, (jx(jm_getHeight_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        GDButtonEffect__uset_source(this, (jx(jr_newArray(ji(GDButtonEffect__uget_width(this) * GDButtonEffect__uget_height(this)))) or_break jbody));
        jr_tpop(jfm);
        jm_getRGB_7(l_image, GDButtonEffect__uget_source(this), 0, GDButtonEffect__uget_width(this), 0, 0, GDButtonEffect__uget_width(this), GDButtonEffect__uget_height(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDButtonEffect__new_4 :: proc(p_mode: i64, p_asset: i64, p_thickness: i64, p_outline: i64) -> i64 {
    if GDButtonEffect__sinit != 1 { GDButtonEffect__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDButtonEffect, jsize_GDButtonEffect);
    GDButtonEffect__init_4(this, p_mode, p_asset, p_thickness, p_outline);
    if jexc != 0 { return 0; }
    return this;
}
GDButtonEffect__m_target_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDButtonEffect__uget_target(this), jfm); }
    return 0;
}
GDButtonEffect__m_value_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDButtonEffect__uget_value(this), jfm); }
    return 0;
}
GDButtonEffect__m_color_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDButtonEffect__uget_color(this), jfm); }
    return 0;
}
GDButtonEffect__m_ease_1 :: proc(this: i64, p_t: i64) -> i64 {
    l_t: i64 = p_t;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_equals_1(jr_str("easeOutQuad"), GDButtonEffect__uget_easing(this))) or_break jbody)), jfm) {
            { return jr_tv(jd(jf(l_t) * jf((jd(jf(jd(2.0)) - jf(l_t))))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("easeInOutQuad"), GDButtonEffect__uget_easing(this))) or_break jbody)), jfm) {
            { return jr_tv((jd(jf(jd(jf(jd(2.0)) * jf(l_t))) * jf(l_t)) if jt(jb(jf(l_t) < jf(jd(0.5)))) else jd(jf(jd(1.0)) - jf(jd(jf(jd(jf(jd(2.0)) * jf((jd(jf(jd(1.0)) - jf(l_t)))))) * jf((jd(jf(jd(1.0)) - jf(l_t)))))))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("easeOutBounce"), GDButtonEffect__uget_easing(this))) or_break jbody)), jfm) {
            if jr_tv(jt(jb(jf(l_t) < jf(jd(jf(jd(1.0)) / jf(jd(2.75)))))), jfm) {
                { return jr_tv(jd(jf(jd(jf(jd(7.5625)) * jf(l_t))) * jf(l_t)), jfm); }
            }
            l_shift: i64 = (jd(1.5) if jt(jb(jf(l_t) < jf(jd(jf(jd(2.0)) / jf(jd(2.75)))))) else (jd(2.25) if jt(jb(jf(l_t) < jf(jd(jf(jd(2.5)) / jf(jd(2.75)))))) else jd(2.625)));
            jr_tpop(jfm);
            l_bump: i64 = jd(jf(l_t) - jf(jd(jf(l_shift) / jf(jd(2.75)))));
            jr_tpop(jfm);
            { return jr_tv(jd(jf(jd(jf(jd(jf(jd(7.5625)) * jf(l_bump))) * jf(l_bump))) + jf(((jd(0.75) if jt(jb(jf(l_shift) == jf(jd(1.5)))) else (jd(0.9375) if jt(jb(jf(l_shift) == jf(jd(2.25)))) else jd(0.984375)))))), jfm); }
        }
        { return jr_tv(l_t, jfm); }
    }
    return 0;
}
GDButtonEffect__m_update_6 :: proc(this: i64, p_layer: i64, p_next: i64, p_requested: i64, p_now: i64, p_easing: i64, p_millis: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_next: i64 = p_next;
    l_requested: i64 = p_requested;
    l_now: i64 = p_now;
    l_easing: i64 = p_easing;
    l_millis: i64 = p_millis;
    jfm := jr_enter();
    jbody: {
        l_changed: i64 = jnot(jm_equals_1(l_next, GDButtonEffect__uget_state(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_changed), jfm) {
            GDButtonEffect__uset_duration(this, (0 if jt((jx(jm_isEmpty_0(GDButtonEffect__uget_state(this))) or_break jbody)) else l_millis));
            jr_tpop(jfm);
            GDButtonEffect__uset_state(this, l_next);
            jr_tpop(jfm);
            GDButtonEffect__uset_start(this, l_now);
            jr_tpop(jfm);
            GDButtonEffect__uset_easing(this, l_easing);
            jr_tpop(jfm);
            GDButtonEffect__uset_target(this, l_requested);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_endsWith_1(GDButtonEffect__uget_mode(this), jr_str("ButtonAnimationName"))) or_break jbody)), jfm) {
                if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_requested)) or_break jbody))) && jt((jx(jm_setAnimation_1(jgetf_gdObject(l_layer), (jx(jm_getAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_requested)) or_break jbody))) or_break jbody)))), jfm) {
                    jm_resetAnimation_0(l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 0; }
            }
            if jr_tv(jt((jx(jm_endsWith_1(GDButtonEffect__uget_mode(this), jr_str("ButtonColorTintTween"))) or_break jbody)), jfm) {
                GDButtonEffect__uset_fromColor(this, GDButtonEffect__uget_color(this));
                jr_tpop(jfm);
                GDButtonEffect__uset_toColor(this, (jx(GDRichText__s_rgb_1(l_requested)) or_break jbody));
                jr_tpop(jfm);
            } else if jr_tv(jt(jnot((jx(jm_endsWith_1(GDButtonEffect__uget_mode(this), jr_str("ButtonObjectEffects"))) or_break jbody))), jfm) {
                GDButtonEffect__uset_from(this, GDButtonEffect__uget_value(this));
                jr_tpop(jfm);
                GDButtonEffect__uset_to(this, (jx(Double__s_parseDouble_1(l_requested)) or_break jbody));
                jr_tpop(jfm);
            }
        } else if jr_tv(jt(jb(GDButtonEffect__uget_duration(this) == 0)), jfm) {
            { return 0; }
        }
        l_elapsed: i64 = jr_lmax(0, jlsub(l_now, GDButtonEffect__uget_start(this)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_elapsed >= GDButtonEffect__uget_duration(this))), jfm) {
            GDButtonEffect__uset_duration(this, 0);
            jr_tpop(jfm);
        }
        l_progress: i64 = (jd(1.0) if jt(jb(GDButtonEffect__uget_duration(this) == 0)) else jm_ease_1(this, jd(jf(jl2d(l_elapsed)) / jf(jl2d(GDButtonEffect__uget_duration(this))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDButtonEffect__uset_value(this, jd(jf(GDButtonEffect__uget_from(this)) + jf(jd(jf((jd(jf(GDButtonEffect__uget_to(this)) - jf(GDButtonEffect__uget_from(this))))) * jf(l_progress)))));
        jr_tpop(jfm);
        if jr_tv(jt((jx(jm_endsWith_1(GDButtonEffect__uget_mode(this), jr_str("ButtonAngleTween"))) or_break jbody)), jfm) {
            jm_setAngle_2((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_i16(Math__s_round_1(GDButtonEffect__uget_value(this))), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt((jx(jm_endsWith_1(GDButtonEffect__uget_mode(this), jr_str("ButtonScaleTween"))) or_break jbody)), jfm) {
            jsetf_scaleX((jx(jgetf_gdObject(l_layer)) or_break jbody), jd2f(GDButtonEffect__uget_value(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleY((jx(jgetf_gdObject(l_layer)) or_break jbody), jd2f(GDButtonEffect__uget_value(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_endsWith_1(GDButtonEffect__uget_mode(this), jr_str("ButtonColorTintTween"))) or_break jbody)), jfm) {
            GDButtonEffect__uset_color(this, 0);
            jr_tpop(jfm);
            if true {
                l_shift: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_shift = ji(l_shift + 8); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_shift <= 16)), jfm) { break; }
                l_a: i64 = ((jiushr(GDButtonEffect__uget_fromColor(this), l_shift)) & 255);
                jr_tpop(jfm);
                l_b: i64 = ((jiushr(GDButtonEffect__uget_toColor(this), l_shift)) & 255);
                jr_tpop(jfm);
                GDButtonEffect__uset_color(this, (GDButtonEffect__uget_color(this) | jishl(ji(Math__s_round_1(jd(jf(jl2d(l_a)) + jf(jd(jf(jl2d((ji(l_b - l_a)))) * jf(l_progress)))))), l_shift)));
                jr_tpop(jfm);
                }
            }
        }
        jm_rasterize_1(this, l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDButtonEffect__m_rasterize_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_alen(GDButtonEffect__uget_source(this))) or_break jbody) == 0)), jfm) {
            { return 0; }
        }
        l_scale: i64 = jm_endsWith_1(GDButtonEffect__uget_mode(this), jr_str("ButtonScaleTween"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDButtonEffect__uset_drawWidth(this, jr_lmax(1, (ji(Math__s_round_1(jd(jf(jl2d(GDButtonEffect__uget_width(this))) * jf(GDButtonEffect__uget_value(this))))) if jt(l_scale) else (jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody))));
        jr_tpop(jfm);
        GDButtonEffect__uset_drawHeight(this, jr_lmax(1, (ji(Math__s_round_1(jd(jf(jl2d(GDButtonEffect__uget_height(this))) * jf(GDButtonEffect__uget_value(this))))) if jt(l_scale) else (jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody))));
        jr_tpop(jfm);
        l_count: i64 = ji(GDButtonEffect__uget_drawWidth(this) * GDButtonEffect__uget_drawHeight(this));
        jr_tpop(jfm);
        if jr_tv(jt(jb((jx(jr_alen(GDButtonEffect__uget_output(this))) or_break jbody) < l_count)), jfm) {
            GDButtonEffect__uset_output(this, (jx(jr_newArray(l_count)) or_break jbody));
            jr_tpop(jfm);
        }
        l_grey: i64 = jm_equals_1(jr_str("BlackAndWhite"), GDButtonEffect__uget_target(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_brightness: i64 = (GDButtonEffect__uget_value(this) if jt(jm_endsWith_1(GDButtonEffect__uget_mode(this), jr_str("ButtonObjectEffectTween"))) else jd(1.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_red: i64 = jd(jf(jd(jf(jl2d(((jishr(GDButtonEffect__uget_color(this), 16) & 255)))) * jf(l_brightness))) / jf(jd(255.0)));
        jr_tpop(jfm);
        l_green: i64 = jd(jf(jd(jf(jl2d(((jishr(GDButtonEffect__uget_color(this), 8) & 255)))) * jf(l_brightness))) / jf(jd(255.0)));
        jr_tpop(jfm);
        l_blue: i64 = jd(jf(jd(jf(jl2d(((GDButtonEffect__uget_color(this) & 255)))) * jf(l_brightness))) / jf(jd(255.0)));
        jr_tpop(jfm);
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_y < GDButtonEffect__uget_drawHeight(this))), jfm) { break; }
            l_row: i64 = ji((jidiv(ji(l_y * GDButtonEffect__uget_height(this)), GDButtonEffect__uget_drawHeight(this))) * GDButtonEffect__uget_width(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_x: i64 = 0; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_x < GDButtonEffect__uget_drawWidth(this))), jfm) { break; }
                l_px: i64 = jr_aget(GDButtonEffect__uget_source(this), ji(l_row + jidiv(ji(l_x * GDButtonEffect__uget_width(this)), GDButtonEffect__uget_drawWidth(this))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_r: i64 = jr_lmin(255, jr_d2i((jd(jf(jl2d(((jishr(l_px, 16) & 255)))) * jf(l_red)))));
                jr_tpop(jfm);
                l_g: i64 = jr_lmin(255, jr_d2i((jd(jf(jl2d(((jishr(l_px, 8) & 255)))) * jf(l_green)))));
                jr_tpop(jfm);
                l_b: i64 = jr_lmin(255, jr_d2i((jd(jf(jl2d(((l_px & 255)))) * jf(l_blue)))));
                jr_tpop(jfm);
                l_rgb: i64 = (ji((jidiv((ji(ji(ji(l_r * 299) + ji(l_g * 587)) + ji(l_b * 114))), 1000)) * 0x010101) if jt(l_grey) else ((jishl(l_r, 16) | jishl(l_g, 8)) | l_b));
                jr_tpop(jfm);
                jr_aset(GDButtonEffect__uget_output(this), ji(ji(l_y * GDButtonEffect__uget_drawWidth(this)) + l_x), (((l_px & ji(0xff000000))) | l_rgb));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
        GDButtonEffect__uset_outlined(this, (jx(jm_equals_1(jr_str("Outline"), GDButtonEffect__uget_target(this))) or_break jbody));
        jr_tpop(jfm);
        if jr_tv(jt(GDButtonEffect__uget_outlined(this)), jfm) {
            if jr_tv(jt(jb((jx(jr_alen(GDButtonEffect__uget_outline(this))) or_break jbody) != l_count)), jfm) {
                GDButtonEffect__uset_outline(this, (jx(jr_newArray(l_count)) or_break jbody));
                jr_tpop(jfm);
            }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_i < l_count)), jfm) { break; }
                jr_aset(GDButtonEffect__uget_outline(this), l_i, ((((jx(jr_aget(GDButtonEffect__uget_output(this), l_i)) or_break jbody) & ji(0xff000000))) | GDButtonEffect__uget_edge(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
    }
    return 0;
}
GDButtonEffect__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_alen(GDButtonEffect__uget_output(this))) or_break jbody) == 0)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(GDButtonEffect__uget_outlined(this)), jfm) {
            if true {
                l_step: i64 = 0; jr_tpop(jfm);
                jfirst_5 := true;
                for {
                    if !jfirst_5 {
                        l_step = ji(l_step + 1); jr_tpop(jfm);
                    }
                    jfirst_5 = false;
                    if !jr_tv(jt(jb(l_step < 16)), jfm) { break; }
                l_dx: i64 = ji(Math__s_round_1(jd(jf(jl2d(GDButtonEffect__uget_thickness(this))) * jf(Math__s_cos_1(jd(jf(jd(jf(jl2d(l_step)) * jf(Math__sget_PI()))) / jf(jd(8.0))))))));
                jr_tpop(jfm);
                l_dy: i64 = ji(Math__s_round_1(jd(jf(jl2d(GDButtonEffect__uget_thickness(this))) * jf(Math__s_sin_1(jd(jf(jd(jf(jl2d(l_step)) * jf(Math__sget_PI()))) / jf(jd(8.0))))))));
                jr_tpop(jfm);
                jm_drawRGB_8(l_graphics, GDButtonEffect__uget_outline(this), 0, GDButtonEffect__uget_drawWidth(this), ji(l_x + l_dx), ji(l_y + l_dy), GDButtonEffect__uget_drawWidth(this), GDButtonEffect__uget_drawHeight(this), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        jm_drawRGB_8(l_graphics, GDButtonEffect__uget_output(this), 0, GDButtonEffect__uget_drawWidth(this), l_x, l_y, GDButtonEffect__uget_drawWidth(this), GDButtonEffect__uget_drawHeight(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}

