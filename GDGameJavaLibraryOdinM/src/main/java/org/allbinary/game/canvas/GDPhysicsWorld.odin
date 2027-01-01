// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport java.util.IdentityHashMap
// jimport java.util.Iterator
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.jbox2d.collision.shapes.CircleShape
// jimport org.jbox2d.collision.shapes.PolygonShape
// jimport org.jbox2d.common.Vec2
// jimport org.jbox2d.dynamics.Body
// jimport org.jbox2d.dynamics.BodyDef
// jimport org.jbox2d.dynamics.BodyType
// jimport org.jbox2d.dynamics.FixtureDef
// jimport org.jbox2d.dynamics.World
// jimport org.jbox2d.dynamics.joints.FrictionJointDef
// jimport org.jbox2d.dynamics.joints.GearJointDef
// jimport org.jbox2d.dynamics.joints.Joint
// jimport org.jbox2d.dynamics.joints.PrismaticJoint
// jimport org.jbox2d.dynamics.joints.RevoluteJoint
// jimport org.jbox2d.dynamics.joints.WheelJoint
// jimport org.jbox2d.dynamics.joints.MouseJoint
// jimport org.jbox2d.dynamics.joints.MouseJointDef
// jimport org.jbox2d.dynamics.joints.RevoluteJointDef

