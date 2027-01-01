// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.IdentityHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject

// jclass GDHedgehogMotion extends Object
// jfield GDHedgehogMotion bodies
// jref GDHedgehogMotion bodies
// jprivate GDHedgehogMotion body_1
GDHedgehogMotion__sinit: i64 = 0;
GDHedgehogMotion__clinit :: proc() -> i64 {
    if GDHedgehogMotion__sinit != 0 { return jr_classInitAgain(GDHedgehogMotion__sinit, "org.allbinary.game.canvas.GDHedgehogMotion"); }
    GDHedgehogMotion__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDHedgehogMotion__sinit = 2; }
    return 0;
}
GDHedgehogMotion__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDHedgehogMotion__uset_bodies(this, IdentityHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDHedgehogMotion__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDHedgehogMotion__initFields(this);
}
GDHedgehogMotion__new_0 :: proc() -> i64 {
    if GDHedgehogMotion__sinit != 1 { GDHedgehogMotion__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDHedgehogMotion, jsize_GDHedgehogMotion);
    GDHedgehogMotion__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDHedgehogMotion__m_body_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDHedgehogMotion__uget_bodies(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDHedgehogMotion__uget_bodies(this), l_layer, (jx(Body__new_1(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDHedgehogMotion__uget_bodies(this), l_layer), jfm); }
    }
    return 0;
}
GDHedgehogMotion__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDHedgehogMotion__uget_bodies(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDHedgehogMotion__m_control_2 :: proc(this: i64, p_layer: i64, p_control: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_control: i64 = p_control;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(jr_str("Left"), l_control)) or_break jbody)), jfm) {
            jsetf_left(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Right"), l_control)) or_break jbody)), jfm) {
            jsetf_right(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Jump"), l_control)) or_break jbody)), jfm) {
            jsetf_jump(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDHedgehogMotion__s_approach_3 :: proc(p_value: i64, p_target: i64, p_change: i64) -> i64 {
    if GDHedgehogMotion__sinit != 1 { GDHedgehogMotion__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    l_target: i64 = p_target;
    l_change: i64 = p_change;
    jfm := jr_enter();
        { return jr_tv((jr_dmin(l_target, jd(jf(l_value) + jf(l_change))) if jt(jb(jf(l_value) < jf(l_target))) else jr_dmax(l_target, jd(jf(l_value) - jf(l_change)))), jfm); }
    return 0;
}
GDHedgehogMotion__m_step_17 :: proc(this: i64, p_layer: i64, p_state: i64, p_profile: i64, p_milliseconds: i64, p_name: i64, p_controls: i64, p_gravity: i64, p_jump: i64, p_maxSpeed: i64, p_fallLimit: i64, p_acceleration: i64, p_airAcceleration: i64, p_friction: i64, p_braking: i64, p_jumpReducer: i64, p_originToFoot: i64, p_sensor: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_profile: i64 = p_profile;
    l_milliseconds: i64 = p_milliseconds;
    l_name: i64 = p_name;
    l_controls: i64 = p_controls;
    l_gravity: i64 = p_gravity;
    l_jump: i64 = p_jump;
    l_maxSpeed: i64 = p_maxSpeed;
    l_fallLimit: i64 = p_fallLimit;
    l_acceleration: i64 = p_acceleration;
    l_airAcceleration: i64 = p_airAcceleration;
    l_friction: i64 = p_friction;
    l_braking: i64 = p_braking;
    l_jumpReducer: i64 = p_jumpReducer;
    l_originToFoot: i64 = p_originToFoot;
    l_sensor: i64 = p_sensor;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_foot: i64 = jl2d(jgetf_height(l_anyType));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_controls), jfm) {
            jsetf_left(l_body, ((jx(jgetf_left(l_body)) or_break jbody) | (jx(jm_held_1(l_state, jr_str("Left"))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_right(l_body, ((jx(jgetf_right(l_body)) or_break jbody) | (jx(jm_held_1(l_state, jr_str("Right"))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_jump(l_body, ((jx(jgetf_jump(l_body)) or_break jbody) | (jx(jm_held_1(l_state, jr_str("Space"))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(Math__s_round_1((jx(jgetf_x(l_body)) or_break jbody)) != (jx(jm_getXP_0(l_layer)) or_break jbody))) || jt(jb(Math__s_round_1((jx(jgetf_y(l_body)) or_break jbody)) != (jx(jm_getYP_0(l_layer)) or_break jbody))))), jfm) {
            jsetf_x(l_body, (jx(jl2d(jm_getXP_0(l_layer))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_y(l_body, (jx(jl2d(jm_getYP_0(l_layer))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_grounded(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jgetf_placed(l_body)) or_break jbody))), jfm) {
            jsetf_y(l_body, jd(jf(jgetf_y(l_body)) - jf(jd(jf(l_foot) - jf(l_originToFoot)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_placed(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_direction: i64 = ji(((1 if jt(jgetf_right(l_body)) else 0)) - ((1 if jt(jgetf_left(l_body)) else 0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jgetf_jump(l_body)) or_break jbody))) && jt((jx(jgetf_previousJump(l_body)) or_break jbody)))) && jt(jb(jf((jx(jgetf_vy(l_body)) or_break jbody)) < jf(jd(jf(jd(-jf(l_jump))) * jf(l_jumpReducer))))))), jfm) {
            jsetf_vy(l_body, jd(jf(jd(-jf(l_jump))) * jf(l_jumpReducer)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_steps: i64 = jr_lmax(1, jr_d2i(Math__s_ceil_1(jd(jf(jl2d(jr_lmin(100, l_milliseconds))) / jf(jd(8.0))))));
        jr_tpop(jfm);
        l_dt: i64 = jd(jf(jd(jf(jl2d(jr_lmin(100, l_milliseconds))) * jf(jd(0.001)))) / jf(jl2d(l_steps)));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i < l_steps)), jfm) { break; }
            l_bottom: i64 = jd(jf(jgetf_y(l_body)) + jf(l_foot));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_rate: i64 = (((l_friction if jt(jb(l_direction == 0)) else ((l_braking if jt(jb(jf(jd(jf(jgetf_vx(l_body)) * jf(jl2d(l_direction)))) < jf(jd(0.0)))) else l_acceleration)))) if jt(jgetf_grounded(l_body)) else l_airAcceleration);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_direction != 0)) || jt((jx(jgetf_grounded(l_body)) or_break jbody)))), jfm) {
                jsetf_vx(l_body, (jx(GDHedgehogMotion__s_approach_3((jx(jgetf_vx(l_body)) or_break jbody), jd(jf(jl2d(l_direction)) * jf(l_maxSpeed)), jd(jf(l_rate) * jf(l_dt)))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jt(jb(jt((jx(jgetf_grounded(l_body)) or_break jbody)) && jt((jx(jgetf_jump(l_body)) or_break jbody)))) && jt(jnot((jx(jgetf_previousJump(l_body)) or_break jbody))))), jfm) {
                jsetf_vy(l_body, jd(-jf(l_jump)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_grounded(l_body, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_dx: i64 = jd(jf(jgetf_vx(l_body)) * jf(l_dt));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_x(l_body, jd(jf(jgetf_x(l_body)) + jf(l_dx)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, jr_dmin(l_fallLimit, jd(jf((jx(jgetf_vy(l_body)) or_break jbody)) + jf(jd(jf(l_gravity) * jf(l_dt))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dy: i64 = jd(jf(jgetf_vy(l_body)) * jf(l_dt));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_snap: i64 = (jr_dmax(jd(3.0), jd(jf(jr_dabs(l_dx)) + jf(jd(1.0)))) if jt(jgetf_grounded(l_body)) else jd(1.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_surface: i64 = jm_support_4(l_profile, jd(jf((jx(jgetf_x(l_body)) or_break jbody)) + jf(l_sensor)), l_bottom, l_snap, jr_dmax(l_snap, l_dy));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jf((jx(jgetf_vy(l_body)) or_break jbody)) >= jf(jd(0.0)))) && jt((jx(Double__s_isFinite_1(l_surface)) or_break jbody)))), jfm) {
                jsetf_y(l_body, jd(jf(l_surface) - jf(l_foot)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_vy(l_body, jd(0.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_grounded(l_body, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jsetf_grounded(l_body, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_y(l_body, jd(jf(jgetf_y(l_body)) + jf(l_dy)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        jm_setX_b_1(l_anyType, ji(Math__s_round_1((jx(jgetf_x(l_body)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setY_b_1(l_anyType, ji(Math__s_round_1((jx(jgetf_y(l_body)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updatePosition_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_prefix: i64 = jr_own(jr_concat(jr_concat(jr_str("__behavior."), l_name), jr_str("."))); defer jr_ldrop(&l_prefix);
        jr_tpop(jfm);
        jm_set_3(jgetf_variables(l_state), l_anyType, jr_concat(l_prefix, jr_str("GroundSpeed")), (jx(Double__s_valueOf_1(jgetf_vx(l_body))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(jgetf_variables(l_state), l_anyType, jr_concat(l_prefix, jr_str("SpeedX")), (jx(Double__s_valueOf_1(jgetf_vx(l_body))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(jgetf_variables(l_state), l_anyType, jr_concat(l_prefix, jr_str("SpeedY")), (jx(Double__s_valueOf_1(jgetf_vy(l_body))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(jgetf_variables(l_state), l_anyType, jr_concat(l_prefix, jr_str("IsOnFloor")), (jx(Boolean__s_valueOf_1(jgetf_grounded(l_body))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(jgetf_variables(l_state), l_anyType, jr_concat(l_prefix, jr_str("IsJumping")), Boolean__s_valueOf_1(jb(jt(jnot((jx(jgetf_grounded(l_body)) or_break jbody))) && jt(jb(jf((jx(jgetf_vy(l_body)) or_break jbody)) < jf(jd(0.0)))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(jgetf_variables(l_state), l_anyType, jr_concat(l_prefix, jr_str("IsLeftKeyPressed")), (jx(Boolean__s_valueOf_1(jgetf_left(l_body))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(jgetf_variables(l_state), l_anyType, jr_concat(l_prefix, jr_str("IsRightKeyPressed")), (jx(Boolean__s_valueOf_1(jgetf_right(l_body))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_previousJump(l_body, (jx(jgetf_jump(l_body)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_left(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_right(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_jump(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Body extends Object
// jfield Body x y vx vy grounded placed left right jump previousJump
// jouter Body GDHedgehogMotion
Body__sinit: i64 = 0;
Body__clinit :: proc() -> i64 {
    if Body__sinit != 0 { return jr_classInitAgain(Body__sinit, "org.allbinary.game.canvas.GDHedgehogMotion$Body"); }
    Body__sinit = 1;
    Object__clinit();
    if jexc != 0 { Body__sinit = 2; }
    return 0;
}
Body__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Body__init_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Body__initFields(this);
    jfm := jr_enter();
    jbody: {
            Body__uset_x(this, (jx(jl2d(jm_getXP_0(l_layer))) or_break jbody));
            jr_tpop(jfm);
            Body__uset_y(this, (jx(jl2d(jm_getYP_0(l_layer))) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Body__new_1 :: proc(p_layer: i64) -> i64 {
    if Body__sinit != 1 { Body__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Body, jsize_Body);
    Body__init_1(this, p_layer);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Profile extends Object
// jfield Profile edges
// jref Profile edges
// jouter Profile GDHedgehogMotion
// jprivate Profile support_4
Profile__sinit: i64 = 0;
Profile__clinit :: proc() -> i64 {
    if Profile__sinit != 0 { return jr_classInitAgain(Profile__sinit, "org.allbinary.game.canvas.GDHedgehogMotion$Profile"); }
    Profile__sinit = 1;
    Object__clinit();
    if jexc != 0 { Profile__sinit = 2; }
    return 0;
}
Profile__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Profile__uset_edges(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
Profile__init_1 :: proc(this: i64, p_encoded: i64) -> i64 {
    l_encoded: i64 = p_encoded;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Profile__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
            l_index: i64 = 0;
            for jr_tv(jt(jb(l_index < (jx(jm_length_0(l_encoded)) or_break jbody))), jfm) {
                l_edge: i64 = jr_own(jr_newArray(4)); defer jr_ldrop(&l_edge);
                jr_tpop(jfm);
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_2 := true;
                    for {
                        if !jfirst_2 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_2 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_edge)) or_break jbody))), jfm) { break; }
                    l_end: i64 = String__m_indexOfChar_2(l_encoded, 44, l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset(l_edge, l_i, (jx(Integer__s_parseInt_1((jx(jm_substring_2(l_encoded, l_index, l_end)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_index = ji(l_end + 1);
                    jr_tpop(jfm);
                    }
                }
                jm_add_1(Profile__uget_edges(this), l_edge);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}
Profile__new_1 :: proc(p_encoded: i64) -> i64 {
    if Profile__sinit != 1 { Profile__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Profile, jsize_Profile);
    Profile__init_1(this, p_encoded);
    if jexc != 0 { return 0; }
    return this;
}
Profile__m_support_4 :: proc(this: i64, p_x: i64, p_bottom: i64, p_above: i64, p_below: i64) -> i64 {
    l_x: i64 = p_x;
    l_bottom: i64 = p_bottom;
    l_above: i64 = p_above;
    l_below: i64 = p_below;
    jfm := jr_enter();
    jbody: {
            l_nearest: i64 = Double__sget_POSITIVE_INFINITY();
            jr_tpop(jfm);
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(Profile__uget_edges(this))) or_break jbody))), jfm) { break; }
                l_edge: i64 = jr_own(jm_get_1(Profile__uget_edges(this), l_i)); defer jr_ldrop(&l_edge);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jf(l_x) < jf((jx(jl2d(jr_aget(l_edge, 0))) or_break jbody)))) || jt(jb(jf(l_x) >= jf((jx(jl2d(jr_aget(l_edge, 2))) or_break jbody)))))), jfm) {
                    { continue; }
                }
                l_y: i64 = jd(jf(jl2d(jr_aget(l_edge, 1))) + jf(jd(jf(jd(jf((jd(jf(l_x) - jf(jl2d(jr_aget(l_edge, 0)))))) * jf(jl2d((ji(jr_aget(l_edge, 3) - jr_aget(l_edge, 1))))))) / jf(jl2d((ji(jr_aget(l_edge, 2) - jr_aget(l_edge, 0))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jf(jd(jf(l_bottom) - jf(l_above))) <= jf(l_y))) && jt(jb(jf(l_y) <= jf(jd(jf(l_bottom) + jf(l_below))))))), jfm) {
                    l_nearest = jr_dmin(l_nearest, l_y);
                    jr_tpop(jfm);
                }
                }
            }
            { return jr_tv(l_nearest, jfm); }
    }
    return 0;
}

