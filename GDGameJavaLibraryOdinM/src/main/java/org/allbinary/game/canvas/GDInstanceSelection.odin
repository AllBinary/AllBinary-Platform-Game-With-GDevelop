// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.IdentityHashMap
// jimport java.util.Random
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject

// jclass GDInstanceSelection extends Object
// jfield GDInstanceSelection members
// jref GDInstanceSelection members
GDInstanceSelection__sinit: i64 = 0;
GDInstanceSelection__clinit :: proc() -> i64 {
    if GDInstanceSelection__sinit != 0 { return jr_classInitAgain(GDInstanceSelection__sinit, "org.allbinary.game.canvas.GDInstanceSelection"); }
    GDInstanceSelection__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDInstanceSelection__sinit = 2; }
    return 0;
}
GDInstanceSelection__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDInstanceSelection__uset_members(this, IdentityHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDInstanceSelection__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDInstanceSelection__initFields(this);
}
GDInstanceSelection__new_0 :: proc() -> i64 {
    if GDInstanceSelection__sinit != 1 { GDInstanceSelection__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDInstanceSelection, jsize_GDInstanceSelection);
    GDInstanceSelection__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDInstanceSelection__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDInstanceSelection__uget_members(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstanceSelection__m_include_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        jm_put_2(GDInstanceSelection__uget_members(this), l_layer, Boolean__sget_TRUE());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstanceSelection__m_includes_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_1(GDInstanceSelection__uget_members(this), l_layer)) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstanceSelection__m_consider_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstanceSelection__uget_members(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDInstanceSelection__uget_members(this), l_layer, Boolean__sget_FALSE());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstanceSelection__m_restrict_1 :: proc(this: i64, p_layers: i64) -> i64 {
    l_layers: i64 = p_layers;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = ji(jm_size_0(l_layers) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_equals_1(Boolean__sget_FALSE(), (jx(jm_get_1(GDInstanceSelection__uget_members(this), l_layer)) or_break jbody))) or_break jbody)), jfm) {
                jm_removeAt_1(l_layers, l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDInstanceSelection__m_choose_2 :: proc(this: i64, p_layers: i64, p_random: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_random: i64 = p_random;
    jfm := jr_enter();
    jbody: {
        l_live: i64 = 0;
        if true {
            jiterable_2 := jr_own(l_layers); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_consider_1(this, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))), jfm) {
                l_live = ji(l_live + 1);
            }
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_live == 0)), jfm) {
            { return 0; }
        }
        l_index: i64 = jm_nextInt_1(l_random, l_live);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_3 := jr_own(l_layers); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))) && jt(jb(jr_postdec(&l_index) == 0)))), jfm) {
                jm_include_1(this, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDInstanceSelection__m_facing_4 :: proc(this: i64, p_subjects: i64, p_targets: i64, p_tolerance: i64, p_inverted: i64) -> i64 {
    l_subjects: i64 = p_subjects;
    l_targets: i64 = p_targets;
    l_tolerance: i64 = p_tolerance;
    l_inverted: i64 = p_inverted;
    jfm := jr_enter();
    jbody: {
        l_matched: i64 = 0;
        if jr_tv(jt(jnot(l_inverted)), jfm) {
            if true {
                jiterable_4 := jr_own(l_targets); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
                jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                    l_layer: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_consider_1(this, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
        }
        if true {
            jiterable_5 := jr_own(l_subjects); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
            jiterator_5 := jr_own(jm_iterator_0(jiterable_5)); defer jr_ldrop(&jiterator_5); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_5), jfm) != 0 {
                l_first: i64 = jr_own(jm_next_0(jiterator_5)); defer jr_ldrop(&l_first); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_consider_1(this, l_first);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_first)) or_break jbody)), jfm) {
                { continue; }
            }
            l_subject: i64 = jr_own(jgetf_gdObject(l_first)); defer jr_ldrop(&l_subject);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = jd(jf(jl2d(jm_X_0(l_subject))) + jf(jd(jf(jl2d(jgetf_width(l_subject))) * jf(jd(0.5)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jd(jf(jl2d(jm_Y_0(l_subject))) + jf(jd(jf(jl2d(jgetf_height(l_subject))) * jf(jd(0.5)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_any: i64 = 0;
            if true {
                jiterable_6 := jr_own(l_targets); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
                jiterator_6 := jr_own(jm_iterator_0(jiterable_6)); defer jr_ldrop(&jiterator_6); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_6), jfm) != 0 {
                    l_second: i64 = jr_own(jm_next_0(jiterator_6)); defer jr_ldrop(&l_second); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(l_first == l_second)) || jt((jx(jm_isDestroyed_0(l_second)) or_break jbody)))), jfm) {
                    { continue; }
                }
                l_target: i64 = jr_own(jgetf_gdObject(l_second)); defer jr_ldrop(&l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dx: i64 = jd(jf(jd(jf(jl2d(jm_X_0(l_target))) + jf(jd(jf(jl2d(jgetf_width(l_target))) * jf(jd(0.5)))))) - jf(l_x));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dy: i64 = jd(jf(jd(jf(jl2d(jm_Y_0(l_target))) + jf(jd(jf(jl2d(jgetf_height(l_target))) * jf(jd(0.5)))))) - jf(l_y));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_angle: i64 = Math__s_toDegrees_1(Math__s_atan2_2(l_dy, l_dx));
                jr_tpop(jfm);
                l_delta: i64 = Math__s_IEEEremainder_2(jd(jf(jl2d(jm_Angle_0(l_subject))) - jf(l_angle)), jd(360.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jf(jr_dabs(l_delta)) <= jf(jd(jf(l_tolerance) * jf(jd(0.5)))))), jfm) {
                    l_any = 1;
                    jr_tpop(jfm);
                    if jr_tv(jt(jnot(l_inverted)), jfm) {
                        jm_include_1(this, l_second);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_any != l_inverted)), jfm) {
                jm_include_1(this, l_first);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_matched = 1;
                jr_tpop(jfm);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_matched, jfm); }
    }
    return 0;
}