// jclass GDPhysicsWorld extends Object
// jfield GDPhysicsWorld pool world fixed bodies contactQueries joints cameraTargets templates sequence scale rate frame drives inverseStep
// jref GDPhysicsWorld pool world fixed bodies contactQueries joints cameraTargets templates drives
// jprivate GDPhysicsWorld point_2
// jprivate GDPhysicsWorld center_1
// jprivate GDPhysicsWorld attach_2
// jprivate GDPhysicsWorld add_1
// jprivate GDPhysicsWorld body_1
GDPhysicsWorld__sinit: i64 = 0;
GDPhysicsWorld__clinit :: proc() -> i64 {
    if GDPhysicsWorld__sinit != 0 { return jr_classInitAgain(GDPhysicsWorld__sinit, "org.allbinary.game.canvas.GDPhysicsWorld"); }
    GDPhysicsWorld__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPhysicsWorld__sinit = 2; }
    return 0;
}
GDPhysicsWorld__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
    GDPhysicsWorld__uset_pool(this, GDPhysicsPool__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_world(this, World__s_withPool_2((jx(Vec2__s_of_2(jd(0.0), jd(f64(f32(9.8))))) or_break jbody), GDPhysicsWorld__uget_pool(this)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_fixed(this, jm_createBody_1(GDPhysicsWorld__uget_world(this), (jx(BodyDef__new_0()) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_bodies(this, IdentityHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_contactQueries(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_joints(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_cameraTargets(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_templates(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_scale(this, jd(100.0));
    jr_tpop(jfm);
    GDPhysicsWorld__uset_rate(this, jd(1.0));
    jr_tpop(jfm);
    GDPhysicsWorld__uset_drives(this, IdentityHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsWorld__uset_inverseStep(this, jd(60.0));
    jr_tpop(jfm);
    }
    return 0;
}
GDPhysicsWorld__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPhysicsWorld__initFields(this);
}
GDPhysicsWorld__new_0 :: proc() -> i64 {
    if GDPhysicsWorld__sinit != 1 { GDPhysicsWorld__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPhysicsWorld, jsize_GDPhysicsWorld);
    GDPhysicsWorld__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPhysicsWorld__m_followCamera_2 :: proc(this: i64, p_name: i64, p_layer: i64) -> i64 {
    l_name: i64 = p_name;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        jm_put_2(GDPhysicsWorld__uget_cameraTargets(this), l_name, l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPhysicsWorld__m_timeScale_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDPhysicsWorld__uget_rate(this), jfm); }
    return 0;
}
GDPhysicsWorld__m_timeScale_1 :: proc(this: i64, p_rate: i64) -> i64 {
    l_rate: i64 = p_rate;
    jfm := jr_enter();
        if jr_tv(jt(jb(jf(l_rate) >= jf(jd(0.0)))), jfm) {
            GDPhysicsWorld__uset_rate(this, l_rate);
            jr_tpop(jfm);
        }
    return 0;
}
GDPhysicsWorld__m_gravity_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        jm_setGravity_1(GDPhysicsWorld__uget_world(this), (jx(Vec2__s_of_2(jd2f(l_x), jd2f(l_y))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_1 := jr_own((jx(jm_values_0(GDPhysicsWorld__uget_bodies(this))) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                l_entry: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_entry); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_setAwake_1((jx(jgetf_body(l_entry)) or_break jbody), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_ready_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(GDPhysicsWorld__uget_frame(this) > 0), jfm); }
    return 0;
}
GDPhysicsWorld__m_restorePlacement_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_entry: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)); defer jr_ldrop(&l_entry);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_x(l_entry, (jx(jm_X_0(l_anyType)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_y(l_entry, (jx(jm_Y_0(l_anyType)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_angle(l_entry, (jx(jm_Angle_0(l_anyType)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setTransform_2((jx(jgetf_body(l_entry)) or_break jbody), jm_center_1(this, l_anyType), jd2f(Math__s_toRadians_1((jx(jl2d(jgetf_angle(l_entry))) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setLinearVelocity_1((jx(jgetf_body(l_entry)) or_break jbody), (jx(Vec2__new_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAngularVelocity_1((jx(jgetf_body(l_entry)) or_break jbody), jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAwake_1((jx(jgetf_body(l_entry)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_begin_3 :: proc(this: i64, p_scale: i64, p_gravityX: i64, p_gravityY: i64) -> i64 {
    l_scale: i64 = p_scale;
    l_gravityX: i64 = p_gravityX;
    l_gravityY: i64 = p_gravityY;
    jfm := jr_enter();
    jbody: {
        jm_clear_0(GDPhysicsWorld__uget_cameraTargets(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDPhysicsWorld__uget_frame(this) == 0)), jfm) {
            GDPhysicsWorld__uset_scale(this, (jd2f(l_scale) if jt(jb(jf(l_scale) > jf(jd(0.0)))) else jd(100.0)));
            jr_tpop(jfm);
            jm_setGravity_1(GDPhysicsWorld__uget_world(this), (jx(Vec2__s_of_2(jd2f(l_gravityX), jd2f(l_gravityY))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setAutoClearForces_1(GDPhysicsWorld__uget_world(this), 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDPhysicsWorld__uset_frame(this, ji(GDPhysicsWorld__uget_frame(this) + 1));
        jr_tpop(jfm);
    }
    return 0;
}
GDPhysicsWorld__m_bind_24 :: proc(this: i64, p_layers: i64, p_name: i64, p_bodyType: i64, p_shape: i64, p_width: i64, p_height: i64, p_offsetX: i64, p_offsetY: i64, p_density: i64, p_friction: i64, p_restitution: i64, p_gravityScale: i64, p_linearDamping: i64, p_angularDamping: i64, p_fixedRotation: i64, p_bullet: i64, p_canSleep: i64, p_category: i64, p_mask: i64, p_draggable: i64, p_button: i64, p_force: i64, p_frequency: i64, p_damping: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_name: i64 = p_name;
    l_bodyType: i64 = p_bodyType;
    l_shape: i64 = p_shape;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_offsetX: i64 = p_offsetX;
    l_offsetY: i64 = p_offsetY;
    l_density: i64 = p_density;
    l_friction: i64 = p_friction;
    l_restitution: i64 = p_restitution;
    l_gravityScale: i64 = p_gravityScale;
    l_linearDamping: i64 = p_linearDamping;
    l_angularDamping: i64 = p_angularDamping;
    l_fixedRotation: i64 = p_fixedRotation;
    l_bullet: i64 = p_bullet;
    l_canSleep: i64 = p_canSleep;
    l_category: i64 = p_category;
    l_mask: i64 = p_mask;
    l_draggable: i64 = p_draggable;
    l_button: i64 = p_button;
    l_force: i64 = p_force;
    l_frequency: i64 = p_frequency;
    l_damping: i64 = p_damping;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_templates(this), l_name)) or_break jbody))), jfm) {
            l_config: i64 = jr_own(Config__new_0()); defer jr_ldrop(&l_config);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_type((jx(jgetf_body(l_config)) or_break jbody), ((jx(BodyType__sget_STATIC()) or_break jbody) if jt((jx(jm_equals_1(jr_str("Static"), l_bodyType)) or_break jbody)) else ((jx(BodyType__sget_KINEMATIC()) or_break jbody) if jt((jx(jm_equals_1(jr_str("Kinematic"), l_bodyType)) or_break jbody)) else (jx(BodyType__sget_DYNAMIC()) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_bullet((jx(jgetf_body(l_config)) or_break jbody), l_bullet);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_fixedRotation((jx(jgetf_body(l_config)) or_break jbody), l_fixedRotation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_allowSleep((jx(jgetf_body(l_config)) or_break jbody), l_canSleep);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_gravityScale((jx(jgetf_body(l_config)) or_break jbody), jd2f(l_gravityScale));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_linearDamping((jx(jgetf_body(l_config)) or_break jbody), jd2f(l_linearDamping));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_angularDamping((jx(jgetf_body(l_config)) or_break jbody), jd2f(l_angularDamping));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_categoryBits((jx(jgetf_filter(jgetf_fixture(l_config))) or_break jbody), l_category);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maskBits((jx(jgetf_filter(jgetf_fixture(l_config))) or_break jbody), l_mask);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_density((jx(jgetf_fixture(l_config)) or_break jbody), jd2f(jr_dmax(jd(0.0), l_density)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_friction((jx(jgetf_fixture(l_config)) or_break jbody), jd2f(jr_dmax(jd(0.0), l_friction)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_restitution((jx(jgetf_fixture(l_config)) or_break jbody), jd2f(jr_dmax(jd(0.0), l_restitution)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_circle(l_config, (jx(jm_equals_1(jr_str("Circle"), l_shape)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_width(l_config, l_width);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_height(l_config, l_height);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_offsetX(l_config, l_offsetX);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_offsetY(l_config, l_offsetY);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_draggable(l_config, l_draggable);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_button(l_config, l_button);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_force(l_config, l_force);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_frequency(l_config, l_frequency);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_damping(l_config, l_damping);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDPhysicsWorld__uget_templates(this), l_name, l_config);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            l_entry: i64 = jr_own(jm_attach_2(this, l_layer, l_name)); defer jr_ldrop(&l_entry);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_seen(l_entry, GDPhysicsWorld__uget_frame(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb((jx(jgetf_x(l_entry)) or_break jbody) != (jx(jm_X_0(l_anyType)) or_break jbody))) || jt(jb((jx(jgetf_y(l_entry)) or_break jbody) != (jx(jm_Y_0(l_anyType)) or_break jbody))))) || jt(jb((jx(jgetf_angle(l_entry)) or_break jbody) != (jx(jm_Angle_0(l_anyType)) or_break jbody))))), jfm) {
                jm_setTransform_2((jx(jgetf_body(l_entry)) or_break jbody), (jx(jm_center_1(this, l_anyType)) or_break jbody), jd2f(Math__s_toRadians_1((jx(jl2d(jm_Angle_0(l_anyType))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setAwake_1((jx(jgetf_body(l_entry)) or_break jbody), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDPhysicsWorld__m_configureActivation_2 :: proc(this: i64, p_anyType: i64, p_behavior: i64) -> i64 {
    l_anyType: i64 = jr_own(p_anyType); defer jr_ldrop(&l_anyType);
    l_behavior: i64 = p_behavior;
    jfm := jr_enter();
    jbody: {
        jsetf_activationName((jx(jm_get_1(GDPhysicsWorld__uget_templates(this), l_anyType)) or_break jbody), l_behavior);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_anchor_4 :: proc(this: i64, p_anyType: i64, p_point: i64, p_x: i64, p_y: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_point: i64 = p_point;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDPhysicsWorld__uget_frame(this) == 1)), jfm) {
            jm_put_2((jx(jgetf_anchors(jm_get_1(GDPhysicsWorld__uget_templates(this), l_anyType))) or_break jbody), l_point, (jx(Vec2__s_of_2(jd2f(l_x), jd2f(l_y))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_hasAnchor_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody)) && jt((jb(jt(jb(jt((jx(jm_containsKey_1((jx(jgetf_anchors(jgetf_config(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)))) or_break jbody), l_name)) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("Centre"), l_name)) or_break jbody)))) || jt(jm_equalsIgnoreCase_1(jr_str("Center"), l_name)))))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_anchorValue_3 :: proc(this: i64, p_layer: i64, p_name: i64, p_horizontal: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        l_entry: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)); defer jr_ldrop(&l_entry);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1((jx(jgetf_anchors(jgetf_config(l_entry))) or_break jbody), l_name)) or_break jbody))), jfm) {
            { return jr_tv(jl2d((jm_CenterX_0(l_anyType) if jt(l_horizontal) else jm_CenterY_0(l_anyType))), jfm); }
        }
        l_point: i64 = jr_own(jm_get_1((jx(jgetf_anchors(jgetf_config(l_entry))) or_break jbody), l_name)); defer jr_ldrop(&l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_local: i64 = jr_own(jm_point_2(this, jd(jf(jd2f(jd(jf(jgetf_x(l_point)) * jf(jr_dabs(jgetf_scaleX(l_anyType)))))) - jf(jd(jf(jl2d(jgetf_width(l_anyType))) * jf(jd(0.5))))), jd(jf(jd2f(jd(jf(jgetf_y(l_point)) * jf(jr_dabs(jgetf_scaleY(l_anyType)))))) - jf(jd(jf((jx(jl2d(jgetf_height(l_anyType))) or_break jbody)) * jf(jd(0.5))))))); defer jr_ldrop(&l_local);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_worldPoint: i64 = jr_own(jm_getWorldPoint_1((jx(jgetf_body(l_entry)) or_break jbody), l_local)); defer jr_ldrop(&l_worldPoint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jd2f(jd(jf(GDPhysicsWorld__uget_scale(this)) * jf(((jgetf_x(l_worldPoint) if jt(l_horizontal) else jgetf_y(l_worldPoint)))))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_point_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        { return jr_ret(Vec2__s_of_2(jd2f((jd(jf(l_x) / jf(GDPhysicsWorld__uget_scale(this))))), jd2f((jd(jf(l_y) / jf(GDPhysicsWorld__uget_scale(this)))))), jfm); }
    return 0;
}
GDPhysicsWorld__m_center_1 :: proc(this: i64, p_anyType: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(jm_point_2(this, jd(jf(jl2d(jm_X_0(l_anyType))) + jf(jd(jf((jx(jl2d(jgetf_width(l_anyType))) or_break jbody)) * jf(jd(0.5))))), jd(jf(jl2d(jm_Y_0(l_anyType))) + jf(jd(jf((jx(jl2d(jgetf_height(l_anyType))) or_break jbody)) * jf(jd(0.5)))))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_attach_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody)), jfm) {
            { return jr_ret(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer), jfm); }
        }
        l_config: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_templates(this), l_name)); defer jr_ldrop(&l_config);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_config == 0)), jfm) {
            jthrow(IllegalStateException__new_1(jr_concat(jr_str("Missing Physics2 definition "), l_name)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_1((jx(jgetf_position(jgetf_body(l_config))) or_break jbody), (jx(jm_center_1(this, l_anyType)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_angle((jx(jgetf_body(l_config)) or_break jbody), jd2f(Math__s_toRadians_1((jx(jl2d(jm_Angle_0(l_anyType))) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_body: i64 = jr_own(jm_createBody_1(GDPhysicsWorld__uget_world(this), (jx(jgetf_body(l_config)) or_break jbody))); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jgetf_circle(l_config)) or_break jbody)), jfm) {
            l_circle: i64 = jr_own(CircleShape__new_0()); defer jr_ldrop(&l_circle);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1(jgetf_m_p(l_circle), (jx(jm_point_2(this, jgetf_offsetX(l_config), (jx(jgetf_offsetY(l_config)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_radius: i64 = (jgetf_width(l_config) if jt(jb(jf(jgetf_width(l_config)) > jf(jd(0.0)))) else jd(jf(jl2d((ji(jgetf_width(l_anyType) + jgetf_height(l_anyType))))) * jf(jd(0.25))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_m_radius(l_circle, jd2f((jd(jf(jr_dmax(jd(0.1), l_radius)) / jf(GDPhysicsWorld__uget_scale(this))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_shape((jx(jgetf_fixture(l_config)) or_break jbody), l_circle);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_rectangle: i64 = jr_own(PolygonShape__new_0()); defer jr_ldrop(&l_rectangle);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_w: i64 = (jgetf_width(l_config) if jt(jb(jf(jgetf_width(l_config)) > jf(jd(0.0)))) else jl2d(jgetf_width(l_anyType)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_h: i64 = (jgetf_height(l_config) if jt(jb(jf(jgetf_height(l_config)) > jf(jd(0.0)))) else jl2d(jgetf_height(l_anyType)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setAsOrientedBox_4(l_rectangle, jd2f((jd(jf(jd(jf(jr_dmax(jd(0.1), l_w)) * jf(jd(0.5)))) / jf(GDPhysicsWorld__uget_scale(this))))), jd2f((jd(jf(jd(jf(jr_dmax(jd(0.1), l_h)) * jf(jd(0.5)))) / jf(GDPhysicsWorld__uget_scale(this))))), (jx(jm_point_2(this, jgetf_offsetX(l_config), (jx(jgetf_offsetY(l_config)) or_break jbody))) or_break jbody), jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_shape((jx(jgetf_fixture(l_config)) or_break jbody), l_rectangle);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_createFixture_1(l_body, (jx(jgetf_fixture(l_config)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_entry: i64 = jr_own(Entry__new_3(l_body, l_config, l_anyType)); defer jr_ldrop(&l_entry);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_seen(l_entry, GDPhysicsWorld__uget_frame(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDPhysicsWorld__uget_bodies(this), l_layer, l_entry);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_entry, jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_connect_4 :: proc(this: i64, p_type: i64, p_first: i64, p_second: i64, p_data: i64) -> i64 {
    l_type: i64 = p_type;
    l_first: i64 = p_first;
    l_second: i64 = p_second;
    l_data: i64 = p_data;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_first == l_second)), jfm) {
            { return 0; }
        }
        l_a: i64 = jr_own(jm_body_1(this, l_first)); defer jr_ldrop(&l_a);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_b: i64 = jr_own(jm_body_1(this, l_second)); defer jr_ldrop(&l_b);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(l_type, jr_str("Physics2::AddMotorJoint"))) or_break jbody)), jfm) {
            l_link: i64 = jr_own(FrictionJointDef__new_0()); defer jr_ldrop(&l_link);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_bodyA(l_link, l_a);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_bodyB(l_link, l_b);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_collideConnected(l_link, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 9)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_drive: i64 = jr_own(Drive__new_2(l_data, GDPhysicsWorld__uget_scale(this))); defer jr_ldrop(&l_drive);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_handle: i64 = jr_own(jm_createJoint_1(GDPhysicsWorld__uget_world(this), l_link)); defer jr_ldrop(&l_handle);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDPhysicsWorld__uget_drives(this), l_handle, l_drive);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jm_add_1(this, l_handle), jfm); }
        }
        { return jr_tv(jm_add_1(this, (jx(jm_createJoint_1(GDPhysicsWorld__uget_world(this), (jx(GDPhysicsJoints__s_create_5(l_type, l_a, l_b, l_data, GDPhysicsWorld__uget_scale(this))) or_break jbody))) or_break jbody)), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_gear_1 :: proc(this: i64, p_data: i64) -> i64 {
    l_data: i64 = p_data;
    jfm := jr_enter();
    jbody: {
        l_first: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(jr_d2i((jx(jm_n_1(l_data, 2)) or_break jbody))))); defer jr_ldrop(&l_first);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_second: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(jr_d2i((jx(jm_n_1(l_data, 3)) or_break jbody))))); defer jr_ldrop(&l_second);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_first == l_second)) || jt(jnot((jb(jt(jb(jisa(jclass(l_first), jcid_RevoluteJoint))) || jt(jb(jisa(jclass(l_first), jcid_PrismaticJoint))))))))) || jt(jnot((jb(jt(jb(jisa(jclass(l_second), jcid_RevoluteJoint))) || jt(jb(jisa(jclass(l_second), jcid_PrismaticJoint))))))))), jfm) {
            { return 0; }
        }
        l_gear: i64 = jr_own(GearJointDef__new_0()); defer jr_ldrop(&l_gear);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_joint1(l_gear, l_first);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_joint2(l_gear, l_second);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_bodyA(l_gear, (jx(jm_getBodyB_0(l_first)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_bodyB(l_gear, (jx(jm_getBodyB_0(l_second)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_ratio(l_gear, (jd(1.0) if jt(jb((jx(jm_length_0((jx(jm_p_1(l_data, 4)) or_break jbody))) or_break jbody) == 0)) else jd2f((jx(jm_n_1(l_data, 4)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_collideConnected(l_gear, (jx(GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 5)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_add_1(this, (jx(jm_createJoint_1(GDPhysicsWorld__uget_world(this), l_gear)) or_break jbody)), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_sleeping_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody)) && jt(jnot(jm_isAwake_0((jx(jm_body_1(this, l_layer)) or_break jbody))))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_firstJointBody_2 :: proc(this: i64, p_layer: i64, p_id: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))) or_break jbody)) && jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody)))) && jt(jb((jx(jm_getBodyA_0((jx(jm_get_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))) or_break jbody))) or_break jbody) == jm_body_1(this, l_layer)))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_changeGravityY_1 :: proc(this: i64, p_data: i64) -> i64 {
    l_data: i64 = p_data;
    jfm := jr_enter();
    jbody: {
        jm_gravity_2(this, (jx(jgetf_x(jm_getGravity_0(GDPhysicsWorld__uget_world(this)))) or_break jbody), (jx(jm_speedValue_2(l_data, (jx(jgetf_y(jm_getGravity_0(GDPhysicsWorld__uget_world(this)))) or_break jbody), 2)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_jointValue_2 :: proc(this: i64, p_property: i64, p_id: i64) -> i64 {
    l_property: i64 = p_property;
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        l_joint: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))); defer jr_ldrop(&l_joint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_drives(this), l_joint)) or_break jbody)), jfm) {
            l_drive: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_drives(this), l_joint)); defer jr_ldrop(&l_drive);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MotorJointOffsetX"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jgetf_x(jgetf_offset(l_drive))) * jf(GDPhysicsWorld__uget_scale(this)))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MotorJointOffsetY"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jd2f(jd(jf(jgetf_y(jgetf_offset(l_drive))) * jf(GDPhysicsWorld__uget_scale(this)))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MotorJointAngularOffset"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(Math__s_toDegrees_1(jgetf_angle(l_drive)), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MotorJointMaxForce"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jgetf_force(l_drive), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MotorJointMaxTorque"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jgetf_torque(l_drive), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MotorJointCorrectionFactor"), l_property)) or_break jbody)), jfm) {
                { return jr_tv(jgetf_correction(l_drive), jfm); }
            }
            { return jd(0.0); }
        }
        { return jr_tv(GDPhysicsJointSettings__s_read_5(GDPhysicsWorld__uget_joints(this), l_joint, l_property, GDPhysicsWorld__uget_scale(this), GDPhysicsWorld__uget_inverseStep(this)), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_adjustJoint_2 :: proc(this: i64, p_type: i64, p_data: i64) -> i64 {
    l_type: i64 = p_type;
    l_data: i64 = p_data;
    jfm := jr_enter();
    jbody: {
        l_id: i64 = jr_d2i(jm_n_1(l_data, 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))) or_break jbody))), jfm) {
            { return 0; }
        }
        l_joint: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))); defer jr_ldrop(&l_joint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_property: i64 = jr_own(jm_substring_1(l_type, (jx(jm_length_0(jr_str("Physics2::"))) or_break jbody))); defer jr_ldrop(&l_property);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAwake_1((jx(jm_getBodyA_0(l_joint)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAwake_1((jx(jm_getBodyB_0(l_joint)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_startsWith_1(l_property, jr_str("Enable"))) or_break jbody)), jfm) {
            l_enabled: i64 = GDPhysicsJoints__s_enabled_1((jx(jm_p_1(l_data, 3)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_RevoluteJoint))), jfm) {
                if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("EnableRevoluteJointLimits"))) or_break jbody)), jfm) {
                    jm_enableLimit_1((l_joint), l_enabled);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("EnableRevoluteJointMotor"))) or_break jbody)), jfm) {
                    jm_enableMotor_1((l_joint), l_enabled);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else if jr_tv(jt(jb(jisa(jclass(l_joint), jcid_PrismaticJoint))), jfm) {
                if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("EnablePrismaticJointLimits"))) or_break jbody)), jfm) {
                    jm_enableLimit_1((l_joint), l_enabled);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("EnablePrismaticJointMotor"))) or_break jbody)), jfm) {
                    jm_enableMotor_1((l_joint), l_enabled);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else if jr_tv(jt(jb(jt(jb(jisa(jclass(l_joint), jcid_WheelJoint))) && jt((jx(jm_equals_1(l_property, jr_str("EnableWheelJointMotor"))) or_break jbody)))), jfm) {
                jm_enableMotor_1((l_joint), l_enabled);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("RevoluteJointLimits"))) or_break jbody)) && jt(jb(jisa(jclass(l_joint), jcid_RevoluteJoint))))), jfm) {
            l_lower: i64 = jd2f(Math__s_toRadians_1(jm_n_1(l_data, 3)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_upper: i64 = jd2f(Math__s_toRadians_1(jm_n_1(l_data, 4)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf(l_lower) <= jf(l_upper))), jfm) {
                jm_setLimits_2((l_joint), l_lower, l_upper);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("PrismaticJointLimits"))) or_break jbody)) && jt(jb(jisa(jclass(l_joint), jcid_PrismaticJoint))))), jfm) {
            l_lower: i64 = jd2f(jd(jf(jd2f(jm_n_1(l_data, 3))) / jf(GDPhysicsWorld__uget_scale(this))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_upper: i64 = jd2f(jd(jf(jd2f(jm_n_1(l_data, 4))) / jf(GDPhysicsWorld__uget_scale(this))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf(l_lower) <= jf(l_upper))), jfm) {
                jm_setLimits_2((l_joint), l_lower, l_upper);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_drives(this), l_joint)) or_break jbody)), jfm) {
            l_drive: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_drives(this), l_joint)); defer jr_ldrop(&l_drive);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("MotorJointOffset"))) or_break jbody)), jfm) {
                jm_setXY_2((jx(jgetf_offset(l_drive)) or_break jbody), jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 3)) or_break jbody))) / jf(GDPhysicsWorld__uget_scale(this)))), jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 4)) or_break jbody))) / jf(GDPhysicsWorld__uget_scale(this)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                l_value: i64 = jd2f(jm_speedValue_2(l_data, (jx(jm_jointValue_2(this, l_property, l_id)) or_break jbody), 3));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("MotorJointMaxForce"))) or_break jbody)) && jt(jb(jf(l_value) >= jf(jd(0.0)))))), jfm) {
                    jsetf_force(l_drive, l_value);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("MotorJointMaxTorque"))) or_break jbody)) && jt(jb(jf(l_value) >= jf(jd(0.0)))))), jfm) {
                    jsetf_torque(l_drive, l_value);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("MotorJointCorrectionFactor"))) or_break jbody)) && jt(jb(jf(l_value) >= jf(jd(0.0)))))) && jt(jb(jf(l_value) <= jf(jd(1.0)))))), jfm) {
                    jsetf_correction(l_drive, l_value);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("MotorJointAngularOffset"))) or_break jbody)), jfm) {
                    jsetf_angle(l_drive, jd2f(Math__s_toRadians_1(l_value)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
        } else {
            GDPhysicsJointSettings__s_update_4(l_joint, l_property, (jx(jm_speedValue_2(l_data, (jx(jm_jointValue_2(this, l_property, l_id)) or_break jbody), 3)) or_break jbody), GDPhysicsWorld__uget_scale(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_add_1 :: proc(this: i64, p_joint: i64) -> i64 {
    l_joint: i64 = p_joint;
    jfm := jr_enter();
    jbody: {
        l_id: i64 = GDPhysicsWorld__uset_sequence(this, ji(GDPhysicsWorld__uget_sequence(this) + 1));
        jr_tpop(jfm);
        jm_put_2(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id), l_joint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAwake_1((jx(jm_getBodyB_0(l_joint)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(l_id, jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_mouse_6 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64, p_force: i64, p_frequency: i64, p_damping: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_force: i64 = p_force;
    l_frequency: i64 = p_frequency;
    l_damping: i64 = p_damping;
    jfm := jr_enter();
    jbody: {
        l_joint: i64 = jr_own(MouseJointDef__new_0()); defer jr_ldrop(&l_joint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_bodyA(l_joint, GDPhysicsWorld__uget_fixed(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_bodyB(l_joint, (jx(jgetf_body(jm_attach_2(this, l_layer, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody)))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_1((jx(jgetf_target(l_joint)) or_break jbody), (jx(jm_point_2(this, l_x, l_y)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_maxForce(l_joint, jd2f(jr_dmax(jd(0.0), l_force)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_frequencyHz(l_joint, (jd2f(l_frequency) if jt(jb(jf(l_frequency) > jf(jd(0.0)))) else jd(1.0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_dampingRatio(l_joint, jd2f(jr_dmax(jd(0.0), l_damping)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_add_1(this, (jx(jm_createJoint_1(GDPhysicsWorld__uget_world(this), l_joint)) or_break jbody)), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_target_3 :: proc(this: i64, p_id: i64, p_x: i64, p_y: i64) -> i64 {
    l_id: i64 = p_id;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jisa(jclass((jx(jm_get_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))) or_break jbody)), jcid_MouseJoint))), jfm) {
            jm_setTarget_1(((jx(jm_get_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))) or_break jbody)), (jx(jm_point_2(this, l_x, l_y)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_remove_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))) or_break jbody)), jfm) {
            l_joint: i64 = jr_own(jm_remove_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))); defer jr_ldrop(&l_joint);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_remove_1(GDPhysicsWorld__uget_drives(this), l_joint);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_destroyJoint_1(GDPhysicsWorld__uget_world(this), l_joint);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_pivot_10 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64, p_limit: i64, p_reference: i64, p_lower: i64, p_upper: i64, p_motor: i64, p_speed: i64, p_torque: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_limit: i64 = p_limit;
    l_reference: i64 = p_reference;
    l_lower: i64 = p_lower;
    l_upper: i64 = p_upper;
    l_motor: i64 = p_motor;
    l_speed: i64 = p_speed;
    l_torque: i64 = p_torque;
    jfm := jr_enter();
    jbody: {
        l_joint: i64 = jr_own(RevoluteJointDef__new_0()); defer jr_ldrop(&l_joint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_initialize_3(l_joint, GDPhysicsWorld__uget_fixed(this), (jx(jgetf_body(jm_attach_2(this, l_layer, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody)))) or_break jbody), (jx(jm_point_2(this, l_x, l_y)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_referenceAngle(l_joint, jd2f(Math__s_toRadians_1(l_reference)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_enableLimit(l_joint, l_limit);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_lowerAngle(l_joint, jd2f(Math__s_toRadians_1(l_lower)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_upperAngle(l_joint, jd2f(Math__s_toRadians_1(l_upper)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_enableMotor(l_joint, l_motor);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_motorSpeed(l_joint, jd2f(Math__s_toRadians_1(l_speed)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_maxMotorTorque(l_joint, jd2f(l_torque));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_add_1(this, (jx(jm_createJoint_1(GDPhysicsWorld__uget_world(this), l_joint)) or_break jbody)), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_reactionForce_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))) or_break jbody))), jfm) {
            { return jd(0.0); }
        }
        l_force: i64 = jr_own(Vec2__new_0()); defer jr_ldrop(&l_force);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_getReactionForce_2((jx(jm_get_1(GDPhysicsWorld__uget_joints(this), Integer__s_valueOf_1(l_id))) or_break jbody), jd(60.0), l_force);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_length_0(l_force), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_body_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(jgetf_body(jm_attach_2(this, l_layer, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_stationary_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb((jx(jm_getType_0((jx(jm_body_1(this, l_layer)) or_break jbody))) or_break jbody) == BodyType__sget_STATIC()), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_stationaryMode_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        jm_setType_1((jx(jm_body_1(this, l_layer)) or_break jbody), (jx(BodyType__sget_STATIC()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_fixedRotation_2 :: proc(this: i64, p_layer: i64, p_fixed: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_fixed: i64 = p_fixed;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_isFixedRotation_0(l_body)) or_break jbody) != l_fixed)), jfm) {
            if jr_tv(jt(l_fixed), jfm) {
                jm_setAngularVelocity_1(l_body, jd(0.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_setFixedRotation_1(l_body, l_fixed);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setAwake_1(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_resizeCircle_2 :: proc(this: i64, p_layer: i64, p_diameter: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_diameter: i64 = p_diameter;
    jfm := jr_enter();
    jbody: {
        l_entry: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)); defer jr_ldrop(&l_entry);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_entry == 0)) || jt(jnot((jx(jgetf_circle(jgetf_config(l_entry))) or_break jbody))))), jfm) {
            { return 0; }
        }
        l_circle: i64 = jr_own(CircleShape__new_0()); defer jr_ldrop(&l_circle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_1(jgetf_m_p(l_circle), (jx(jm_point_2(this, jgetf_offsetX(jgetf_config(l_entry)), (jx(jgetf_offsetY(jgetf_config(l_entry))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_m_radius(l_circle, jd2f((jd(jf(jr_dmax(jd(0.1), jd(jf(jl2d(l_diameter)) * jf(jd(0.5))))) / jf(GDPhysicsWorld__uget_scale(this))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_shape((jx(jgetf_fixture(jgetf_config(l_entry))) or_break jbody), l_circle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_destroyFixture_1(jgetf_body(l_entry), (jx(jm_getFixtureList_0((jx(jgetf_body(l_entry)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_createFixture_1(jgetf_body(l_entry), (jx(jgetf_fixture(jgetf_config(l_entry))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setTransform_2(jgetf_body(l_entry), jm_center_1(this, (jx(jgetf_gdObject(l_layer)) or_break jbody)), (jx(jm_getAngle_0((jx(jgetf_body(l_entry)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_velocity_2 :: proc(this: i64, p_layer: i64, p_velocityX: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_velocityX: i64 = p_velocityX;
    jfm := jr_enter();
    jbody: {
        l_v: i64 = jr_own(jm_getLinearVelocity_0((jx(jm_body_1(this, l_layer)) or_break jbody))); defer jr_ldrop(&l_v);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jd2f(jd(jf(((jgetf_x(l_v) if jt(l_velocityX) else jgetf_y(l_v)))) * jf(GDPhysicsWorld__uget_scale(this)))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_velocity_3 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setLinearVelocity_1(l_body, (jx(jm_point_2(this, l_x, l_y)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAwake_1(l_body, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_damping_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getLinearDamping_0((jx(jm_body_1(this, l_layer)) or_break jbody)), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_damping_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        jm_setLinearDamping_1((jx(jm_body_1(this, l_layer)) or_break jbody), jd2f(jr_dmax(jd(0.0), l_value)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_torque_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        jm_applyTorque_1((jx(jm_body_1(this, l_layer)) or_break jbody), jd2f(l_value));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_dragging_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody)) && jt(jb(jgetf_dragId(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)) > 0))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_release_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_dragging_1(this, l_layer)) or_break jbody)), jfm) {
            l_entry: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)); defer jr_ldrop(&l_entry);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_remove_1(this, (jx(jgetf_dragId(l_entry)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_dragId(l_entry, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_dragButton_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody)), jfm) {
            jsetf_button((jx(jgetf_config(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer))) or_break jbody), l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_dragSetting_3 :: proc(this: i64, p_layer: i64, p_property: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_property: i64 = p_property;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_config: i64 = jr_own(jgetf_config(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer))); defer jr_ldrop(&l_config);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SetMaxForce"), l_property)) or_break jbody)), jfm) {
            jsetf_force(l_config, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SetFrequency"), l_property)) or_break jbody)), jfm) {
            jsetf_frequency(l_config, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SetDamping"), l_property)) or_break jbody)), jfm) {
            jsetf_damping(l_config, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_mass_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody))) && jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_templates(this), (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))))), jfm) {
            { return jd(0.0); }
        }
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAwake_1(l_body, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_getMass_0(l_body), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_massCenter_2 :: proc(this: i64, p_layer: i64, p_horizontal: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody))) && jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_templates(this), (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))))), jfm) {
            { return jr_tv(jl2d((jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) if jt(l_horizontal) else jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))), jfm); }
        }
        l_center: i64 = jr_own(jm_getWorldCenter_0((jx(jm_body_1(this, l_layer)) or_break jbody))); defer jr_ldrop(&l_center);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jd2f(jd(jf(((jgetf_x(l_center) if jt(l_horizontal) else jgetf_y(l_center)))) * jf(GDPhysicsWorld__uget_scale(this)))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_impulseToward_6 :: proc(this: i64, p_layer: i64, p_magnitude: i64, p_x: i64, p_y: i64, p_px: i64, p_py: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_magnitude: i64 = p_magnitude;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_px: i64 = p_px;
    l_py: i64 = p_py;
    jfm := jr_enter();
    jbody: {
        l_position: i64 = jr_own(jm_getPosition_0((jx(jm_body_1(this, l_layer)) or_break jbody))); defer jr_ldrop(&l_position);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_angle: i64 = Math__s_atan2_2(jd(jf(jd(jf(l_y) / jf(GDPhysicsWorld__uget_scale(this)))) - jf(jgetf_y(l_position))), jd(jf(jd(jf(l_x) / jf(GDPhysicsWorld__uget_scale(this)))) - jf(jgetf_x(l_position))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_impulseAt_5(this, l_layer, jd(jf(l_magnitude) * jf(Math__s_cos_1(l_angle))), jd(jf(l_magnitude) * jf(Math__s_sin_1(l_angle))), l_px, l_py);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_impulseAt_5 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64, p_px: i64, p_py: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_px: i64 = p_px;
    l_py: i64 = p_py;
    jfm := jr_enter();
    jbody: {
        jm_applyLinearImpulse_2((jx(jm_body_1(this, l_layer)) or_break jbody), (jx(Vec2__s_of_2(jd2f(l_x), jd2f(l_y))) or_break jbody), (jx(jm_point_2(this, l_px, l_py)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_forceAt_5 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64, p_px: i64, p_py: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_px: i64 = p_px;
    l_py: i64 = p_py;
    jfm := jr_enter();
    jbody: {
        jm_applyForce_2((jx(jm_body_1(this, l_layer)) or_break jbody), (jx(Vec2__s_of_2(jd2f(l_x), jd2f(l_y))) or_break jbody), (jx(jm_point_2(this, l_px, l_py)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_dynamic_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        jm_setType_1((jx(jgetf_body(jm_attach_2(this, l_layer, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody)))) or_break jbody), (jx(BodyType__sget_DYNAMIC()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_force_6 :: proc(this: i64, p_layer: i64, p_strength: i64, p_x: i64, p_y: i64, p_px: i64, p_py: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_strength: i64 = p_strength;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_px: i64 = p_px;
    l_py: i64 = p_py;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jgetf_body(jm_attach_2(this, l_layer, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody)))); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_direction: i64 = jr_own(jm_sub_1((jx(jm_point_2(this, l_x, l_y)) or_break jbody), (jx(jm_getPosition_0(l_body)) or_break jbody))); defer jr_ldrop(&l_direction);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf((jx(jm_normalize_0(l_direction)) or_break jbody)) > jf(jd(0.0)))), jfm) {
            jm_applyForce_2(l_body, (jx(jm_mulLocal_1(l_direction, jd2f(l_strength))) or_break jbody), (jx(jm_point_2(this, l_px, l_py)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPhysicsWorld__m_touching_3 :: proc(this: i64, p_layer: i64, p_others: i64, p_started: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_others: i64 = p_others;
    l_started: i64 = p_started;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_3 := jr_own(l_others); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_other: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_other); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_touching_b_3(this, l_layer, l_other, l_started)) or_break jbody)), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDPhysicsWorld__m_touching_b_3 :: proc(this: i64, p_layer: i64, p_other: i64, p_started: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_other: i64 = p_other;
    l_started: i64 = p_started;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_layer)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_entry: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)); defer jr_ldrop(&l_entry);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jgetf_trackingContacts(l_entry)) or_break jbody))), jfm) {
            jsetf_trackingContacts(l_entry, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_sample_1(jgetf_contacts(l_entry), (jx(jgetf_body(l_entry)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv(jb(jt(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_other)) && jt(jm_touching_2((jx(jgetf_contacts(l_entry)) or_break jbody), (jx(jgetf_body(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_other))) or_break jbody), l_started))), jfm); }
    }
    return 0;
}
GDPhysicsWorld__m_step_2 :: proc(this: i64, p_state: i64, p_elapsed: i64) -> i64 {
    l_state: i64 = p_state;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        jm_clear_0(GDPhysicsWorld__uget_contactQueries(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_it: i64 = jr_own(jm_iterator_0((jx(jm_keySet_0(GDPhysicsWorld__uget_bodies(this))) or_break jbody))); defer jr_ldrop(&l_it);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        for jr_tv(jt((jx(jm_hasNext_0(l_it)) or_break jbody)), jfm) {
            l_layer: i64 = jr_own(jm_next_0(l_it)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_entry: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)); defer jr_ldrop(&l_entry);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb((jx(jgetf_seen(l_entry)) or_break jbody) == GDPhysicsWorld__uget_frame(this))) && jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))))), jfm) {
                l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_moved: i64 = jb(jt((jb(jt(jb((jx(jgetf_x(l_entry)) or_break jbody) != jm_X_0(l_anyType))) || jt(jb((jx(jgetf_y(l_entry)) or_break jbody) != jm_Y_0(l_anyType)))))) && jt(jb(jf(jm_speed_1((jx(jgetf_eventForces(l_state)) or_break jbody), l_layer)) > jf(jd(0.0)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(l_moved) || jt(jb((jx(jgetf_angle(l_entry)) or_break jbody) != (jx(jm_Angle_0(l_anyType)) or_break jbody))))), jfm) {
                    l_position: i64 = jr_own((jm_center_1(this, l_anyType) if jt(l_moved) else jm_getPosition_0((jx(jgetf_body(l_entry)) or_break jbody)))); defer jr_ldrop(&l_position);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setTransform_2((jx(jgetf_body(l_entry)) or_break jbody), l_position, jd2f(Math__s_toRadians_1((jx(jl2d(jm_Angle_0(l_anyType))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setAwake_1((jx(jgetf_body(l_entry)) or_break jbody), 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            if jr_tv(jt(jb(jt(jb((jx(jgetf_seen(l_entry)) or_break jbody) != GDPhysicsWorld__uget_frame(this))) || jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)))), jfm) {
                l_joints: i64 = jr_own(jm_iterator_0((jx(jm_values_0(GDPhysicsWorld__uget_joints(this))) or_break jbody))); defer jr_ldrop(&l_joints);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                for jr_tv(jt((jx(jm_hasNext_0(l_joints)) or_break jbody)), jfm) {
                    l_joint: i64 = jr_own(jm_next_0(l_joints)); defer jr_ldrop(&l_joint);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jm_getBodyB_0(l_joint) == (jx(jgetf_body(l_entry)) or_break jbody))) || jt(jb(jm_getBodyA_0(l_joint) == (jx(jgetf_body(l_entry)) or_break jbody))))), jfm) {
                        jm_remove_1(GDPhysicsWorld__uget_drives(this), l_joint);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_remove_0(l_joints);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                jm_destroyBody_1(GDPhysicsWorld__uget_world(this), (jx(jgetf_body(l_entry)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_0(l_it);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { continue; }
            }
            l_config: i64 = jr_own(jgetf_config(l_entry)); defer jr_ldrop(&l_config);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jm_length_0((jx(jgetf_activationName(l_config)) or_break jbody))) or_break jbody) > 0)), jfm) {
                l_active: i64 = jm_enabled_2(l_state, l_layer, (jx(jgetf_activationName(l_config)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jm_isActive_0((jx(jgetf_body(l_entry)) or_break jbody))) or_break jbody) != l_active)), jfm) {
                    if jr_tv(jt(l_active), jfm) {
                        jm_setTransform_2(jgetf_body(l_entry), jm_center_1(this, (jx(jgetf_gdObject(l_layer)) or_break jbody)), jd2f(Math__s_toRadians_1((jx(jl2d(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) or_break jbody))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_setAwake_1((jx(jgetf_body(l_entry)) or_break jbody), 1);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_setActive_1((jx(jgetf_body(l_entry)) or_break jbody), l_active);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jnot(l_active)), jfm) {
                    if jr_tv(jt(jb((jx(jgetf_dragId(l_entry)) or_break jbody) > 0)), jfm) {
                        jm_remove_1(this, (jx(jgetf_dragId(l_entry)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_dragId(l_entry, 0);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_begin_1(jgetf_contacts(l_entry), (jx(jgetf_body(l_entry)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                }
            }
            if jr_tv(jt((jx(jgetf_trackingContacts(l_entry)) or_break jbody)), jfm) {
                jm_add_1(GDPhysicsWorld__uget_contactQueries(this), l_entry);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jnot((jx(jgetf_draggable(l_config)) or_break jbody))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb((jx(jgetf_dragId(l_entry)) or_break jbody) == 0)) && jt((jx(jgetf_touchStarted(l_state)) or_break jbody)))) && jt((jx(jm_pointerDown_1(l_state, (jx(jgetf_button(l_config)) or_break jbody))) or_break jbody)))), jfm) {
                jsetf_dragPointer(l_entry, (jx(jm_physicsPress_1(l_state, l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jgetf_dragPointer(l_entry)) or_break jbody) != (jx(GDInstructionState__sget_NO_PHYSICS_POINTER()) or_break jbody))), jfm) {
                    jsetf_dragId(l_entry, (jx(jm_mouse_6(this, l_layer, jm_physicsPointer_4(l_state, l_layer, (jx(jgetf_dragPointer(l_entry)) or_break jbody), 1, 1), jm_physicsPointer_4(l_state, l_layer, (jx(jgetf_dragPointer(l_entry)) or_break jbody), 1, 0), jgetf_force(l_config), jgetf_frequency(l_config), (jx(jgetf_damping(l_config)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            if jr_tv(jt(jb((jx(jgetf_dragId(l_entry)) or_break jbody) > 0)), jfm) {
                if jr_tv(jt(jb(jt((jx(jm_pointerDown_1(l_state, (jx(jgetf_button(l_config)) or_break jbody))) or_break jbody)) && jt((jx(jm_physicsHeld_1(l_state, (jx(jgetf_dragPointer(l_entry)) or_break jbody))) or_break jbody)))), jfm) {
                    jm_target_3(this, jgetf_dragId(l_entry), jm_physicsPointer_4(l_state, l_layer, (jx(jgetf_dragPointer(l_entry)) or_break jbody), 0, 1), (jx(jm_physicsPointer_4(l_state, l_layer, (jx(jgetf_dragPointer(l_entry)) or_break jbody), 0, 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_remove_1(this, (jx(jgetf_dragId(l_entry)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_dragId(l_entry, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
        }
        if jr_tv(jt(jb(l_elapsed <= 0)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jf(GDPhysicsWorld__uget_rate(this)) == jf(jd(0.0)))), jfm) {
            jm_clearForces_0(GDPhysicsWorld__uget_world(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_seconds: i64 = jd2f((jd(jf(jd(jf(jl2d(jr_lmin(100, l_elapsed))) * jf(GDPhysicsWorld__uget_rate(this)))) / jf(jd(1000.0)))));
        jr_tpop(jfm);
        if true {
            jiterable_6 := jr_own(GDPhysicsWorld__uget_contactQueries(this)); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
            jiterator_6 := jr_own(jm_iterator_0(jiterable_6)); defer jr_ldrop(&jiterator_6); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_6), jfm) != 0 {
                l_entry: i64 = jr_own(jm_next_0(jiterator_6)); defer jr_ldrop(&l_entry); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_begin_1(jgetf_contacts(l_entry), (jx(jgetf_body(l_entry)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        l_steps: i64 = jr_lmin(60, jr_lmax(1, jr_d2i(Math__s_ceil_1(jd2f(jd(jf(l_seconds) * jf(jd(60.0))))))));
        jr_tpop(jfm);
        if true {
            l_frameIndex: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_frameIndex = ji(l_frameIndex + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_frameIndex < l_steps)), jfm) { break; }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDPhysicsWorld__uget_drives(this))) or_break jbody))), jfm) {
                if true {
                    jiterable_8 := jr_own((jx(jm_keySet_0(GDPhysicsWorld__uget_drives(this))) or_break jbody)); defer jr_ldrop(&jiterable_8); jr_tpop(jfm);
                    jiterator_8 := jr_own(jm_iterator_0(jiterable_8)); defer jr_ldrop(&jiterator_8); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_8), jfm) != 0 {
                        l_joint: i64 = jr_own(jm_next_0(jiterator_8)); defer jr_ldrop(&l_joint); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_step_2((jx(jm_get_1(GDPhysicsWorld__uget_drives(this), l_joint)) or_break jbody), l_joint, jd2f(jd(jf(l_seconds) / jf(jd2f(jl2d(l_steps))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jf(l_seconds) > jf(jd(0.0)))), jfm) {
                GDPhysicsWorld__uset_inverseStep(this, jd2f(jd(jf(jd2f(jl2d(l_steps))) / jf(l_seconds))));
                jr_tpop(jfm);
            }
            jm_step_4(GDPhysicsWorld__uget_pool(this), GDPhysicsWorld__uget_world(this), jd2f(jd(jf(l_seconds) / jf(jd2f(jl2d(l_steps))))), 8, 4);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_9 := jr_own(GDPhysicsWorld__uget_contactQueries(this)); defer jr_ldrop(&jiterable_9); jr_tpop(jfm);
                jiterator_9 := jr_own(jm_iterator_0(jiterable_9)); defer jr_ldrop(&jiterator_9); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_9), jfm) != 0 {
                    l_entry: i64 = jr_own(jm_next_0(jiterator_9)); defer jr_ldrop(&l_entry); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_sample_1(jgetf_contacts(l_entry), (jx(jgetf_body(l_entry)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            }
        }
        jm_clearForces_0(GDPhysicsWorld__uget_world(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_10 := jr_own((jx(jm_keySet_0(GDPhysicsWorld__uget_bodies(this))) or_break jbody)); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
            jiterator_10 := jr_own(jm_iterator_0(jiterable_10)); defer jr_ldrop(&jiterator_10); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_10), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_10)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_entry: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_bodies(this), l_layer)); defer jr_ldrop(&l_entry);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_isActive_0((jx(jgetf_body(l_entry)) or_break jbody))) or_break jbody))) || jt(jb((jx(jm_getType_0((jx(jgetf_body(l_entry)) or_break jbody))) or_break jbody) == (jx(BodyType__sget_STATIC()) or_break jbody))))), jfm) {
                { continue; }
            }
            l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_position: i64 = jr_own(jm_getPosition_0((jx(jgetf_body(l_entry)) or_break jbody))); defer jr_ldrop(&l_position);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_x(l_entry, Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jd(jf(jgetf_x(l_position)) * jf(GDPhysicsWorld__uget_scale(this))))) - jf(jd2f(jd(jf((jx(jd2f(jl2d(jgetf_width(l_anyType)))) or_break jbody)) * jf(jd(0.5)))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_y(l_entry, Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jd(jf(jgetf_y(l_position)) * jf(GDPhysicsWorld__uget_scale(this))))) - jf(jd2f(jd(jf((jx(jd2f(jl2d(jgetf_height(l_anyType)))) or_break jbody)) * jf(jd(0.5)))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_angle(l_entry, jr_i16(Math__s_round_1(jr_drem(Math__s_toDegrees_1((jx(jm_getAngle_0((jx(jgetf_body(l_entry)) or_break jbody))) or_break jbody)), jd(360.0)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setPosition_3(l_layer, jgetf_x(l_entry), (jx(jgetf_y(l_entry)) or_break jbody), (jx(jm_getZP_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jgetf_angle(l_entry)) or_break jbody) != (jx(jm_Angle_0(l_anyType)) or_break jbody))), jfm) {
                jm_setAngle_2(l_anyType, (jx(jgetf_angle(l_entry)) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_updateGDObject_1(l_layer, l_elapsed);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_angle(l_entry, (jx(jm_Angle_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_11 := jr_own((jx(jm_keySet_0(GDPhysicsWorld__uget_cameraTargets(this))) or_break jbody)); defer jr_ldrop(&jiterable_11); jr_tpop(jfm);
            jiterator_11 := jr_own(jm_iterator_0(jiterable_11)); defer jr_ldrop(&jiterator_11); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_11), jfm) != 0 {
                l_camera: i64 = jr_own(jm_next_0(jiterator_11)); defer jr_ldrop(&l_camera); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_target: i64 = jr_own(jm_get_1(GDPhysicsWorld__uget_cameraTargets(this), l_camera)); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_containsKey_1(GDPhysicsWorld__uget_bodies(this), l_target)) or_break jbody)) && jt(jnot((jx(jm_isDestroyed_0(l_target)) or_break jbody))))), jfm) {
                l_focus: i64 = jr_own(jgetf_gdObject(l_target)); defer jr_ldrop(&l_focus);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_util: i64 = jr_own(GDUtil__s_getInstance_0()); defer jr_ldrop(&l_util);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_centerWorldView_3(l_state, l_camera, ji(ji(jm_X_0(l_focus) + jidiv((jx(jgetf_width(l_focus)) or_break jbody), 2)) - jidiv((jx(jm_SceneWindowWidth_0(l_util)) or_break jbody), 2)), ji(ji(jm_Y_0(l_focus) + jidiv((jx(jgetf_height(l_focus)) or_break jbody), 2)) - jidiv((jx(jm_SceneWindowHeight_0(l_util)) or_break jbody), 2)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        jm_clear_0(GDPhysicsWorld__uget_cameraTargets(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Config extends Object
// jfield Config activationName body fixture anchors circle width height offsetX offsetY draggable button force frequency damping
// jref Config activationName body fixture anchors button
// jouter Config GDPhysicsWorld
Config__sinit: i64 = 0;
Config__clinit :: proc() -> i64 {
    if Config__sinit != 0 { return jr_classInitAgain(Config__sinit, "org.allbinary.game.canvas.GDPhysicsWorld$Config"); }
    Config__sinit = 1;
    Object__clinit();
    if jexc != 0 { Config__sinit = 2; }
    return 0;
}
Config__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Config__uset_activationName(this, jr_str(""));
    jr_tpop(jfm);
    Config__uset_body(this, BodyDef__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Config__uset_fixture(this, FixtureDef__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Config__uset_anchors(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Config__uset_button(this, jr_str("Left"));
    jr_tpop(jfm);
    return 0;
}
Config__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Config__initFields(this);
}
Config__new_0 :: proc() -> i64 {
    if Config__sinit != 1 { Config__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Config, jsize_Config);
    Config__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Entry extends Object
// jfield Entry body config x y angle seen dragId dragPointer trackingContacts contacts
// jref Entry body config contacts
// jouter Entry GDPhysicsWorld
Entry__sinit: i64 = 0;
Entry__clinit :: proc() -> i64 {
    if Entry__sinit != 0 { return jr_classInitAgain(Entry__sinit, "org.allbinary.game.canvas.GDPhysicsWorld$Entry"); }
    Entry__sinit = 1;
    Object__clinit();
    if jexc != 0 { Entry__sinit = 2; }
    return 0;
}
Entry__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Entry__uset_dragPointer(this, GDInstructionState__sget_NO_PHYSICS_POINTER());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Entry__uset_contacts(this, GDPhysicsContacts__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
Entry__init_3 :: proc(this: i64, p_body: i64, p_config: i64, p_anyType: i64) -> i64 {
    l_body: i64 = p_body;
    l_config: i64 = p_config;
    l_anyType: i64 = p_anyType;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Entry__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
            Entry__uset_body(this, l_body);
            jr_tpop(jfm);
            Entry__uset_config(this, l_config);
            jr_tpop(jfm);
            Entry__uset_x(this, (jx(jm_X_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            Entry__uset_y(this, (jx(jm_Y_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            Entry__uset_angle(this, (jx(jm_Angle_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Entry__new_3 :: proc(p_body: i64, p_config: i64, p_anyType: i64) -> i64 {
    if Entry__sinit != 1 { Entry__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Entry, jsize_Entry);
    Entry__init_3(this, p_body, p_config, p_anyType);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Drive extends Object
// jfield Drive offset angle force torque correction
// jref Drive offset
// jouter Drive GDPhysicsWorld
Drive__sinit: i64 = 0;
Drive__clinit :: proc() -> i64 {
    if Drive__sinit != 0 { return jr_classInitAgain(Drive__sinit, "org.allbinary.game.canvas.GDPhysicsWorld$Drive"); }
    Drive__sinit = 1;
    Object__clinit();
    if jexc != 0 { Drive__sinit = 2; }
    return 0;
}
Drive__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Drive__init_2 :: proc(this: i64, p_data: i64, p_scale: i64) -> i64 {
    l_data: i64 = p_data;
    l_scale: i64 = p_scale;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Drive__initFields(this);
    jfm := jr_enter();
    jbody: {
            Drive__uset_offset(this, (jx(Vec2__s_of_2(jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 3)) or_break jbody))) / jf(l_scale))), jd2f(jd(jf(jd2f((jx(jm_n_1(l_data, 4)) or_break jbody))) / jf(l_scale))))) or_break jbody));
            jr_tpop(jfm);
            Drive__uset_angle(this, jd2f(Math__s_toRadians_1((jx(jm_n_1(l_data, 5)) or_break jbody))));
            jr_tpop(jfm);
            Drive__uset_force(this, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 6)) or_break jbody))));
            jr_tpop(jfm);
            Drive__uset_torque(this, jd2f(jr_dmax(jd(0.0), (jx(jm_n_1(l_data, 7)) or_break jbody))));
            jr_tpop(jfm);
            Drive__uset_correction(this, (jd(f64(f32(0.3))) if jt(jb((jx(jm_length_0((jx(jm_p_1(l_data, 8)) or_break jbody))) or_break jbody) == 0)) else jd2f(jr_dmax(jd(0.0), jr_dmin(jd(1.0), (jx(jm_n_1(l_data, 8)) or_break jbody))))));
            jr_tpop(jfm);
    }
    return 0;
}
Drive__new_2 :: proc(p_data: i64, p_scale: i64) -> i64 {
    if Drive__sinit != 1 { Drive__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Drive, jsize_Drive);
    Drive__init_2(this, p_data, p_scale);
    if jexc != 0 { return 0; }
    return this;
}
Drive__m_step_2 :: proc(this: i64, p_joint: i64, p_dt: i64) -> i64 {
    l_joint: i64 = p_joint;
    l_dt: i64 = p_dt;
    jfm := jr_enter();
    jbody: {
            l_a: i64 = jr_own(jm_getBodyA_0(l_joint)); defer jr_ldrop(&l_a);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_b: i64 = jr_own(jm_getBodyB_0(l_joint)); defer jr_ldrop(&l_b);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_target: i64 = jr_own(jm_getWorldPoint_1(l_a, Drive__uget_offset(this))); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_error: i64 = jr_own(jm_sub_1(l_target, (jx(jm_getPosition_0(l_b)) or_break jbody))); defer jr_ldrop(&l_error);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_desired: i64 = jr_own(jm_subLocal_1((jx(jm_addLocal_1((jx(jm_mulLocal_1(l_error, jd2f(jd(jf(Drive__uget_correction(this)) / jf(l_dt))))) or_break jbody), (jx(jm_getLinearVelocityFromWorldPoint_1(l_a, l_target)) or_break jbody))) or_break jbody), (jx(jm_getLinearVelocity_0(l_b)) or_break jbody))); defer jr_ldrop(&l_desired);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_speed: i64 = jm_normalize_0(l_desired);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_arm: i64 = Vec2__s_cross_2((jx(jm_sub_1(l_target, (jx(jm_getWorldCenter_0(l_a)) or_break jbody))) or_break jbody), l_desired);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_inverse: i64 = jd2f(jd(jf(jd2f(jd(jf(jgetf_m_invMass(l_a)) + jf(jgetf_m_invMass(l_b))))) + jf(jd2f(jd(jf(jd2f(jd(jf(l_arm) * jf(l_arm)))) * jf(jgetf_m_invI(l_a)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jf(l_inverse) > jf(jd(0.0)))) && jt(jb(jf(l_speed) > jf(jd(0.0)))))), jfm) {
                l_impulse: i64 = jr_own(jm_mulLocal_1(l_desired, jr_dmin(jd2f(jd(jf(Drive__uget_force(this)) * jf(l_dt))), jd2f(jd(jf(l_speed) / jf(l_inverse)))))); defer jr_ldrop(&l_impulse);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_applyLinearImpulse_2(l_b, l_impulse, (jx(jm_getWorldCenter_0(l_b)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_applyLinearImpulse_2(l_a, (jx(jm_negate_0(l_impulse)) or_break jbody), l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_angularInverse: i64 = jd2f(jd(jf(jgetf_m_invI(l_a)) + jf(jgetf_m_invI(l_b))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf(l_angularInverse) > jf(jd(0.0)))), jfm) {
                l_delta: i64 = jd2f(jd(jf(jd2f(jd(jf((jx(jm_getAngle_0(l_a)) or_break jbody)) + jf(Drive__uget_angle(this))))) - jf(jm_getAngle_0(l_b))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_required: i64 = jd2f(jd(jf((jd2f(jd(jf(jd2f(jd(jf(jd2f(jd(jf(jd2f(jd(jf(l_delta) * jf(Drive__uget_correction(this))))) / jf(l_dt)))) + jf((jx(jm_getAngularVelocity_0(l_a)) or_break jbody))))) - jf(jm_getAngularVelocity_0(l_b)))))) / jf(l_angularInverse)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_impulse: i64 = jr_dmax(jd2f(jd(jf(jd(-jf(Drive__uget_torque(this)))) * jf(l_dt))), jr_dmin(jd2f(jd(jf(Drive__uget_torque(this)) * jf(l_dt))), l_required));
                jr_tpop(jfm);
                jm_applyAngularImpulse_1(l_b, l_impulse);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_applyAngularImpulse_1(l_a, jd(-jf(l_impulse)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}

