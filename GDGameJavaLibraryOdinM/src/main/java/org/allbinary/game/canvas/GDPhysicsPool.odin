// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport org.jbox2d.collision.AABB
// jimport org.jbox2d.collision.Collision
// jimport org.jbox2d.collision.Distance
// jimport org.jbox2d.collision.TimeOfImpact
// jimport org.jbox2d.common.Mat22
// jimport org.jbox2d.common.Mat33
// jimport org.jbox2d.common.Rot
// jimport org.jbox2d.common.Vec2
// jimport org.jbox2d.common.Vec3
// jimport org.jbox2d.dynamics.World
// jimport org.jbox2d.dynamics.contacts.Contact
// jimport org.jbox2d.pooling.IDynamicStack
// jimport org.jbox2d.pooling.IWorldPool
// jimport org.jbox2d.pooling.normal.DefaultWorldPool

// jclass GDPhysicsPool extends Object implements IWorldPool
// jfield GDPhysicsPool pool rotationStack vectorStack rotations vectors
// jref GDPhysicsPool pool rotationStack vectorStack
GDPhysicsPool__sinit: i64 = 0;
GDPhysicsPool__clinit :: proc() -> i64 {
    if GDPhysicsPool__sinit != 0 { return jr_classInitAgain(GDPhysicsPool__sinit, "org.allbinary.game.canvas.GDPhysicsPool"); }
    GDPhysicsPool__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPhysicsPool__sinit = 2; }
    return 0;
}
GDPhysicsPool__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDPhysicsPool__uset_pool(this, DefaultWorldPool__new_2(World__sget_WORLD_POOL_SIZE(), World__sget_WORLD_POOL_CONTAINER_SIZE()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsPool__uset_rotationStack(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsPool__uset_vectorStack(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPhysicsPool__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPhysicsPool__initFields(this);
}
GDPhysicsPool__new_0 :: proc() -> i64 {
    if GDPhysicsPool__sinit != 1 { GDPhysicsPool__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPhysicsPool, jsize_GDPhysicsPool);
    GDPhysicsPool__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPhysicsPool__m_step_4 :: proc(this: i64, p_world: i64, p_seconds: i64, p_velocityIterations: i64, p_positionIterations: i64) -> i64 {
    l_world: i64 = p_world;
    l_seconds: i64 = p_seconds;
    l_velocityIterations: i64 = p_velocityIterations;
    l_positionIterations: i64 = p_positionIterations;
    jfm := jr_enter();
        l_startRotations: i64 = GDPhysicsPool__uget_rotations(this);
        jr_tpop(jfm);
        l_startVectors: i64 = GDPhysicsPool__uget_vectors(this);
        jr_tpop(jfm);
        jm_step_3(l_world, l_seconds, l_velocityIterations, l_positionIterations);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDPhysicsPool__uget_rotations(this) > l_startRotations)), jfm) {
            jm_pushRot_1(this, ji(GDPhysicsPool__uget_rotations(this) - l_startRotations));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(GDPhysicsPool__uget_vectors(this) > l_startVectors)), jfm) {
            jm_pushVec2_1(this, ji(GDPhysicsPool__uget_vectors(this) - l_startVectors));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDPhysicsPool__m_popRot_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDPhysicsPool__uget_rotations(this) == (jx(jm_size_0(GDPhysicsPool__uget_rotationStack(this))) or_break jbody))), jfm) {
            jm_add_1(GDPhysicsPool__uget_rotationStack(this), (jx(Rot__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDPhysicsPool__uget_rotationStack(this), ji(GDPhysicsPool__uset_rotations(this, ji(GDPhysicsPool__uget_rotations(this) + 1)) - 1)), jfm); }
    }
    return 0;
}
GDPhysicsPool__m_pushRot_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(l_count < 0)) || jt(jb(l_count > GDPhysicsPool__uget_rotations(this))))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Rotation pool underflow")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDPhysicsPool__uset_rotations(this, ji(GDPhysicsPool__uget_rotations(this) - l_count));
        jr_tpop(jfm);
    return 0;
}
GDPhysicsPool__m_popVec2_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDPhysicsPool__uget_vectors(this) == (jx(jm_size_0(GDPhysicsPool__uget_vectorStack(this))) or_break jbody))), jfm) {
            jm_add_1(GDPhysicsPool__uget_vectorStack(this), (jx(Vec2__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDPhysicsPool__uget_vectorStack(this), ji(GDPhysicsPool__uset_vectors(this, ji(GDPhysicsPool__uget_vectors(this) + 1)) - 1)), jfm); }
    }
    return 0;
}
GDPhysicsPool__m_popVec2Array_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
    jbody: {
        l_values: i64 = jr_own(jr_newArrayR(l_count)); defer jr_ldrop(&l_values);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_count)), jfm) { break; }
            jr_aset(l_values, l_index, (jx(jm_popVec2_0(this)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(l_values, jfm); }
    }
    return 0;
}
GDPhysicsPool__m_pushVec2_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(l_count < 0)) || jt(jb(l_count > GDPhysicsPool__uget_vectors(this))))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Vector pool underflow")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDPhysicsPool__uset_vectors(this, ji(GDPhysicsPool__uget_vectors(this) - l_count));
        jr_tpop(jfm);
    return 0;
}
GDPhysicsPool__m_getPolyContactStack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getPolyContactStack_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getCircleContactStack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getCircleContactStack_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getPolyCircleContactStack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getPolyCircleContactStack_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getEdgeCircleContactStack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getEdgeCircleContactStack_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getEdgePolyContactStack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getEdgePolyContactStack_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getChainCircleContactStack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getChainCircleContactStack_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getChainPolyContactStack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getChainPolyContactStack_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_popVec3_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_popVec3_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_popVec3Array_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        { return jr_ret(jm_popVec3Array_1(GDPhysicsPool__uget_pool(this), l_count), jfm); }
    return 0;
}
GDPhysicsPool__m_pushVec3_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        jm_pushVec3_1(GDPhysicsPool__uget_pool(this), l_count);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPhysicsPool__m_popMat22_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_popMat22_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_popMat22Array_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        { return jr_ret(jm_popMat22Array_1(GDPhysicsPool__uget_pool(this), l_count), jfm); }
    return 0;
}
GDPhysicsPool__m_pushMat22_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        jm_pushMat22_1(GDPhysicsPool__uget_pool(this), l_count);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPhysicsPool__m_popMat33_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_popMat33_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_pushMat33_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        jm_pushMat33_1(GDPhysicsPool__uget_pool(this), l_count);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPhysicsPool__m_popAABB_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_popAABB_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_popAABBArray_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        { return jr_ret(jm_popAABBArray_1(GDPhysicsPool__uget_pool(this), l_count), jfm); }
    return 0;
}
GDPhysicsPool__m_pushAABB_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        jm_pushAABB_1(GDPhysicsPool__uget_pool(this), l_count);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPhysicsPool__m_getCollision_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getCollision_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getTimeOfImpact_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getTimeOfImpact_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getDistance_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getDistance_0(GDPhysicsPool__uget_pool(this)), jfm); }
    return 0;
}
GDPhysicsPool__m_getFloatArray_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        { return jr_ret(jm_getFloatArray_1(GDPhysicsPool__uget_pool(this), l_count), jfm); }
    return 0;
}
GDPhysicsPool__m_getIntArray_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        { return jr_ret(jm_getIntArray_1(GDPhysicsPool__uget_pool(this), l_count), jfm); }
    return 0;
}
GDPhysicsPool__m_getVec2Array_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
        { return jr_ret(jm_getVec2Array_1(GDPhysicsPool__uget_pool(this), l_count), jfm); }
    return 0;
}

