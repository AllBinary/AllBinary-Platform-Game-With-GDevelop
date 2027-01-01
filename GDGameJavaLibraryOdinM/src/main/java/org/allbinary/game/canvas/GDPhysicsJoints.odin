// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.jbox2d.common.Vec2
// jimport org.jbox2d.dynamics.Body
// jimport org.jbox2d.dynamics.joints.DistanceJointDef
// jimport org.jbox2d.dynamics.joints.FrictionJointDef
// jimport org.jbox2d.dynamics.joints.JointDef
// jimport org.jbox2d.dynamics.joints.PrismaticJointDef
// jimport org.jbox2d.dynamics.joints.PulleyJointDef
// jimport org.jbox2d.dynamics.joints.RevoluteJointDef
// jimport org.jbox2d.dynamics.joints.RopeJointDef
// jimport org.jbox2d.dynamics.joints.WeldJointDef
// jimport org.jbox2d.dynamics.joints.WheelJointDef

// jclass GDPhysicsJoints extends Object
GDPhysicsJoints__sinit: i64 = 0;
GDPhysicsJoints__clinit :: proc() -> i64 {
    if GDPhysicsJoints__sinit != 0 { return jr_classInitAgain(GDPhysicsJoints__sinit, "org.allbinary.game.canvas.GDPhysicsJoints"); }
    GDPhysicsJoints__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPhysicsJoints__sinit = 2; }
    return 0;
}
GDPhysicsJoints__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDPhysicsJoints__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDPhysicsJoints__initFields(this);
    return 0;
}
GDPhysicsJoints__new_0 :: proc() -> i64 {
    if GDPhysicsJoints__sinit != 1 { GDPhysicsJoints__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPhysicsJoints, jsize_GDPhysicsJoints);
    GDPhysicsJoints__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPhysicsJoints__s_enabled_1 :: proc(p_value: i64) -> i64 {
    if GDPhysicsJoints__sinit != 1 { GDPhysicsJoints__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), l_value)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("1"), l_value)) or_break jbody)))) || jt(Boolean__s_parseBoolean_1(l_value))), jfm); }
    }
    return 0;
}
GDPhysicsJoints__s_angle_1 :: proc(p_degrees: i64) -> i64 {
    if GDPhysicsJoints__sinit != 1 { GDPhysicsJoints__clinit(); if jexc != 0 { return 0; } }
    l_degrees: i64 = p_degrees;
    jfm := jr_enter();
        { return jr_tv(jd2f(Math__s_toRadians_1(l_degrees)), jfm); }
    return 0;
}
GDPhysicsJoints__s_axis_2 :: proc(p_owner: i64, p_degrees: i64) -> i64 {
    if GDPhysicsJoints__sinit != 1 { GDPhysicsJoints__clinit(); if jexc != 0 { return 0; } }
    l_owner: i64 = p_owner;
    l_degrees: i64 = p_degrees;
    jfm := jr_enter();
        l_angle: i64 = jd(jf(Math__s_toRadians_1(l_degrees)) - jf(jm_getAngle_0(l_owner)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(Vec2__s_of_2(jd2f(Math__s_cos_1(l_angle)), jd2f(Math__s_sin_1(l_angle))), jfm); }
    return 0;
}
GDPhysicsJoints__s_position_3 :: proc(p_action: i64, p_index: i64, p_scale: i64) -> i64 {
    if GDPhysicsJoints__sinit != 1 { GDPhysicsJoints__clinit(); if jexc != 0 { return 0; } }
    l_action: i64 = p_action;
    l_index: i64 = p_index;
    l_scale: i64 = p_scale;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(Vec2__s_of_2(jd2f(jd(jf(jd2f((jx(jm_n_1(l_action, l_index)) or_break jbody))) / jf(l_scale))), jd2f(jd(jf(jd2f((jx(jm_n_1(l_action, ji(l_index + 1))) or_break jbody))) / jf(l_scale)))), jfm); }
    }
    return 0;
}
GDPhysicsJoints__s_create_5 :: proc(p_type: i64, p_a: i64, p_b: i64, p_data: i64, p_scale: i64) -> i64 {
    if GDPhysicsJoints__sinit != 1 { GDPhysicsJoints__clinit(); if jexc != 0 { return 0; } }
    l_type: i64 = p_type;
    l_a: i64 = p_a;
    l_b: i64 = p_b;
    l_data: i64 = p_data;
    l_scale: i64 = p_scale;
    jfm := jr_enter();
    jbody: {
        l_first: i64 = jr_own(GDPhysicsJoints__s_position_3(l_data, 2, l_scale)); defer jr_ldrop(&l_first);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_second: i64 = jr_own(GDPhysicsJoints__s_position_3(l_data, 5, l_scale)); defer jr_ldrop(&l_second);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_localA: i64 = jr_own(jm_getLocalPoint_1(l_a, l_first)); defer jr_ldrop(&l_localA);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_localB: i64 = jr_own(jm_getLocalPoint_1(l_b, l_second)); defer jr_ldrop(&l_localB);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_result: i64 = 0; defer jr_ldrop(&l_result);
        if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddDistanceJoint"), l_type)) or_break jbody)), jfm) {
            l_distance: i64 = jr_own(DistanceJointDef__new_0()); defer jr_ldrop(&l_distance);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_initialize_4(l_distance, l_a, l_b, l_first, l_second);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf((jx(jm_n_1(l_data, 7)) or_break jbody)) > jf(jd(0.0)))), jfm) {
                jsetf_length(l_distance, jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 7)) or_break jbody))) / jf(l_scale))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jsetf_frequencyHz(l_distance, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 8)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_dampingRatio(l_distance, (jd(1.0) if jt(jb((jx(jm_length_0((jx(jm_p_1(l_data, 9)) or_break jbody))) or_break jbody) == 0)) else jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 9)) or_break jbody)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_result, l_distance);
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddRevoluteJointBetweenTwoBodies"), l_type)) or_break jbody)), jfm) {
            l_pivot: i64 = jr_own(RevoluteJointDef__new_0()); defer jr_ldrop(&l_pivot);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorA(l_pivot)) or_break jbody), l_localA);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorB(l_pivot)) or_break jbody), l_localB);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_enableLimit(l_pivot, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 7)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_referenceAngle(l_pivot, (jx(GDPhysicsJoints__s_angle_1((jx(jm_n_1(l_data, 8)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_lowerAngle(l_pivot, (jx(GDPhysicsJoints__s_angle_1((jx(jm_n_1(l_data, 9)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_upperAngle(l_pivot, (jx(GDPhysicsJoints__s_angle_1((jx(jm_n_1(l_data, 10)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_enableMotor(l_pivot, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 11)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_motorSpeed(l_pivot, (jx(GDPhysicsJoints__s_angle_1((jx(jm_n_1(l_data, 12)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maxMotorTorque(l_pivot, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 13)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_result, l_pivot);
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddPrismaticJoint"), l_type)) or_break jbody)), jfm) {
            l_slider: i64 = jr_own(PrismaticJointDef__new_0()); defer jr_ldrop(&l_slider);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorA(l_slider)) or_break jbody), l_localA);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorB(l_slider)) or_break jbody), l_localB);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAxisA(l_slider)) or_break jbody), (jx(GDPhysicsJoints__s_axis_2(l_a, (jx(jm_n_1(l_data, 7)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_referenceAngle(l_slider, (jx(GDPhysicsJoints__s_angle_1((jx(jm_n_1(l_data, 8)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_enableLimit(l_slider, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 9)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_lowerTranslation(l_slider, jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 10)) or_break jbody))) / jf(l_scale))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_upperTranslation(l_slider, jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 11)) or_break jbody))) / jf(l_scale))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_enableMotor(l_slider, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 12)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_motorSpeed(l_slider, jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 13)) or_break jbody))) / jf(l_scale))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maxMotorForce(l_slider, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 14)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_result, l_slider);
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddPulleyJoint"), l_type)) or_break jbody)), jfm) {
            l_pulley: i64 = jr_own(PulleyJointDef__new_0()); defer jr_ldrop(&l_pulley);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_ratio: i64 = jd2f(jm_n_1(l_data, 13));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_initialize_7(l_pulley, l_a, l_b, (jx(GDPhysicsJoints__s_position_3(l_data, 7, l_scale)) or_break jbody), (jx(GDPhysicsJoints__s_position_3(l_data, 9, l_scale)) or_break jbody), l_first, l_second, (l_ratio if jt(jb(jf(l_ratio) > jf(jd(0.0)))) else jd(1.0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf((jx(jm_n_1(l_data, 11)) or_break jbody)) > jf(jd(0.0)))), jfm) {
                jsetf_lengthA(l_pulley, jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 11)) or_break jbody))) / jf(l_scale))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jf((jx(jm_n_1(l_data, 12)) or_break jbody)) > jf(jd(0.0)))), jfm) {
                jsetf_lengthB(l_pulley, jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 12)) or_break jbody))) / jf(l_scale))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jr_lset(&l_result, l_pulley);
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddWheelJoint"), l_type)) or_break jbody)), jfm) {
            l_wheel: i64 = jr_own(WheelJointDef__new_0()); defer jr_ldrop(&l_wheel);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorA(l_wheel)) or_break jbody), l_localA);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorB(l_wheel)) or_break jbody), l_localB);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAxisA(l_wheel)) or_break jbody), (jx(GDPhysicsJoints__s_axis_2(l_a, (jx(jm_n_1(l_data, 7)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_frequencyHz(l_wheel, (jd2f((jx(jm_n_1(l_data, 8)) or_break jbody)) if jt(jb(jf((jx(jm_n_1(l_data, 8)) or_break jbody)) > jf(jd(0.0)))) else jd(1.0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_dampingRatio(l_wheel, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 9)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_enableMotor(l_wheel, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 10)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_motorSpeed(l_wheel, (jx(GDPhysicsJoints__s_angle_1((jx(jm_n_1(l_data, 11)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maxMotorTorque(l_wheel, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 12)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_result, l_wheel);
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddWeldJoint"), l_type)) or_break jbody)), jfm) {
            l_weld: i64 = jr_own(WeldJointDef__new_0()); defer jr_ldrop(&l_weld);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorA(l_weld)) or_break jbody), l_localA);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorB(l_weld)) or_break jbody), l_localB);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_referenceAngle(l_weld, (jx(GDPhysicsJoints__s_angle_1((jx(jm_n_1(l_data, 7)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_frequencyHz(l_weld, (jd2f((jx(jm_n_1(l_data, 8)) or_break jbody)) if jt(jb(jf((jx(jm_n_1(l_data, 8)) or_break jbody)) > jf(jd(0.0)))) else jd(1.0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_dampingRatio(l_weld, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 9)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_result, l_weld);
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddRopeJoint"), l_type)) or_break jbody)), jfm) {
            l_rope: i64 = jr_own(RopeJointDef__new_0()); defer jr_ldrop(&l_rope);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorA(l_rope)) or_break jbody), l_localA);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorB(l_rope)) or_break jbody), l_localB);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maxLength(l_rope, (jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 7)) or_break jbody))) / jf(l_scale))) if jt(jb(jf((jx(jm_n_1(l_data, 7)) or_break jbody)) > jf(jd(0.0)))) else (jx(jm_length_0((jx(jm_sub_1(l_second, l_first)) or_break jbody))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_result, l_rope);
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddFrictionJoint"), l_type)) or_break jbody)), jfm) {
            l_friction: i64 = jr_own(FrictionJointDef__new_0()); defer jr_ldrop(&l_friction);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorA(l_friction)) or_break jbody), l_localA);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1((jx(jgetf_localAnchorB(l_friction)) or_break jbody), l_localB);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maxForce(l_friction, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 7)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maxTorque(l_friction, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 8)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_result, l_friction);
            jr_tpop(jfm);
        } else {
            jthrow(IllegalArgumentException__new_1(l_type));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_bodyA(l_result, l_a);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_bodyB(l_result, l_b);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_collideConnected(l_result, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, ji((jx(jm_parameterCount_0(l_data)) or_break jbody) - 2))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_result, jfm); }
    }
    return 0;
}

