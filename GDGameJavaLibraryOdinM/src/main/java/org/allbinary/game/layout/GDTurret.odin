// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDTurret extends Object
// jfield GDTurret name minimum maximum speedMax acceleration deceleration rotate origin angle speed clockwise counterClockwise moved
// jref GDTurret name
// jprivate GDTurret limit_1
// jprivate GDTurret target_3
GDTurret__sinit: i64 = 0;
GDTurret__clinit :: proc() -> i64 {
    if GDTurret__sinit != 0 { return jr_classInitAgain(GDTurret__sinit, "org.allbinary.game.layout.GDTurret"); }
    GDTurret__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDTurret__sinit = 2; }
    return 0;
}
GDTurret__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTurret__init_7 :: proc(this: i64, p_name: i64, p_minimum: i64, p_maximum: i64, p_speedMax: i64, p_acceleration: i64, p_deceleration: i64, p_rotate: i64) -> i64 {
    l_name: i64 = p_name;
    l_minimum: i64 = p_minimum;
    l_maximum: i64 = p_maximum;
    l_speedMax: i64 = p_speedMax;
    l_acceleration: i64 = p_acceleration;
    l_deceleration: i64 = p_deceleration;
    l_rotate: i64 = p_rotate;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDTurret__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDTurret__uset_name(this, l_name);
        jr_tpop(jfm);
        GDTurret__uset_minimum(this, l_minimum);
        jr_tpop(jfm);
        GDTurret__uset_maximum(this, l_maximum);
        jr_tpop(jfm);
        GDTurret__uset_speedMax(this, l_speedMax);
        jr_tpop(jfm);
        GDTurret__uset_acceleration(this, l_acceleration);
        jr_tpop(jfm);
        GDTurret__uset_deceleration(this, l_deceleration);
        jr_tpop(jfm);
        GDTurret__uset_rotate(this, l_rotate);
        jr_tpop(jfm);
        GDTurret__uset_angle(this, (jx(jm_limit_1(this, jd(jf((jd(jf(l_minimum) + jf(l_maximum)))) / jf(jd(2.0))))) or_break jbody));
        jr_tpop(jfm);
        GDTurret__uset_origin(this, jd(jf(jd(jf((jd(jf(l_minimum) + jf(l_maximum)))) / jf(jd(2.0)))) - jf(jd(180.0))));
        jr_tpop(jfm);
    }
    return 0;
}
GDTurret__new_7 :: proc(p_name: i64, p_minimum: i64, p_maximum: i64, p_speedMax: i64, p_acceleration: i64, p_deceleration: i64, p_rotate: i64) -> i64 {
    if GDTurret__sinit != 1 { GDTurret__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTurret, jsize_GDTurret);
    GDTurret__init_7(this, p_name, p_minimum, p_maximum, p_speedMax, p_acceleration, p_deceleration, p_rotate);
    if jexc != 0 { return 0; }
    return this;
}
GDTurret__s_degrees_1 :: proc(p_value: i64) -> i64 {
    if GDTurret__sinit != 1 { GDTurret__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jd(jf(l_value) - jf(jd(jf(jd(360.0)) * jf(Math__s_floor_1(jd(jf(l_value) / jf(jd(360.0)))))))), jfm); }
    return 0;
}
GDTurret__m_limit_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        if jr_tv(jt(jb(jf(GDTurret__uget_minimum(this)) == jf(GDTurret__uget_maximum(this)))), jfm) {
            { return jr_tv(GDTurret__s_degrees_1(l_value), jfm); }
        }
        if jr_tv(jt(jb(jf(GDTurret__uget_minimum(this)) < jf(GDTurret__uget_maximum(this)))), jfm) {
            { return jr_tv(jr_dmax(GDTurret__uget_minimum(this), jr_dmin(GDTurret__uget_maximum(this), l_value)), jfm); }
        }
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDTurret__m_target_3 :: proc(this: i64, p_anyType: i64, p_x: i64, p_y: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_direction: i64 = Math__s_toDegrees_1(Math__s_atan2_2(jd(jf(l_y) - jf((jx(jl2d(jm_Y_0(l_anyType))) or_break jbody))), jd(jf(l_x) - jf(jl2d(jm_X_0(l_anyType))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jd(jf(GDTurret__uget_origin(this)) + jf(GDTurret__s_degrees_1(jd(jf(l_direction) - jf(GDTurret__uget_origin(this)))))), jfm); }
    }
    return 0;
}
GDTurret__m_angle_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDTurret__uget_angle(this), jfm); }
    return 0;
}
GDTurret__m_moving_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDTurret__uget_moved(this), jfm); }
    return 0;
}
GDTurret__m_moveClockwise_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDTurret__uset_clockwise(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDTurret__m_moveCounterClockwise_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDTurret__uset_counterClockwise(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDTurret__m_moveToward_4 :: proc(this: i64, p_anyType: i64, p_x: i64, p_y: i64, p_margin: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_margin: i64 = p_margin;
    jfm := jr_enter();
    jbody: {
        l_target: i64 = jm_target_3(this, l_anyType, l_x, l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf(GDTurret__uget_minimum(this)) < jf(GDTurret__uget_maximum(this)))), jfm) {
            if jr_tv(jt(jb(jf(GDTurret__uget_angle(this)) > jf(jd(jf(l_target) + jf(l_margin))))), jfm) {
                jm_moveCounterClockwise_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jf(GDTurret__uget_angle(this)) < jf(jd(jf(l_target) - jf(l_margin))))), jfm) {
                jm_moveClockwise_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jf(GDTurret__uget_minimum(this)) == jf(GDTurret__uget_maximum(this)))), jfm) {
            if jr_tv(jt(jb(jf((jx(GDTurret__s_degrees_1(jd(jf(jd(jf(jd(180.0)) + jf(l_target))) - jf(GDTurret__uget_angle(this))))) or_break jbody)) < jf(jd(jf(jd(180.0)) - jf(l_margin))))), jfm) {
                jm_moveCounterClockwise_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jf((jx(GDTurret__s_degrees_1(jd(jf(jd(jf(jd(180.0)) + jf(GDTurret__uget_angle(this)))) - jf(l_target)))) or_break jbody)) < jf(jd(jf(jd(180.0)) - jf(l_margin))))), jfm) {
                jm_moveClockwise_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDTurret__m_aimToward_3 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        jm_aim_2(this, l_layer, (jx(jm_target_3(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), l_x, l_y)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTurret__m_aim_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        GDTurret__uset_angle(this, (jx(jm_limit_1(this, l_value)) or_break jbody));
        jr_tpop(jfm);
        if jr_tv(jt(GDTurret__uget_rotate(this)), jfm) {
            jm_setAngle_2((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_i16(jr_d2i(GDTurret__uget_angle(this))), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDTurret__m_step_2 :: proc(this: i64, p_layer: i64, p_elapsedMillis: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_elapsedMillis: i64 = p_elapsedMillis;
    jfm := jr_enter();
        l_seconds: i64 = jd(jf(jl2d(l_elapsedMillis)) / jf(jd(1000.0)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(GDTurret__uget_clockwise(this) == GDTurret__uget_counterClockwise(this))), jfm) {
            if jr_tv(jt(jb(jf(GDTurret__uget_speed(this)) > jf(jd(0.0)))), jfm) {
                GDTurret__uset_speed(this, jr_dmax(jd(0.0), jd(jf(GDTurret__uget_speed(this)) - jf(jd(jf(GDTurret__uget_deceleration(this)) * jf(l_seconds))))));
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(jf(GDTurret__uget_speed(this)) < jf(jd(0.0)))), jfm) {
                GDTurret__uset_speed(this, jr_dmin(jd(0.0), jd(jf(GDTurret__uget_speed(this)) + jf(jd(jf(GDTurret__uget_deceleration(this)) * jf(l_seconds))))));
                jr_tpop(jfm);
            }
        } else {
            GDTurret__uset_speed(this, jd(jf(GDTurret__uget_speed(this)) + jf(jd(jf(((GDTurret__uget_acceleration(this) if jt(GDTurret__uget_clockwise(this)) else jd(-jf(GDTurret__uget_acceleration(this)))))) * jf(l_seconds)))));
            jr_tpop(jfm);
            GDTurret__uset_speed(this, jr_dmax(jd(-jf(GDTurret__uget_speedMax(this))), jr_dmin(GDTurret__uget_speedMax(this), GDTurret__uget_speed(this))));
            jr_tpop(jfm);
        }
        jm_aim_2(this, l_layer, jd(jf(GDTurret__uget_angle(this)) + jf(jd(jf(GDTurret__uget_speed(this)) * jf(l_seconds)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDTurret__uset_moved(this, jb(jf(GDTurret__uget_speed(this)) != jf(jd(0.0))));
        jr_tpop(jfm);
        GDTurret__uset_clockwise(this, 0);
        jr_tpop(jfm);
        GDTurret__uset_counterClockwise(this, 0);
        jr_tpop(jfm);
    return 0;
}

