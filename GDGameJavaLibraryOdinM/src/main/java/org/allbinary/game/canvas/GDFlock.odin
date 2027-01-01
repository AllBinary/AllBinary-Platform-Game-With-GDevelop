// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.IdentityHashMap
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.util.BasicArrayList

// jclass GDFlock extends Object
// jfield GDFlock flock stepped birds
// jref GDFlock flock stepped birds
// jprivate GDFlock bird_1
GDFlock__sinit: i64 = 0;
GDFlock__clinit :: proc() -> i64 {
    if GDFlock__sinit != 0 { return jr_classInitAgain(GDFlock__sinit, "org.allbinary.game.canvas.GDFlock"); }
    GDFlock__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDFlock__sinit = 2; }
    return 0;
}
GDFlock__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDFlock__uset_flock(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDFlock__uset_stepped(this, IdentityHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDFlock__uset_birds(this, jr_newArrayR(0));
    jr_tpop(jfm);
    return 0;
}
GDFlock__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDFlock__initFields(this);
}
GDFlock__new_0 :: proc() -> i64 {
    if GDFlock__sinit != 1 { GDFlock__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDFlock, jsize_GDFlock);
    GDFlock__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDFlock__m_bird_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDFlock__uget_flock(this), l_layer)) or_break jbody))), jfm) {
            l_bird: i64 = jr_own(Bird__new_0()); defer jr_ldrop(&l_bird);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_x(l_bird, (jx(jl2d(jm_getXP_0(l_layer))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_y(l_bird, (jx(jl2d(jm_getYP_0(l_layer))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDFlock__uget_flock(this), l_layer, l_bird);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDFlock__uget_flock(this), l_layer), jfm); }
    }
    return 0;
}
GDFlock__m_set_3 :: proc(this: i64, p_layer: i64, p_key: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_key: i64 = p_key;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        l_bird: i64 = jr_own(jm_bird_1(this, l_layer)); defer jr_ldrop(&l_bird);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_changed(l_bird, ((jx(jgetf_changed(l_bird)) or_break jbody) | (jx(GDFlock__s_settingMask_1(l_key)) or_break jbody)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDFlock__s_apply_3(l_bird, l_key, l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDFlock__s_settingMask_1 :: proc(p_key: i64) -> i64 {
    if GDFlock__sinit != 1 { GDFlock__clinit(); if jexc != 0 { return 0; } }
    l_key: i64 = p_key;
    jfm := jr_enter();
        jsw_2: {
            jswitch_2 := jr_own(l_key); defer jr_ldrop(&jswitch_2); jr_tpop(jfm);
            if jr_seq(jswitch_2, jr_str("MaxSpeed")) {
                { return 1; }
            } else if jr_seq(jswitch_2, jr_str("MaxAcceleration")) {
                { return 2; }
            } else if jr_seq(jswitch_2, jr_str("AlignmentWeight")) {
                { return 4; }
            } else if jr_seq(jswitch_2, jr_str("SeparationWeight")) {
                { return 8; }
            } else if jr_seq(jswitch_2, jr_str("CohesionWeight")) {
                { return 16; }
            } else if jr_seq(jswitch_2, jr_str("AlignmentRadius")) {
                { return 32; }
            } else if jr_seq(jswitch_2, jr_str("SeparationRadius")) {
                { return 64; }
            } else if jr_seq(jswitch_2, jr_str("CohesionRadius")) {
                { return 128; }
            } else {
                { return 0; }
            }
        }
    return 0;
}
GDFlock__m_needsConfiguration_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jnot(jgetf_configured(jm_bird_1(this, l_layer))), jfm); }
    return 0;
}
GDFlock__m_initial_3 :: proc(this: i64, p_layer: i64, p_key: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_key: i64 = p_key;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        l_bird: i64 = jr_own(jm_bird_1(this, l_layer)); defer jr_ldrop(&l_bird);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((((jx(jgetf_changed(l_bird)) or_break jbody) & (jx(GDFlock__s_settingMask_1(l_key)) or_break jbody))) == 0)), jfm) {
            GDFlock__s_apply_3(l_bird, l_key, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDFlock__s_apply_3 :: proc(p_bird: i64, p_key: i64, p_value: i64) -> i64 {
    if GDFlock__sinit != 1 { GDFlock__clinit(); if jexc != 0 { return 0; } }
    l_bird: i64 = jr_own(p_bird); defer jr_ldrop(&l_bird);
    l_key: i64 = p_key;
    l_value: i64 = p_value;
    jfm := jr_enter();
        jsw_3: {
            jswitch_3 := jr_own(l_key); defer jr_ldrop(&jswitch_3); jr_tpop(jfm);
            if jr_seq(jswitch_3, jr_str("MaxSpeed")) {
                jsetf_speed(l_bird, jr_dmax(jd(0.0), l_value));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("MaxAcceleration")) {
                jsetf_acceleration(l_bird, jr_dmax(jd(0.0), l_value));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("AlignmentWeight")) {
                jsetf_alignment(l_bird, l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SeparationWeight")) {
                jsetf_separation(l_bird, l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("CohesionWeight")) {
                jsetf_cohesion(l_bird, l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("AlignmentRadius")) {
                jsetf_alignmentRadius(l_bird, jr_dmax(jd(0.0), l_value));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SeparationRadius")) {
                jsetf_separationRadius(l_bird, jr_dmax(jd(0.0), l_value));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("CohesionRadius")) {
                jsetf_cohesionRadius(l_bird, jr_dmax(jd(0.0), l_value));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_3; }
            }
        }
    return 0;
}
GDFlock__m_seek_3 :: proc(this: i64, p_layer: i64, p_target: i64, p_weight: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_target: i64 = p_target;
    l_weight: i64 = p_weight;
    jfm := jr_enter();
    jbody: {
        jm_seek_4(this, l_layer, jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_target)) or_break jbody))), (jx(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_target)) or_break jbody)))) or_break jbody), l_weight);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDFlock__m_seek_4 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64, p_weight: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_weight: i64 = p_weight;
    jfm := jr_enter();
    jbody: {
        jm_point_3(jm_bird_1(this, l_layer), jd(jf(l_x) - jf(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody))))), jd(jf(l_y) - jf((jx(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) or_break jbody))), l_weight);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDFlock__m_avoid_5 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64, p_radius: i64, p_weight: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_radius: i64 = p_radius;
    l_weight: i64 = p_weight;
    jfm := jr_enter();
    jbody: {
        l_bird: i64 = jr_own(jm_bird_1(this, l_layer)); defer jr_ldrop(&l_bird);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_speed: i64 = Math__s_hypot_2(jgetf_vx(l_bird), jgetf_vy(l_bird));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jf(l_speed) == jf(jd(0.0)))) || jt(jb(jf(l_radius) <= jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        l_dx: i64 = jd(jf(l_x) - jf(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jd(jf(l_y) - jf(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_distance: i64 = jd(jf((jd(jf(jd(jf(jgetf_vy(l_bird)) * jf(l_dx))) - jf(jd(jf(jgetf_vx(l_bird)) * jf(l_dy)))))) / jf(l_speed));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jf(l_distance) > jf(jd(0.0)))) && jt(jb(jf(l_distance) < jf(l_radius))))), jfm) {
            jm_point_3(l_bird, jd(-jf(l_dy)), l_dx, l_weight);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt(jb(jf(l_distance) < jf(jd(0.0)))) && jt(jb(jf(l_distance) > jf(jd(-jf(l_radius))))))), jfm) {
            jm_point_3(l_bird, l_dy, jd(-jf(l_dx)), l_weight);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDFlock__m_step_4 :: proc(this: i64, p_layers: i64, p_frame: i64, p_elapsed: i64, p_rotate: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_frame: i64 = p_frame;
    l_elapsed: i64 = p_elapsed;
    l_rotate: i64 = p_rotate;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(jm_containsKey_1(GDFlock__uget_stepped(this), l_layers)) or_break jbody)) && jt(jb((jx(jm_longValue_0(jm_get_1(GDFlock__uget_stepped(this), l_layers))) or_break jbody) == l_frame)))), jfm) {
            { return 0; }
        }
        jm_put_2(GDFlock__uget_stepped(this), l_layers, Long__s_valueOf_1(l_frame));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_size_0(l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jr_alen(GDFlock__uget_birds(this))) or_break jbody) < l_size)), jfm) {
            GDFlock__uset_birds(this, (jx(jr_newArrayR(l_size)) or_break jbody));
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
                if !jr_tv(jt(jb(l_i < l_size)), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bird: i64 = jr_own(jm_bird_1(this, l_layer)); defer jr_ldrop(&l_bird);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jm_getXP_0(l_layer) != Math__s_round_1((jx(jgetf_x(l_bird)) or_break jbody)))), jfm) {
                jsetf_x(l_bird, (jx(jl2d(jm_getXP_0(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jm_getYP_0(l_layer) != Math__s_round_1((jx(jgetf_y(l_bird)) or_break jbody)))), jfm) {
                jsetf_y(l_bird, (jx(jl2d(jm_getYP_0(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jsetf_rotate(l_bird, l_rotate);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_configured(l_bird, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDFlock__uget_birds(this), l_i, l_bird);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_i < l_size)), jfm) { break; }
            jm_steer_2((jx(jr_aget(GDFlock__uget_birds(this), l_i)) or_break jbody), GDFlock__uget_birds(this), l_size);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_seconds: i64 = jd(jf(jl2d(jr_lmax(0, l_elapsed))) * jf(jd(0.001)));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_6 := true;
            for {
                if !jfirst_6 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_6 = false;
                if !jr_tv(jt(jb(l_i < l_size)), jfm) { break; }
            jm_move_2((jx(jr_aget(GDFlock__uget_birds(this), l_i)) or_break jbody), (jx(jm_get_1(l_layers, l_i)) or_break jbody), l_seconds);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDFlock__m_remove_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        jm_remove_1(GDFlock__uget_flock(this), l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDFlock__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDFlock__uget_flock(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDFlock__uget_stepped(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDFlock__uset_birds(this, jr_newArrayR(0));
        jr_tpop(jfm);
    return 0;
}

// jclass Bird extends Object
// jfield Bird x y vx vy ax ay requestX requestY speed acceleration cohesion separation alignment cohesionRadius separationRadius alignmentRadius rotate configured changed
// jouter Bird GDFlock
Bird__sinit: i64 = 0;
Bird__clinit :: proc() -> i64 {
    if Bird__sinit != 0 { return jr_classInitAgain(Bird__sinit, "org.allbinary.game.canvas.GDFlock$Bird"); }
    Bird__sinit = 1;
    Object__clinit();
    if jexc != 0 { Bird__sinit = 2; }
    return 0;
}
Bird__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Bird__uset_speed(this, jd(360.0));
    jr_tpop(jfm);
    Bird__uset_acceleration(this, jd(360.0));
    jr_tpop(jfm);
    Bird__uset_cohesion(this, jd(1.0));
    jr_tpop(jfm);
    Bird__uset_separation(this, jd(10.0));
    jr_tpop(jfm);
    Bird__uset_alignment(this, jd(1.0));
    jr_tpop(jfm);
    Bird__uset_cohesionRadius(this, jd(64.0));
    jr_tpop(jfm);
    Bird__uset_separationRadius(this, jd(32.0));
    jr_tpop(jfm);
    Bird__uset_alignmentRadius(this, jd(48.0));
    jr_tpop(jfm);
    Bird__uset_rotate(this, 1);
    jr_tpop(jfm);
    return 0;
}
Bird__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Bird__initFields(this);
}
Bird__new_0 :: proc() -> i64 {
    if Bird__sinit != 1 { Bird__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Bird, jsize_Bird);
    Bird__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Bird__m_point_3 :: proc(this: i64, p_dx: i64, p_dy: i64, p_weight: i64) -> i64 {
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    l_weight: i64 = p_weight;
    jfm := jr_enter();
            l_length: i64 = Math__s_hypot_2(l_dx, l_dy);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(l_length) > jf(jd(0.0)))), jfm) {
                Bird__uset_requestX(this, jd(jf(Bird__uget_requestX(this)) + jf(jd(jf(jd(jf(l_weight) * jf(l_dx))) / jf(l_length)))));
                jr_tpop(jfm);
                Bird__uset_requestY(this, jd(jf(Bird__uget_requestY(this)) + jf(jd(jf(jd(jf(l_weight) * jf(l_dy))) / jf(l_length)))));
                jr_tpop(jfm);
            }
    return 0;
}
Bird__m_steer_2 :: proc(this: i64, p_neighbors: i64, p_size: i64) -> i64 {
    l_neighbors: i64 = p_neighbors;
    l_size: i64 = p_size;
    jfm := jr_enter();
            l_separateX: i64 = jd(0.0);
            l_separateY: i64 = jd(0.0);
            l_alignX: i64 = jd(0.0);
            l_alignY: i64 = jd(0.0);
            l_gatherX: i64 = jd(0.0);
            l_gatherY: i64 = jd(0.0);
            l_close: i64 = jd(jf(Bird__uget_separationRadius(this)) * jf(Bird__uget_separationRadius(this)));
            jr_tpop(jfm);
            l_parallel: i64 = jd(jf(Bird__uget_alignmentRadius(this)) * jf(Bird__uget_alignmentRadius(this)));
            jr_tpop(jfm);
            l_gather: i64 = jd(jf(Bird__uget_cohesionRadius(this)) * jf(Bird__uget_cohesionRadius(this)));
            jr_tpop(jfm);
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_i < l_size)), jfm) { break; }
                l_other: i64 = jr_own(jr_aget(l_neighbors, l_i)); defer jr_ldrop(&l_other);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_other == this)), jfm) {
                    { continue; }
                }
                l_dx: i64 = jd(jf(jgetf_x(l_other)) - jf(Bird__uget_x(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dy: i64 = jd(jf(jgetf_y(l_other)) - jf(Bird__uget_y(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_distance: i64 = jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy))));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jt(jb(jf(l_distance) < jf(l_close))) && jt(jb(jf(l_distance) > jf(jd(0.0)))))), jfm) {
                    l_separateX = jd(jf(l_separateX) - jf(jd(jf(l_dx) / jf(l_distance))));
                    jr_tpop(jfm);
                    l_separateY = jd(jf(l_separateY) - jf(jd(jf(l_dy) / jf(l_distance))));
                    jr_tpop(jfm);
                }
                if jr_tv(jt(jb(jf(l_distance) < jf(l_parallel))), jfm) {
                    l_alignX = jd(jf(l_alignX) + jf(jgetf_vx(l_other)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_alignY = jd(jf(l_alignY) + jf(jgetf_vy(l_other)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jb(jf(l_distance) < jf(l_gather))), jfm) {
                    l_gatherX = jd(jf(l_gatherX) + jf(l_dx));
                    jr_tpop(jfm);
                    l_gatherY = jd(jf(l_gatherY) + jf(l_dy));
                    jr_tpop(jfm);
                }
                }
            }
            jm_point_3(this, l_separateX, l_separateY, Bird__uget_separation(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_point_3(this, l_alignX, l_alignY, Bird__uget_alignment(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_point_3(this, l_gatherX, l_gatherY, Bird__uget_cohesion(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_desired: i64 = Math__s_hypot_2(Bird__uget_requestX(this), Bird__uget_requestY(this));
            jr_tpop(jfm);
            l_factor: i64 = (jd(jf(Bird__uget_speed(this)) / jf(l_desired)) if jt(jb(jf(l_desired) > jf(jd(0.0)))) else jd(0.0));
            jr_tpop(jfm);
            Bird__uset_ax(this, jd(jf(jd(jf(Bird__uget_requestX(this)) * jf(l_factor))) - jf(Bird__uget_vx(this))));
            jr_tpop(jfm);
            Bird__uset_ay(this, jd(jf(jd(jf(Bird__uget_requestY(this)) * jf(l_factor))) - jf(Bird__uget_vy(this))));
            jr_tpop(jfm);
            l_length: i64 = Math__s_hypot_2(Bird__uget_ax(this), Bird__uget_ay(this));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(l_length) > jf(Bird__uget_acceleration(this)))), jfm) {
                Bird__uset_ax(this, jd(jf(Bird__uget_ax(this)) * jf(jd(jf(Bird__uget_acceleration(this)) / jf(l_length)))));
                jr_tpop(jfm);
                Bird__uset_ay(this, jd(jf(Bird__uget_ay(this)) * jf(jd(jf(Bird__uget_acceleration(this)) / jf(l_length)))));
                jr_tpop(jfm);
            }
            Bird__uset_requestX(this, jd(0.0));
            jr_tpop(jfm);
            Bird__uset_requestY(this, jd(0.0));
            jr_tpop(jfm);
    return 0;
}
Bird__m_move_2 :: proc(this: i64, p_layer: i64, p_seconds: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
    jbody: {
            l_oldX: i64 = Bird__uget_vx(this);
            jr_tpop(jfm);
            l_oldY: i64 = Bird__uget_vy(this);
            jr_tpop(jfm);
            Bird__uset_vx(this, jd(jf(Bird__uget_vx(this)) + jf(jd(jf(Bird__uget_ax(this)) * jf(l_seconds)))));
            jr_tpop(jfm);
            Bird__uset_vy(this, jd(jf(Bird__uget_vy(this)) + jf(jd(jf(Bird__uget_ay(this)) * jf(l_seconds)))));
            jr_tpop(jfm);
            l_length: i64 = Math__s_hypot_2(Bird__uget_vx(this), Bird__uget_vy(this));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(l_length) > jf(Bird__uget_speed(this)))), jfm) {
                Bird__uset_vx(this, jd(jf(Bird__uget_vx(this)) * jf(jd(jf(Bird__uget_speed(this)) / jf(l_length)))));
                jr_tpop(jfm);
                Bird__uset_vy(this, jd(jf(Bird__uget_vy(this)) * jf(jd(jf(Bird__uget_speed(this)) / jf(l_length)))));
                jr_tpop(jfm);
            }
            Bird__uset_x(this, jd(jf(Bird__uget_x(this)) + jf(jd(jf(jd(jf((jd(jf(l_oldX) + jf(Bird__uget_vx(this))))) * jf(l_seconds))) * jf(jd(0.5))))));
            jr_tpop(jfm);
            Bird__uset_y(this, jd(jf(Bird__uget_y(this)) + jf(jd(jf(jd(jf((jd(jf(l_oldY) + jf(Bird__uget_vy(this))))) * jf(l_seconds))) * jf(jd(0.5))))));
            jr_tpop(jfm);
            l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setX_b_1(l_anyType, ji(Math__s_round_1(Bird__uget_x(this))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setY_b_1(l_anyType, ji(Math__s_round_1(Bird__uget_y(this))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(Bird__uget_rotate(this)) && jt(jb(jf(l_length) > jf(jd(0.0)))))), jfm) {
                l_heading: i64 = jr_i16(Math__s_floorMod_2(ji(Math__s_round_1(Math__s_toDegrees_1(Math__s_atan2_2(Bird__uget_vy(this), Bird__uget_vx(this))))), 360));
                jr_tpop(jfm);
                if jr_tv(jt(jb((jx(jr_alen(jgetf_worldImage(l_layer))) or_break jbody) > 0)), jfm) {
                    jm_setAngle_1(l_anyType, l_heading);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_setAngle_2(l_anyType, l_heading, l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            jm_updatePosition_0(l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}

