// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.graphics.color.BasicColor

// jclass GDFlash extends Object
// jfield GDFlash kind halfPeriod elapsed duration running original opacity target color tint effect
// jref GDFlash kind color tint effect
// jprivate GDFlash apply_4
GDFlash__sinit: i64 = 0;
GDFlash__clinit :: proc() -> i64 {
    if GDFlash__sinit != 0 { return jr_classInitAgain(GDFlash__sinit, "org.allbinary.game.canvas.GDFlash"); }
    GDFlash__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDFlash__sinit = 2; }
    return 0;
}
GDFlash__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDFlash__uset_effect(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDFlash__init_2 :: proc(this: i64, p_kind: i64, p_period: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_period: i64 = p_period;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDFlash__initFields(this);
    jfm := jr_enter();
        GDFlash__uset_kind(this, l_kind);
        jr_tpop(jfm);
        GDFlash__uset_halfPeriod(this, l_period);
        jr_tpop(jfm);
    return 0;
}
GDFlash__new_2 :: proc(p_kind: i64, p_period: i64) -> i64 {
    if GDFlash__sinit != 1 { GDFlash__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDFlash, jsize_GDFlash);
    GDFlash__init_2(this, p_kind, p_period);
    if jexc != 0 { return 0; }
    return this;
}
GDFlash__m_running_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDFlash__uget_running(this), jfm); }
    return 0;
}
GDFlash__m_period_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDFlash__uget_halfPeriod(this), jfm); }
    return 0;
}
GDFlash__m_period_1 :: proc(this: i64, p_seconds: i64) -> i64 {
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
        GDFlash__uset_halfPeriod(this, jr_dmax(jd(0.001), l_seconds));
        jr_tpop(jfm);
    return 0;
}
GDFlash__m_start_6 :: proc(this: i64, p_layer: i64, p_state: i64, p_seconds: i64, p_tint: i64, p_target: i64, p_effect: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_seconds: i64 = p_seconds;
    l_tint: i64 = p_tint;
    l_target: i64 = p_target;
    l_effect: i64 = p_effect;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(GDFlash__uget_running(this)) && jt(jnot((jx(jm_equals_1(GDFlash__uget_effect(this), l_effect)) or_break jbody))))), jfm) {
            jm_stop_2(this, l_layer, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot(GDFlash__uget_running(this))), jfm) {
            GDFlash__uset_color(this, (jx(jgetf_basicColor(jgetf_gdObject(l_layer))) or_break jbody));
            jr_tpop(jfm);
            GDFlash__uset_opacity(this, (jx(jgetf_opacity(jgetf_gdObject(l_layer))) or_break jbody));
            jr_tpop(jfm);
            GDFlash__uset_original(this, ((jx(Boolean__s_parseBoolean_1((jx(jm_getOrDefault_2((jx(jm_effects_1(l_state, l_layer)) or_break jbody), l_effect, jr_str("false"))) or_break jbody))) or_break jbody) if jt((jx(jm_equals_1(GDFlash__uget_kind(this), jr_str("FlashEffect"))) or_break jbody)) else (jx(jm_isVisible_0(l_layer)) or_break jbody)));
            jr_tpop(jfm);
            GDFlash__uset_running(this, 1);
            jr_tpop(jfm);
            GDFlash__uset_elapsed(this, 0);
            jr_tpop(jfm);
        }
        GDFlash__uset_tint(this, l_tint);
        jr_tpop(jfm);
        GDFlash__uset_effect(this, l_effect);
        jr_tpop(jfm);
        GDFlash__uset_target(this, jr_dmax(jd(0.0), jr_dmin(jd(255.0), l_target)));
        jr_tpop(jfm);
        GDFlash__uset_duration(this, (jladd(GDFlash__uget_elapsed(this), jr_lmax(1, Math__s_round_1(jd(jf(l_seconds) * jf(jd(1000.0)))))) if jt(jb(jf(l_seconds) > jf(jd(0.0)))) else 0));
        jr_tpop(jfm);
        jm_step_3(this, l_layer, l_state, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDFlash__m_stop_2 :: proc(this: i64, p_layer: i64, p_state: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    jfm := jr_enter();
        if jr_tv(jt(GDFlash__uget_running(this)), jfm) {
            GDFlash__uset_running(this, 0);
            jr_tpop(jfm);
            jm_apply_4(this, l_layer, l_state, 0, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDFlash__m_step_3 :: proc(this: i64, p_layer: i64, p_state: i64, p_delta: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_delta: i64 = p_delta;
    jfm := jr_enter();
        if jr_tv(jt(jnot(GDFlash__uget_running(this))), jfm) {
            { return 0; }
        }
        GDFlash__uset_elapsed(this, jladd(GDFlash__uget_elapsed(this), l_delta));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(GDFlash__uget_duration(this) > 0)) && jt(jb(GDFlash__uget_elapsed(this) >= GDFlash__uget_duration(this))))), jfm) {
            jm_stop_2(this, l_layer, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_phase: i64 = jr_drem(jd(jf(jl2d(GDFlash__uget_elapsed(this))) / jf(jr_dmax(jd(1.0), jd(jf(jd(1000.0)) * jf(GDFlash__uget_halfPeriod(this)))))), jd(2.0));
        jr_tpop(jfm);
        l_t: i64 = (l_phase if jt(jb(jf(l_phase) <= jf(jd(1.0)))) else jd(jf(jd(2.0)) - jf(l_phase)));
        jr_tpop(jfm);
        l_ease: i64 = (jd(jf(jd(jf(jd(jf(jd(4.0)) * jf(l_t))) * jf(l_t))) * jf(l_t)) if jt(jb(jf(l_t) < jf(jd(0.5)))) else jd(jf(jd(1.0)) - jf(jd(jf(jd(jf(jd(jf(jd(4.0)) * jf((jd(jf(jd(1.0)) - jf(l_t)))))) * jf((jd(jf(jd(1.0)) - jf(l_t)))))) * jf((jd(jf(jd(1.0)) - jf(l_t))))))));
        jr_tpop(jfm);
        jm_apply_4(this, l_layer, l_state, jb(jf(l_phase) < jf(jd(1.0))), l_ease);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDFlash__m_apply_4 :: proc(this: i64, p_layer: i64, p_state: i64, p_on: i64, p_ease: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_state: i64 = p_state;
    l_on: i64 = p_on;
    l_ease: i64 = p_ease;
    jfm := jr_enter();
    jbody: {
        jsw_1: {
            jswitch_1 := jr_own(GDFlash__uget_kind(this)); defer jr_ldrop(&jswitch_1); jr_tpop(jfm);
            if jr_seq(jswitch_1, jr_str("Flash")) {
                jm_setVisible_1(l_layer, jb(l_on != GDFlash__uget_original(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_1; }
            } else if jr_seq(jswitch_1, jr_str("FlashColor")) {
                jsetf_basicColor((jx(jgetf_gdObject(l_layer)) or_break jbody), (GDFlash__uget_tint(this) if jt(l_on) else GDFlash__uget_color(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setBasicColor_1(l_layer, (jx(jgetf_basicColor(jgetf_gdObject(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_1; }
            } else if jr_seq(jswitch_1, jr_str("FlashOpacity")) {
                jsetf_opacity((jx(jgetf_gdObject(l_layer)) or_break jbody), jd2f((jd(jf(GDFlash__uget_opacity(this)) + jf(jd(jf((jd(jf(GDFlash__uget_target(this)) - jf(GDFlash__uget_opacity(this))))) * jf(l_ease)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_layer, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_1; }
            } else if jr_seq(jswitch_1, jr_str("FlashEffect")) {
                jm_put_2((jx(jm_effects_1(l_state, l_layer)) or_break jbody), GDFlash__uget_effect(this), (jx(jr_strOfBool(jb(l_on != GDFlash__uget_original(this)))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_1; }
            }
        }
    }
    return 0;
}

