// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.util.BasicArrayList

// jclass GDEventForces extends Object
// jfield GDEventForces motions
// jref GDEventForces motions
// jprivate GDEventForces advance_5
GDEventForces__sinit: i64 = 0;
GDEventForces__clinit :: proc() -> i64 {
    if GDEventForces__sinit != 0 { return jr_classInitAgain(GDEventForces__sinit, "org.allbinary.game.canvas.GDEventForces"); }
    GDEventForces__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDEventForces__sinit = 2; }
    return 0;
}
GDEventForces__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDEventForces__uset_motions(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDEventForces__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDEventForces__initFields(this);
}
GDEventForces__new_0 :: proc() -> i64 {
    if GDEventForces__sinit != 1 { GDEventForces__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDEventForces, jsize_GDEventForces);
    GDEventForces__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDEventForces__m_setVelocity_3 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_motion: i64 = jr_own(Motion__new_0()); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vx(l_motion, l_x);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vy(l_motion, l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDEventForces__m_add_3 :: proc(this: i64, p_layer: i64, p_degrees: i64, p_speed: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_degrees: i64 = p_degrees;
    l_speed: i64 = p_speed;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            jm_put_2(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(Motion__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vx(l_motion, jd(jf(jgetf_vx(l_motion)) + jf(jd(jf(Math__s_cos_1(Math__s_toRadians_1(l_degrees))) * jf(l_speed)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vy(l_motion, jd(jf(jgetf_vy(l_motion)) + jf(jd(jf(Math__s_sin_1(Math__s_toRadians_1(l_degrees))) * jf(l_speed)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDEventForces__m_speed_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            { return jd(0.0); }
        }
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(Math__s_hypot_2(jgetf_vx(l_motion), jgetf_vy(l_motion)), jfm); }
    }
    return 0;
}
GDEventForces__m_angle_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            { return jr_tv(jl2d(jm_ForceAngle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))), jfm); }
        }
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jr_drem((jd(jf(jd(360.0)) + jf(Math__s_toDegrees_1(Math__s_atan2_2(jgetf_vy(l_motion), jgetf_vx(l_motion)))))), jd(360.0)), jfm); }
    }
    return 0;
}
GDEventForces__m_reflectNormal_3 :: proc(this: i64, p_layer: i64, p_nx: i64, p_ny: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_nx: i64 = p_nx;
    l_ny: i64 = p_ny;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            { return 0; }
        }
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dot: i64 = jd(jf(jd(jf(jgetf_vx(l_motion)) * jf(l_nx))) + jf(jd(jf(jgetf_vy(l_motion)) * jf(l_ny))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf(l_dot) >= jf(jd(0.0)))), jfm) {
            { return 0; }
        }
        jsetf_vx(l_motion, jd(jf(jgetf_vx(l_motion)) - jf(jd(jf(jd(jf(jd(2.0)) * jf(l_dot))) * jf(l_nx)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vy(l_motion, jd(jf(jgetf_vy(l_motion)) - jf(jd(jf(jd(jf(jd(2.0)) * jf(l_dot))) * jf(l_ny)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_xFraction(l_motion, jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_yFraction(l_motion, jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDEventForces__m_reflect_3 :: proc(this: i64, p_layer: i64, p_horizontal: i64, p_sign: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_horizontal: i64 = p_horizontal;
    l_sign: i64 = p_sign;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            { return 0; }
        }
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_horizontal), jfm) {
            jsetf_vx(l_motion, jd(jf(jl2d(l_sign)) * jf(jr_dabs((jx(jgetf_vx(l_motion)) or_break jbody)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_xFraction(l_motion, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jsetf_vy(l_motion, jd(jf(jl2d(l_sign)) * jf(jr_dabs((jx(jgetf_vy(l_motion)) or_break jbody)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_yFraction(l_motion, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDEventForces__m_stop_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        jm_remove_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_StopForce_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDEventForces__m_impulse_4 :: proc(this: i64, p_layer: i64, p_degrees: i64, p_speed: i64, p_elapsed: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_degrees: i64 = p_degrees;
    l_speed: i64 = p_speed;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_elapsed <= 0)) || jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            jm_put_2(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(Motion__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_distance: i64 = jd(jf(jd(jf(l_speed) * jf(jl2d(l_elapsed)))) / jf(jd(1000.0)));
        jr_tpop(jfm);
        jm_advance_5(this, l_layer, l_motion, jd(jf(Math__s_cos_1(Math__s_toRadians_1(l_degrees))) * jf(l_distance)), jd(jf(Math__s_sin_1(Math__s_toRadians_1(l_degrees))) * jf(l_distance)), l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDEventForces__m_component_3 :: proc(this: i64, p_layer: i64, p_horizontal: i64, p_frame: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_horizontal: i64 = p_horizontal;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_motion == 0)), jfm) {
            { return jd(0.0); }
        }
        l_base: i64 = (jgetf_vx(l_motion) if jt(l_horizontal) else jgetf_vy(l_motion));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jgetf_impulseFrame(l_motion)) or_break jbody) != l_frame)), jfm) {
            { return jr_tv(l_base, jfm); }
        }
        { return jr_tv(jd(jf(l_base) + jf(((jgetf_frameX(l_motion) if jt(l_horizontal) else jgetf_frameY(l_motion))))), jfm); }
    }
    return 0;
}
GDEventForces__m_impulseXY_4 :: proc(this: i64, p_layer: i64, p_vx: i64, p_vy: i64, p_elapsed: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_vx: i64 = p_vx;
    l_vy: i64 = p_vy;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
        jm_moveBy_4(this, l_layer, jd(jf(jd(jf(l_vx) * jf(jl2d(l_elapsed)))) / jf(jd(1000.0))), jd(jf(jd(jf(l_vy) * jf(jl2d(l_elapsed)))) / jf(jd(1000.0))), l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDEventForces__m_impulseXY_5 :: proc(this: i64, p_layer: i64, p_vx: i64, p_vy: i64, p_elapsed: i64, p_frame: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_vx: i64 = p_vx;
    l_vy: i64 = p_vy;
    l_elapsed: i64 = p_elapsed;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        jm_impulseXY_4(this, l_layer, l_vx, l_vy, l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jgetf_impulseFrame(l_motion)) or_break jbody) != l_frame)), jfm) {
            jsetf_frameX(l_motion, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_frameY(l_motion, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_impulseFrame(l_motion, l_frame);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_frameX(l_motion, jd(jf(jgetf_frameX(l_motion)) + jf(l_vx)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_frameY(l_motion, jd(jf(jgetf_frameY(l_motion)) + jf(l_vy)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDEventForces__m_moveBy_4 :: proc(this: i64, p_layer: i64, p_dx: i64, p_dy: i64, p_elapsed: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            jm_put_2(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(Motion__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_advance_5(this, l_layer, (jx(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody), l_dx, l_dy, l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDEventForces__m_rotate_2 :: proc(this: i64, p_layer: i64, p_degrees: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_degrees: i64 = p_degrees;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            jm_put_2(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(Motion__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_angleFraction(l_motion, jd(jf(jgetf_angleFraction(l_motion)) + jf(l_degrees)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_turn: i64 = ji(Math__s_round_1(jgetf_angleFraction(l_motion)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_angleFraction(l_motion, jd(jf(jgetf_angleFraction(l_motion)) - jf(jl2d(l_turn))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_turn != 0)), jfm) {
            jm_setAngle_2(jgetf_gdObject(l_layer), jr_i16((ji((jx(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody) + l_turn))), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDEventForces__m_advance_5 :: proc(this: i64, p_layer: i64, p_motion: i64, p_x: i64, p_y: i64, p_elapsed: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_motion: i64 = jr_own(p_motion); defer jr_ldrop(&l_motion);
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        jsetf_xFraction(l_motion, jd(jf(jgetf_xFraction(l_motion)) + jf(l_x)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_yFraction(l_motion, jd(jf(jgetf_yFraction(l_motion)) + jf(l_y)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dx: i64 = ji(Math__s_round_1(jgetf_xFraction(l_motion)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = ji(Math__s_round_1(jgetf_yFraction(l_motion)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_xFraction(l_motion, jd(jf(jgetf_xFraction(l_motion)) - jf(jl2d(l_dx))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_yFraction(l_motion, jd(jf(jgetf_yFraction(l_motion)) - jf(jl2d(l_dy))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPosition_3(l_layer, ji((jx(jm_getXP_0(l_layer)) or_break jbody) + l_dx), ji((jx(jm_getYP_0(l_layer)) or_break jbody) + l_dy), (jx(jm_getZP_0(l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateGDObject_1(l_layer, l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDEventForces__m_step_2 :: proc(this: i64, p_layers: i64, p_elapsed: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_elapsed <= 0)), jfm) {
            { return 0; }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))) || jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)))), jfm) {
                { continue; }
            }
            l_motion: i64 = jr_own(jm_get_1(GDEventForces__uget_motions(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_motion);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_advance_5(this, l_layer, l_motion, jd(jf(jd(jf(jgetf_vx(l_motion)) * jf(jl2d(l_elapsed)))) / jf(jd(1000.0))), jd(jf(jd(jf((jx(jgetf_vy(l_motion)) or_break jbody)) * jf(jl2d(l_elapsed)))) / jf(jd(1000.0))), l_elapsed);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDEventForces__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDEventForces__uget_motions(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

// jclass Motion extends Object
// jfield Motion vx vy xFraction yFraction angleFraction impulseFrame frameX frameY
// jouter Motion GDEventForces
Motion__sinit: i64 = 0;
Motion__clinit :: proc() -> i64 {
    if Motion__sinit != 0 { return jr_classInitAgain(Motion__sinit, "org.allbinary.game.canvas.GDEventForces$Motion"); }
    Motion__sinit = 1;
    Object__clinit();
    if jexc != 0 { Motion__sinit = 2; }
    return 0;
}
Motion__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Motion__uset_impulseFrame(this, (-1));
    jr_tpop(jfm);
    return 0;
}
Motion__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Motion__initFields(this);
}
Motion__new_0 :: proc() -> i64 {
    if Motion__sinit != 1 { Motion__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Motion, jsize_Motion);
    Motion__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

