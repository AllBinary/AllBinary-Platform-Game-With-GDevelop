// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.util.BasicArrayList

// jclass GDPanelControls extends Object
// jfield GDPanelControls values pending
// jref GDPanelControls values pending
GDPanelControls__sinit: i64 = 0;
GDPanelControls__clinit :: proc() -> i64 {
    if GDPanelControls__sinit != 0 { return jr_classInitAgain(GDPanelControls__sinit, "org.allbinary.game.canvas.GDPanelControls"); }
    GDPanelControls__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPanelControls__sinit = 2; }
    return 0;
}
GDPanelControls__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDPanelControls__uset_values(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPanelControls__uset_pending(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPanelControls__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPanelControls__initFields(this);
}
GDPanelControls__new_0 :: proc() -> i64 {
    if GDPanelControls__sinit != 1 { GDPanelControls__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPanelControls, jsize_GDPanelControls);
    GDPanelControls__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPanelControls__m_update_6 :: proc(this: i64, p_state: i64, p_sliders: i64, p_min: i64, p_max: i64, p_step: i64, p_initial: i64) -> i64 {
    l_state: i64 = p_state;
    l_sliders: i64 = p_sliders;
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    l_step: i64 = p_step;
    l_initial: i64 = p_initial;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_sliders)) or_break jbody))), jfm) { break; }
            l_slider: i64 = jr_own(jm_get_1(l_sliders, l_i)); defer jr_ldrop(&l_slider);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPanelControls__uget_values(this), l_slider)) or_break jbody))), jfm) {
                l_range: i64 = jr_own(Range__new_3(l_min, l_max, l_step)); defer jr_ldrop(&l_range);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_2(GDPanelControls__uget_values(this), l_slider, l_range);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_assign_2(l_range, l_slider, ((jx(jm_doubleValue_0(jm_remove_1(GDPanelControls__uget_pending(this), l_slider))) or_break jbody) if jt((jx(jm_containsKey_1(GDPanelControls__uget_pending(this), l_slider)) or_break jbody)) else l_initial));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_range: i64 = jr_own(jm_get_1(GDPanelControls__uget_values(this), l_slider)); defer jr_ldrop(&l_range);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_enabled_2(l_state, l_slider, jr_str("PanelSpriteSlider"))) or_break jbody))), jfm) {
                if jr_tv(jt(jb(jm_Value_0(l_slider) != (jx(jgetf_percent(l_range)) or_break jbody))), jfm) {
                    jm_setValue_1(l_slider, (jx(jgetf_percent(l_range)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { continue; }
            }
            if jr_tv(jt((jx(jm_pressing_1(l_state, l_slider)) or_break jbody)), jfm) {
                l_x: i64 = jm_pressingX_1(l_state, l_slider);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_width: i64 = jr_lmax(1, ji((jx(jm_getX2_0(l_slider)) or_break jbody) - jm_getXP_0(l_slider)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_assign_2(l_range, l_slider, jd(jf(l_min) + jf(jd(jf(jd(jf((jd(jf(l_max) - jf(l_min)))) * jf(jl2d((ji(l_x - (jx(jm_getXP_0(l_slider)) or_break jbody))))))) / jf(jl2d(l_width))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jm_Value_0(l_slider) != (jx(jgetf_percent(l_range)) or_break jbody))), jfm) {
                jm_assign_2(l_range, l_slider, jd(jf(l_min) + jf(jd(jf(jd(jf((jd(jf(l_max) - jf(l_min)))) * jf((jx(jl2d(jm_Value_0(l_slider))) or_break jbody)))) / jf(jd(100.0))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDPanelControls__m_set_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDPanelControls__uget_values(this), l_layer)) or_break jbody)), jfm) {
            jm_assign_2((jx(jm_get_1(GDPanelControls__uget_values(this), l_layer)) or_break jbody), l_layer, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_put_2(GDPanelControls__uget_pending(this), l_layer, Double__s_valueOf_1(l_value));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPanelControls__m_get_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jgetf_value(jm_get_1(GDPanelControls__uget_values(this), l_layer)) if jt((jx(jm_containsKey_1(GDPanelControls__uget_values(this), l_layer)) or_break jbody)) else jl2d(jm_Value_0(l_layer))), jfm); }
    }
    return 0;
}
GDPanelControls__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDPanelControls__uget_values(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPanelControls__uget_pending(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

// jclass Range extends Object
// jfield Range min max step value percent
// jouter Range GDPanelControls
Range__sinit: i64 = 0;
Range__clinit :: proc() -> i64 {
    if Range__sinit != 0 { return jr_classInitAgain(Range__sinit, "org.allbinary.game.canvas.GDPanelControls$Range"); }
    Range__sinit = 1;
    Object__clinit();
    if jexc != 0 { Range__sinit = 2; }
    return 0;
}
Range__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Range__init_3 :: proc(this: i64, p_min: i64, p_max: i64, p_step: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    l_step: i64 = p_step;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Range__initFields(this);
    jfm := jr_enter();
            Range__uset_min(this, l_min);
            jr_tpop(jfm);
            Range__uset_max(this, l_max);
            jr_tpop(jfm);
            Range__uset_step(this, l_step);
            jr_tpop(jfm);
    return 0;
}
Range__new_3 :: proc(p_min: i64, p_max: i64, p_step: i64) -> i64 {
    if Range__sinit != 1 { Range__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Range, jsize_Range);
    Range__init_3(this, p_min, p_max, p_step);
    if jexc != 0 { return 0; }
    return this;
}
Range__m_assign_2 :: proc(this: i64, p_layer: i64, p_input: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_input: i64 = p_input;
    jfm := jr_enter();
            l_normalized: i64 = (jd(jf(Range__uget_min(this)) + jf(jd(jf(jl2d(Math__s_round_1(jd(jf((jd(jf(l_input) - jf(Range__uget_min(this))))) / jf(Range__uget_step(this)))))) * jf(Range__uget_step(this))))) if jt(jb(jf(Range__uget_step(this)) > jf(jd(0.0)))) else l_input);
            jr_tpop(jfm);
            Range__uset_value(this, jr_dmax(Range__uget_min(this), jr_dmin(Range__uget_max(this), l_normalized)));
            jr_tpop(jfm);
            Range__uset_percent(this, (ji(Math__s_round_1(jd(jf(jd(jf((jd(jf(Range__uget_value(this)) - jf(Range__uget_min(this))))) * jf(jd(100.0)))) / jf((jd(jf(Range__uget_max(this)) - jf(Range__uget_min(this)))))))) if jt(jb(jf(Range__uget_max(this)) > jf(Range__uget_min(this)))) else 0));
            jr_tpop(jfm);
            jm_setValue_1(l_layer, Range__uget_percent(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    return 0;
}

