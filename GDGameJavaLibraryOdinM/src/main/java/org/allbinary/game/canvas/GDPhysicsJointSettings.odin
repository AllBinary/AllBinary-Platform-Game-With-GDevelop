// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.HashMap
// jimport org.jbox2d.common.Vec2
// jimport org.jbox2d.dynamics.joints.Joint
// jimport org.jbox2d.dynamics.joints.DistanceJoint
// jimport org.jbox2d.dynamics.joints.FrictionJoint
// jimport org.jbox2d.dynamics.joints.GearJoint
// jimport org.jbox2d.dynamics.joints.MouseJoint
// jimport org.jbox2d.dynamics.joints.PrismaticJoint
// jimport org.jbox2d.dynamics.joints.PulleyJoint
// jimport org.jbox2d.dynamics.joints.RevoluteJoint
// jimport org.jbox2d.dynamics.joints.RopeJoint
// jimport org.jbox2d.dynamics.joints.WeldJoint
// jimport org.jbox2d.dynamics.joints.WheelJoint

// jclass GDPhysicsJointSettings extends Object
GDPhysicsJointSettings__sinit: i64 = 0;
GDPhysicsJointSettings__clinit :: proc() -> i64 {
    if GDPhysicsJointSettings__sinit != 0 { return jr_classInitAgain(GDPhysicsJointSettings__sinit, "org.allbinary.game.canvas.GDPhysicsJointSettings"); }
    GDPhysicsJointSettings__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPhysicsJointSettings__sinit = 2; }
    return 0;
}
GDPhysicsJointSettings__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDPhysicsJointSettings__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPhysicsJointSettings__initFields(this);
}
GDPhysicsJointSettings__new_0 :: proc() -> i64 {
    if GDPhysicsJointSettings__sinit != 1 { GDPhysicsJointSettings__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPhysicsJointSettings, jsize_GDPhysicsJointSettings);
    GDPhysicsJointSettings__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPhysicsJointSettings__s_axisAngle_1 :: proc(p_axis: i64) -> i64 {
    if GDPhysicsJointSettings__sinit != 1 { GDPhysicsJointSettings__clinit(); if jexc != 0 { return 0; } }
    l_axis: i64 = p_axis;
    jfm := jr_enter();
        { return jr_tv(Math__s_toDegrees_1(Math__s_atan2_2(jgetf_y(l_axis), jgetf_x(l_axis))), jfm); }
    return 0;
}
GDPhysicsJointSettings__s_id_2 :: proc(p_joints: i64, p_joint: i64) -> i64 {
    if GDPhysicsJointSettings__sinit != 1 { GDPhysicsJointSettings__clinit(); if jexc != 0 { return 0; } }
    l_joints: i64 = p_joints;
    l_joint: i64 = p_joint;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_1 := jr_own((jx(jm_keySet_0(l_joints)) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                l_key: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_key); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(l_joint == (jx(jm_get_1(l_joints, l_key)) or_break jbody))), jfm) {
                { return jr_tv(jm_intValue_0(l_key), jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDPhysicsJointSettings__s_read_5 :: proc(p_joints: i64, p_joint: i64, p_property: i64, p_scale: i64, p_inverseDt: i64) -> i64 {
    if GDPhysicsJointSettings__sinit != 1 { GDPhysicsJointSettings__clinit(); if jexc != 0 { return 0; } }
    l_joints: i64 = p_joints;
    l_joint: i64 = p_joint;
    l_property: i64 = p_property;
    l_scale: i64 = p_scale;
    l_inverseDt: i64 = p_inverseDt;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_DistanceJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("DistanceJointDampingRatio"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getDampingRatio_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("DistanceJointFrequency"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getFrequency_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("DistanceJointLength"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getLength_0(l_current)) * jf(l_scale))), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_RevoluteJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointReferenceAngle"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getReferenceAngle_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointAngle"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getJointAngle_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointSpeed"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getJointSpeed_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointMinAngle"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getLowerLimit_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointMaxAngle"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getUpperLimit_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointMaxMotorTorque"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMaxMotorTorque_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointMotorTorque"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMotorTorque_1(l_current, l_inverseDt), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointMotorSpeed"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getMotorSpeed_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointMotorEnabled"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jl2d((1 if jt(jm_isMotorEnabled_0(l_current)) else 0)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("RevoluteJointLimitsEnabled"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jl2d((1 if jt(jm_isLimitEnabled_0(l_current)) else 0)), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_PrismaticJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointAxisAngle"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(GDPhysicsJointSettings__s_axisAngle_1((jx(jm_getLocalAxisA_0(l_current)) or_break jbody)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointSpeed"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getJointSpeed_0(l_current)) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointTranslation"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getJointTranslation_0(l_current)) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointReferenceAngle"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getReferenceAngle_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointMinTranslation"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getLowerLimit_0(l_current)) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointMaxTranslation"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getUpperLimit_0(l_current)) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointMotorForce"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMotorForce_1(l_current, l_inverseDt), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointMotorSpeed"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getMotorSpeed_0(l_current)) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointMaxMotorForce"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMaxMotorForce_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointMotorEnabled"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jl2d((1 if jt(jm_isMotorEnabled_0(l_current)) else 0)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PrismaticJointLimitsEnabled"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jl2d((1 if jt(jm_isLimitEnabled_0(l_current)) else 0)), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_PulleyJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("PulleyJointFirstLength"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getLengthA_0(l_current)) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PulleyJointSecondLength"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getLengthB_0(l_current)) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PulleyJointFirstGroundAnchorX"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jgetf_x(jm_getGroundAnchorA_0(l_current))) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PulleyJointFirstGroundAnchorY"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jgetf_y(jm_getGroundAnchorA_0(l_current))) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PulleyJointSecondGroundAnchorX"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jgetf_x(jm_getGroundAnchorB_0(l_current))) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PulleyJointSecondGroundAnchorY"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jgetf_y(jm_getGroundAnchorB_0(l_current))) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PulleyJointRatio"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getRatio_0(l_current), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_GearJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("GearJointRatio"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getRatio_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("GearJointFirstJoint"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jl2d(GDPhysicsJointSettings__s_id_2(l_joints, (jx(jm_getJoint1_0(l_current)) or_break jbody))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("GearJointSecondJoint"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jl2d(GDPhysicsJointSettings__s_id_2(l_joints, (jx(jm_getJoint2_0(l_current)) or_break jbody))), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_MouseJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("MouseJointTargetX"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jgetf_x(jm_getTarget_0(l_current))) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MouseJointTargetY"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jgetf_y(jm_getTarget_0(l_current))) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MouseJointMaxForce"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMaxForce_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MouseJointFrequency"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getFrequency_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MouseJointDampingRatio"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getDampingRatio_0(l_current), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_WheelJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointAxisAngle"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(GDPhysicsJointSettings__s_axisAngle_1((jx(jm_getLocalAxisA_0(l_current)) or_break jbody)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointTranslation"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getJointTranslation_0(l_current)) * jf(l_scale))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointSpeed"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getJointSpeed_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointMaxMotorTorque"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMaxMotorTorque_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointMotorTorque"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMotorTorque_1(l_current, l_inverseDt), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointMotorSpeed"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getMotorSpeed_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointFrequency"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getSpringFrequencyHz_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointDampingRatio"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getSpringDampingRatio_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WheelJointMotorEnabled"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jl2d((1 if jt(jm_isMotorEnabled_0(l_current)) else 0)), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_FrictionJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("FrictionJointMaxForce"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMaxForce_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("FrictionJointMaxTorque"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getMaxTorque_0(l_current), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_RopeJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("RopeJointMaxLength"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jm_getMaxLength_0(l_current)) * jf(l_scale))), jfm); }
            }
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_WeldJoint))), jfm) {
            l_current: i64 = jr_own(l_joint); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_equals_1(jr_str("WeldJointReferenceAngle"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jm_getReferenceAngle_0(l_current)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WeldJointFrequency"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getFrequency_0(l_current), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("WeldJointDampingRatio"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jm_getDampingRatio_0(l_current), jfm); }
            }
            { return jd(0.0); }
        }
        { return jd(0.0); }
    }
    return 0;
}
GDPhysicsJointSettings__s_update_4 :: proc(p_joint: i64, p_property: i64, p_value: i64, p_scale: i64) -> i64 {
    if GDPhysicsJointSettings__sinit != 1 { GDPhysicsJointSettings__clinit(); if jexc != 0 { return 0; } }
    l_joint: i64 = p_joint;
    l_property: i64 = p_property;
    l_value: i64 = p_value;
    l_scale: i64 = p_scale;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(Double__s_isNaN_1(l_value)) or_break jbody)) || jt((jx(Double__s_isInfinite_1(l_value)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_v: i64 = jd2f(l_value);
        if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_DistanceJoint))), jfm) {
            l_target: i64 = jr_own(l_joint); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("DistanceJointLength"))) or_break jbody)) && jt(jb(jf(l_v) > jf(jd(0.0)))))), jfm) {
                jm_setLength_1(l_target, jd2f(jd(jf(l_v) / jf(l_scale))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("DistanceJointFrequency"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setFrequency_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("DistanceJointDampingRatio"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setDampingRatio_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_RevoluteJoint))), jfm) {
            l_target: i64 = jr_own(l_joint); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("RevoluteJointMaxMotorTorque"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setMaxMotorTorque_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("RevoluteJointMotorSpeed"))) or_break jbody)), jfm) {
                jm_setMotorSpeed_1(l_target, jd2f(Math__s_toRadians_1(l_value)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_PrismaticJoint))), jfm) {
            l_target: i64 = jr_own(l_joint); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("PrismaticJointMaxMotorForce"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setMaxMotorForce_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("PrismaticJointMotorSpeed"))) or_break jbody)), jfm) {
                jm_setMotorSpeed_1(l_target, jd2f(jd(jf(l_v) / jf(l_scale))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_MouseJoint))), jfm) {
            l_target: i64 = jr_own(l_joint); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("MouseJointFrequency"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setFrequency_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("MouseJointDampingRatio"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setDampingRatio_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("MouseJointMaxForce"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setMaxForce_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_WheelJoint))), jfm) {
            l_target: i64 = jr_own(l_joint); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("WheelJointFrequency"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setSpringFrequencyHz_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("WheelJointDampingRatio"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setSpringDampingRatio_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("WheelJointMaxMotorTorque"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setMaxMotorTorque_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("WheelJointMotorSpeed"))) or_break jbody)), jfm) {
                jm_setMotorSpeed_1(l_target, jd2f(Math__s_toRadians_1(l_value)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_WeldJoint))), jfm) {
            l_target: i64 = jr_own(l_joint); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("WeldJointFrequency"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setFrequency_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("WeldJointDampingRatio"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setDampingRatio_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_FrictionJoint))), jfm) {
            l_target: i64 = jr_own(l_joint); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("FrictionJointMaxTorque"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setMaxTorque_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("FrictionJointMaxForce"))) or_break jbody)) && jt(jb(jf(l_v) >= jf(jd(0.0)))))), jfm) {
                jm_setMaxForce_1(l_target, l_v);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jt(jb(jisa(jclass(l_joint), jcid_GearJoint))) && jt((jx(jm_equals_1(l_property, jr_str("GearJointRatio"))) or_break jbody)))), jfm) {
            jm_setRatio_1((l_joint), l_v);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt(jb(jt(jb(jisa(jclass(l_joint), jcid_RopeJoint))) && jt((jx(jm_equals_1(l_property, jr_str("RopeJointMaxLength"))) or_break jbody)))) && jt(jb(jf(l_v) > jf(jd(0.0)))))), jfm) {
            jm_setMaxLength_1((l_joint), jd2f(jd(jf(l_v) / jf(l_scale))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}

