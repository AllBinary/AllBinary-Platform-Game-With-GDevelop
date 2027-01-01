// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.util.BasicArrayList

// jclass GDJointConnector extends Object
// jfield GDJointConnector joint distance frequency damping breakingForce motor speed torque limits lower upper
// jprivate GDJointConnector create_6
// jprivate GDJointConnector connect_4
// jprivate GDJointConnector update_2
GDJointConnector__sinit: i64 = 0;
GDJointConnector__sv_ID: i64 = 0;
GDJointConnector__sget_ID :: proc() -> i64 { return jr_str("JointID"); }
GDJointConnector__sset_ID :: proc(v: i64) -> i64 { if GDJointConnector__sinit != 1 { GDJointConnector__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDJointConnector__sv_ID, v); return v; }
GDJointConnector__sv_WELD_FREQUENCY: i64 = 0;
GDJointConnector__sget_WELD_FREQUENCY :: proc() -> i64 { return jd(30.0); }
GDJointConnector__sset_WELD_FREQUENCY :: proc(v: i64) -> i64 { if GDJointConnector__sinit != 1 { GDJointConnector__clinit(); if jexc != 0 { return 0; } } GDJointConnector__sv_WELD_FREQUENCY = v; return v; }
GDJointConnector__sv_WELD_DAMPING: i64 = 0;
GDJointConnector__sget_WELD_DAMPING :: proc() -> i64 { return jd(1.0); }
GDJointConnector__sset_WELD_DAMPING :: proc(v: i64) -> i64 { if GDJointConnector__sinit != 1 { GDJointConnector__clinit(); if jexc != 0 { return 0; } } GDJointConnector__sv_WELD_DAMPING = v; return v; }
GDJointConnector__clinit :: proc() -> i64 {
    if GDJointConnector__sinit != 0 { return jr_classInitAgain(GDJointConnector__sinit, "org.allbinary.game.canvas.GDJointConnector"); }
    GDJointConnector__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&GDJointConnector__sv_ID, jr_str("JointID"));
    jr_tpop(jfm);
    GDJointConnector__sv_WELD_FREQUENCY = jd(30.0);
    jr_tpop(jfm);
    GDJointConnector__sv_WELD_DAMPING = jd(1.0);
    jr_tpop(jfm);
    if jexc != 0 { GDJointConnector__sinit = 2; }
    return 0;
}
GDJointConnector__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDJointConnector__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDJointConnector__initFields(this);
}
GDJointConnector__new_0 :: proc() -> i64 {
    if GDJointConnector__sinit != 1 { GDJointConnector__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDJointConnector, jsize_GDJointConnector);
    GDJointConnector__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDJointConnector__m_configure_10 :: proc(this: i64, p_distance: i64, p_frequency: i64, p_damping: i64, p_breakingForce: i64, p_motor: i64, p_speed: i64, p_torque: i64, p_limits: i64, p_lower: i64, p_upper: i64) -> i64 {
    l_distance: i64 = p_distance;
    l_frequency: i64 = p_frequency;
    l_damping: i64 = p_damping;
    l_breakingForce: i64 = p_breakingForce;
    l_motor: i64 = p_motor;
    l_speed: i64 = p_speed;
    l_torque: i64 = p_torque;
    l_limits: i64 = p_limits;
    l_lower: i64 = p_lower;
    l_upper: i64 = p_upper;
    jfm := jr_enter();
        GDJointConnector__uset_distance(this, l_distance);
        jr_tpop(jfm);
        GDJointConnector__uset_frequency(this, l_frequency);
        jr_tpop(jfm);
        GDJointConnector__uset_damping(this, l_damping);
        jr_tpop(jfm);
        GDJointConnector__uset_breakingForce(this, l_breakingForce);
        jr_tpop(jfm);
        GDJointConnector__uset_motor(this, l_motor);
        jr_tpop(jfm);
        GDJointConnector__uset_speed(this, l_speed);
        jr_tpop(jfm);
        GDJointConnector__uset_torque(this, l_torque);
        jr_tpop(jfm);
        GDJointConnector__uset_limits(this, l_limits);
        jr_tpop(jfm);
        GDJointConnector__uset_lower(this, l_lower);
        jr_tpop(jfm);
        GDJointConnector__uset_upper(this, l_upper);
        jr_tpop(jfm);
    return 0;
}
GDJointConnector__s_contains_2 :: proc(p_area: i64, p_point: i64) -> i64 {
    if GDJointConnector__sinit != 1 { GDJointConnector__clinit(); if jexc != 0 { return 0; } }
    l_area: i64 = p_area;
    l_point: i64 = p_point;
    jfm := jr_enter();
    jbody: {
        l_angle: i64 = Math__s_toRadians_1(jl2d(jm_Angle_0(l_area)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cos: i64 = Math__s_cos_1(l_angle);
        jr_tpop(jfm);
        l_sin: i64 = Math__s_sin_1(l_angle);
        jr_tpop(jfm);
        l_dx: i64 = jl2d(ji((jx(jm_CenterX_0(l_point)) or_break jbody) - jm_CenterX_0(l_area)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jl2d(ji((jx(jm_CenterY_0(l_point)) or_break jbody) - jm_CenterY_0(l_area)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jf(jr_dabs(jd(jf(jd(jf(l_dx) * jf(l_cos))) + jf(jd(jf(l_dy) * jf(l_sin)))))) <= jf(jd(jf(jl2d(jgetf_width(l_area))) * jf(jd(0.5)))))) && jt(jb(jf(jr_dabs(jd(jf(jd(jf(l_dy) * jf(l_cos))) - jf(jd(jf(l_dx) * jf(l_sin)))))) <= jf(jd(jf(jl2d(jgetf_height(l_area))) * jf(jd(0.5))))))), jfm); }
    }
    return 0;
}
GDJointConnector__s_number_1 :: proc(p_value: i64) -> i64 {
    if GDJointConnector__sinit != 1 { GDJointConnector__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfDouble(l_value), jfm); }
    return 0;
}
GDJointConnector__m_create_6 :: proc(this: i64, p_data: i64, p_operation: i64, p_marker: i64, p_first: i64, p_second: i64, p_commonAnchor: i64) -> i64 {
    l_data: i64 = p_data;
    l_operation: i64 = p_operation;
    l_marker: i64 = p_marker;
    l_first: i64 = p_first;
    l_second: i64 = p_second;
    l_commonAnchor: i64 = p_commonAnchor;
    jfm := jr_enter();
    jbody: {
        l_a: i64 = jr_own((jgetf_gdObject(l_marker) if jt(l_commonAnchor) else jgetf_gdObject(l_first))); defer jr_ldrop(&l_a);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_b: i64 = jr_own((jgetf_gdObject(l_marker) if jt(l_commonAnchor) else jgetf_gdObject(l_second))); defer jr_ldrop(&l_b);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x1: i64 = jr_own(jr_strOfLong((jx(jm_CenterX_0(l_a)) or_break jbody))); defer jr_ldrop(&l_x1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y1: i64 = jr_own(jr_strOfLong((jx(jm_CenterY_0(l_a)) or_break jbody))); defer jr_ldrop(&l_y1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x2: i64 = jr_own(jr_strOfLong((jx(jm_CenterX_0(l_b)) or_break jbody))); defer jr_ldrop(&l_x2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y2: i64 = jr_own(jr_strOfLong((jx(jm_CenterY_0(l_b)) or_break jbody))); defer jr_ldrop(&l_y2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_angle: i64 = jr_own(jr_strOfLong(ji(jm_Angle_0((jx(jgetf_gdObject(l_second)) or_break jbody)) - (jx(jm_Angle_0((jx(jgetf_gdObject(l_first)) or_break jbody))) or_break jbody)))); defer jr_ldrop(&l_angle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_args: i64 = 0; defer jr_ldrop(&l_args);
        l_type: i64 = 0; defer jr_ldrop(&l_type);
        jsw_1: {
            jswitch_1 := jr_own(l_operation); defer jr_ldrop(&jswitch_1); jr_tpop(jfm);
            if jr_seq(jswitch_1, jr_str("CreateRevoluteJoints")) {
                jr_lset(&l_type, jr_str("Physics2::AddRevoluteJointBetweenTwoBodies"));
                jr_tpop(jfm);
                jr_lset(&l_args, jr_arrayOfR([]i64{jr_str(""), jr_str(""), l_x1, l_y1, jr_str(""), l_x2, l_y2, (jx(jr_strOfBool(GDJointConnector__uget_limits(this))) or_break jbody), l_angle, (jx(GDJointConnector__s_number_1(GDJointConnector__uget_lower(this))) or_break jbody), (jx(GDJointConnector__s_number_1(GDJointConnector__uget_upper(this))) or_break jbody), (jx(jr_strOfBool(GDJointConnector__uget_motor(this))) or_break jbody), (jx(GDJointConnector__s_number_1(GDJointConnector__uget_speed(this))) or_break jbody), GDJointConnector__s_number_1(GDJointConnector__uget_torque(this)), jr_str("no"), jr_str("")}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_1; }
            } else if jr_seq(jswitch_1, jr_str("CreateWeldJoints")) {
                jr_lset(&l_type, jr_str("Physics2::AddWeldJoint"));
                jr_tpop(jfm);
                jr_lset(&l_args, jr_arrayOfR([]i64{jr_str(""), jr_str(""), l_x1, l_y1, jr_str(""), l_x2, l_y2, l_angle, (jx(GDJointConnector__s_number_1(GDJointConnector__sget_WELD_FREQUENCY())) or_break jbody), GDJointConnector__s_number_1(GDJointConnector__sget_WELD_DAMPING()), jr_str("no"), jr_str("")}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_1; }
            } else if jr_seq(jswitch_1, jr_str("CreateDistanceJoints")) {
                jr_lset(&l_type, jr_str("Physics2::AddDistanceJoint"));
                jr_tpop(jfm);
                jr_lset(&l_args, jr_arrayOfR([]i64{jr_str(""), jr_str(""), l_x1, l_y1, jr_str(""), l_x2, l_y2, (jx(GDJointConnector__s_number_1(GDJointConnector__uget_distance(this))) or_break jbody), (jx(GDJointConnector__s_number_1(GDJointConnector__uget_frequency(this))) or_break jbody), GDJointConnector__s_number_1(GDJointConnector__uget_damping(this)), jr_str("no"), jr_str("")}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_1; }
            } else if jr_seq(jswitch_1, jr_str("CreateRopeJoints")) {
                jr_lset(&l_type, jr_str("Physics2::AddRopeJoint"));
                jr_tpop(jfm);
                jr_lset(&l_args, jr_arrayOfR([]i64{jr_str(""), jr_str(""), l_x1, l_y1, jr_str(""), l_x2, l_y2, GDJointConnector__s_number_1(GDJointConnector__uget_distance(this)), jr_str("no"), jr_str("")}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_1; }
            } else {
                { return 0; }
            }
        }
        l_action: i64 = jr_own(GDInstruction__new_6(jgetf_scene(l_data), (jx(jgetf_game(l_data)) or_break jbody), jr_newArrayR(0), l_type, 0, l_args)); defer jr_ldrop(&l_action);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_connect_4((jx(jm_physics_0((jx(jgetf_state(l_data)) or_break jbody))) or_break jbody), l_type, l_first, l_second, l_action), jfm); }
    }
    return 0;
}
GDJointConnector__m_connect_4 :: proc(this: i64, p_data: i64, p_operation: i64, p_marker: i64, p_bodies: i64) -> i64 {
    l_data: i64 = p_data;
    l_operation: i64 = p_operation;
    l_marker: i64 = p_marker;
    l_bodies: i64 = p_bodies;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(GDJointConnector__uget_joint(this) != 0)) || jt((jx(jm_isDestroyed_0(l_marker)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_common: i64 = jb(jt((jx(jm_equals_1(l_operation, jr_str("CreateWeldJoints"))) or_break jbody)) || jt(jm_equals_1(l_operation, jr_str("CreateRevoluteJoints"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_first: i64 = jr_own(l_marker); defer jr_ldrop(&l_first);
        jr_tpop(jfm);
        if true {
            jiterable_2 := jr_own(l_bodies); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                l_candidate: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt(jb(jt(jb(l_candidate == l_first)) || jt(jb(l_candidate == l_marker)))) || jt((jx(jm_isDestroyed_0(l_candidate)) or_break jbody)))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jnot((((jx(GDJointConnector__s_contains_2(jgetf_gdObject(l_candidate), (jx(jgetf_gdObject(l_marker)) or_break jbody))) or_break jbody) if jt(l_common) else (jx(GDJointConnector__s_contains_2(jgetf_gdObject(l_marker), (jx(jgetf_gdObject(l_candidate)) or_break jbody))) or_break jbody))))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(l_first == l_marker)), jfm) {
                jr_lset(&l_first, l_candidate);
                jr_tpop(jfm);
                GDInstruction__s_link_2(l_first, l_marker);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                GDJointConnector__uset_joint(this, (jx(jm_create_6(this, l_data, l_operation, l_marker, l_first, l_candidate, l_common)) or_break jbody));
                jr_tpop(jfm);
                if jr_tv(jt(jb(GDJointConnector__uget_joint(this) != 0)), jfm) {
                    GDInstruction__s_link_2(l_candidate, l_marker);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_set_3(jgetf_variables(l_data), (jx(jgetf_gdObject(l_marker)) or_break jbody), GDJointConnector__sget_ID(), Integer__s_valueOf_1(GDJointConnector__uget_joint(this)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDJointConnector__m_update_2 :: proc(this: i64, p_data: i64, p_operation: i64) -> i64 {
    l_data: i64 = p_data;
    l_operation: i64 = p_operation;
    jfm := jr_enter();
    jbody: {
        jsw_3: {
            jswitch_3 := jr_own(l_operation); defer jr_ldrop(&jswitch_3); jr_tpop(jfm);
            if jr_seq(jswitch_3, jr_str("SetBreakingForce")) {
                GDJointConnector__uset_breakingForce(this, (jx(jm_n_1(l_data, 2)) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetEnableMotor")) || jr_seq(jswitch_3, jr_str("SetMotorEnabled")) {
                GDJointConnector__uset_motor(this, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetMotorStrength")) {
                GDJointConnector__uset_torque(this, (jx(jm_n_1(l_data, 2)) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetMotorSpeed")) {
                GDJointConnector__uset_speed(this, (jx(jm_n_1(l_data, 2)) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetEnableAngleLimits")) {
                GDJointConnector__uset_limits(this, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetClockwiseAngleLimit")) {
                GDJointConnector__uset_upper(this, (jx(jm_n_1(l_data, 2)) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetCounterClockwiseAngleLimit")) {
                GDJointConnector__uset_lower(this, (jx(jm_n_1(l_data, 2)) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetFrequency")) {
                GDJointConnector__uset_frequency(this, (jx(jm_n_1(l_data, 2)) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetDampingRatio")) {
                GDJointConnector__uset_damping(this, (jx(jm_n_1(l_data, 2)) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("SetMaxDistance")) {
                GDJointConnector__uset_distance(this, (jx(jm_n_1(l_data, 2)) or_break jbody));
                jr_tpop(jfm);
                { break jsw_3; }
            } else if jr_seq(jswitch_3, jr_str("BreakJointIfNeeded")) {
                if jr_tv(jt(jb(jt(jb(GDJointConnector__uget_joint(this) > 0)) && jt(jb(jf((jx(jm_reactionForce_1((jx(jm_physics_0((jx(jgetf_state(l_data)) or_break jbody))) or_break jbody), GDJointConnector__uget_joint(this))) or_break jbody)) >= jf(GDJointConnector__uget_breakingForce(this)))))), jfm) {
                    jm_remove_1((jx(jm_physics_0((jx(jgetf_state(l_data)) or_break jbody))) or_break jbody), GDJointConnector__uget_joint(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    GDJointConnector__uset_joint(this, (-1));
                    jr_tpop(jfm);
                }
                { break jsw_3; }
            } else {
                { return 0; }
            }
        }
        { return 1; }
    }
    return 0;
}
GDJointConnector__s_execute_4 :: proc(p_data: i64, p_type: i64, p_picked: i64, p_index: i64) -> i64 {
    if GDJointConnector__sinit != 1 { GDJointConnector__clinit(); if jexc != 0 { return 0; } }
    l_data: i64 = p_data;
    l_type: i64 = p_type;
    l_picked: i64 = p_picked;
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_operation: i64 = jr_own(jm_substring_1(l_type, ji((jx(jm_lastIndexOf_1(l_type, jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_operation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_startsWith_1(l_operation, jr_str("Create"))) or_break jbody)), jfm) {
            l_bodies: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_bodies);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_collect_2(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody), l_bodies);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_collect_2(l_data, jm_p_1(l_data, 3), (jx(jgetf_selection(l_data)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_4 := jr_own((jx(jgetf_selection(l_data)) or_break jbody)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
                jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                    l_marker: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_marker); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_connect_4((jx(jm_jointConnector_1((jx(jgetf_state(l_data)) or_break jbody), l_marker)) or_break jbody), l_data, l_operation, l_marker, l_bodies);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            { return 1; }
        }
        jm_collect_2(l_data, jm_p_1(l_data, 0), (jx(jgetf_selection(l_data)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_index >= 0)), jfm) {
            { return jr_tv(jb(jt(jb(l_index < jm_size_0((jx(jgetf_selection(l_data)) or_break jbody)))) && jt(jm_update_2((jx(jm_jointConnector_1(jgetf_state(l_data), (jx(jm_get_1((jx(jgetf_selection(l_data)) or_break jbody), l_index)) or_break jbody))) or_break jbody), l_data, l_operation))), jfm); }
        }
        if true {
            jiterable_5 := jr_own(l_picked); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
            jindex_5: i64 = 0;
            for jindex_5 < jr_alen(jiterable_5) {
                l_marker: i64 = jr_own(jr_aget(jiterable_5, jindex_5)); defer jr_ldrop(&l_marker); jr_tpop(jfm);
                jindex_5 += 1;
            if jr_tv(jt(jb(jt(jb(l_marker != 0)) && jt((jx(jm_contains_1((jx(jgetf_selection(l_data)) or_break jbody), l_marker)) or_break jbody)))), jfm) {
                { return jr_tv(jm_update_2((jx(jm_jointConnector_1((jx(jgetf_state(l_data)) or_break jbody), l_marker)) or_break jbody), l_data, l_operation), jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_6 := jr_own((jx(jgetf_selection(l_data)) or_break jbody)); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
            jiterator_6 := jr_own(jm_iterator_0(jiterable_6)); defer jr_ldrop(&jiterator_6); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_6), jfm) != 0 {
                l_marker: i64 = jr_own(jm_next_0(jiterator_6)); defer jr_ldrop(&l_marker); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_update_2((jx(jm_jointConnector_1((jx(jgetf_state(l_data)) or_break jbody), l_marker)) or_break jbody), l_data, l_operation)) or_break jbody))), jfm) {
                { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}

