// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDObjectSpawner extends Object
// jfield GDObjectSpawner children maximum offsetX offsetY last full unlimited capacity period spawned
// jref GDObjectSpawner children
GDObjectSpawner__sinit: i64 = 0;
GDObjectSpawner__clinit :: proc() -> i64 {
    if GDObjectSpawner__sinit != 0 { return jr_classInitAgain(GDObjectSpawner__sinit, "org.allbinary.game.canvas.GDObjectSpawner"); }
    GDObjectSpawner__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDObjectSpawner__sinit = 2; }
    return 0;
}
GDObjectSpawner__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDObjectSpawner__uset_children(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDObjectSpawner__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDObjectSpawner__initFields(this);
}
GDObjectSpawner__new_0 :: proc() -> i64 {
    if GDObjectSpawner__sinit != 1 { GDObjectSpawner__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDObjectSpawner, jsize_GDObjectSpawner);
    GDObjectSpawner__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDObjectSpawner__m_configure_6 :: proc(this: i64, p_period: i64, p_capacity: i64, p_maximum: i64, p_offsetX: i64, p_offsetY: i64, p_unlimited: i64) -> i64 {
    l_period: i64 = p_period;
    l_capacity: i64 = p_capacity;
    l_maximum: i64 = p_maximum;
    l_offsetX: i64 = p_offsetX;
    l_offsetY: i64 = p_offsetY;
    l_unlimited: i64 = p_unlimited;
    jfm := jr_enter();
        GDObjectSpawner__uset_period(this, l_period);
        jr_tpop(jfm);
        GDObjectSpawner__uset_capacity(this, l_capacity);
        jr_tpop(jfm);
        GDObjectSpawner__uset_maximum(this, l_maximum);
        jr_tpop(jfm);
        GDObjectSpawner__uset_offsetX(this, l_offsetX);
        jr_tpop(jfm);
        GDObjectSpawner__uset_offsetY(this, l_offsetY);
        jr_tpop(jfm);
        GDObjectSpawner__uset_unlimited(this, l_unlimited);
        jr_tpop(jfm);
    return 0;
}
GDObjectSpawner__m_capacity_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObjectSpawner__uget_capacity(this), jfm); }
    return 0;
}
GDObjectSpawner__m_period_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObjectSpawner__uget_period(this), jfm); }
    return 0;
}
GDObjectSpawner__m_active_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDObjectSpawner__uget_children(this)), jfm); }
    return 0;
}
GDObjectSpawner__m_spawn_3 :: proc(this: i64, p_state: i64, p_owner: i64, p_target: i64) -> i64 {
    l_state: i64 = p_state;
    l_owner: i64 = p_owner;
    l_target: i64 = p_target;
    jfm := jr_enter();
    jbody: {
        GDObjectSpawner__uset_spawned(this, 0);
        jr_tpop(jfm);
        l_now: i64 = jm_sceneTime_0(l_state);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = ji(jm_size_0(GDObjectSpawner__uget_children(this)) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
            l_child: i64 = jr_own(jm_get_1(GDObjectSpawner__uget_children(this), l_i)); defer jr_ldrop(&l_child);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_isDestroyed_0(l_child)) or_break jbody)) || jt(jnot((jx(jm_contains_1((jx(jgetf_instances(l_target)) or_break jbody), l_child)) or_break jbody))))), jfm) {
                jm_removeAt_1(GDObjectSpawner__uget_children(this), l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jr_tv(jt(jb(jt(jb(GDObjectSpawner__uget_maximum(this) > 0)) && jt(jb((jx(jm_size_0(GDObjectSpawner__uget_children(this))) or_break jbody) >= GDObjectSpawner__uget_maximum(this))))), jfm) {
            GDObjectSpawner__uset_full(this, 1);
            jr_tpop(jfm);
            { return 0; }
        }
        if jr_tv(jt(jb(jt(GDObjectSpawner__uget_full(this)) || jt(jb(l_now < GDObjectSpawner__uget_last(this))))), jfm) {
            GDObjectSpawner__uset_last(this, l_now);
            jr_tpop(jfm);
            GDObjectSpawner__uset_full(this, 0);
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(jt((jb(jt(jnot(GDObjectSpawner__uget_unlimited(this))) && jt(jb(GDObjectSpawner__uget_capacity(this) <= 0))))) || jt(jb(jf(jl2d(jlsub(l_now, GDObjectSpawner__uget_last(this)))) <= jf(jd(jf(jd(1000.0)) * jf(GDObjectSpawner__uget_period(this)))))))), jfm) {
            { return 0; }
        }
        l_child: i64 = jr_own(jm_create_4(l_target, l_state, ji(jm_BoundingBoxCenterX_0((jx(jgetf_gdObject(l_owner)) or_break jbody)) + GDObjectSpawner__uget_offsetX(this)), ji(jm_BoundingBoxCenterY_0((jx(jgetf_gdObject(l_owner)) or_break jbody)) + GDObjectSpawner__uget_offsetY(this)), (jx(jgetf_gdLayerName(jgetf_gdObject(l_owner))) or_break jbody))); defer jr_ldrop(&l_child);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1((jx(jgetf_linkedGDGameLayerList(l_child)) or_break jbody), l_owner);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1((jx(jgetf_linkedGDGameLayerList(l_owner)) or_break jbody), l_child);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(GDObjectSpawner__uget_children(this), l_child);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot(GDObjectSpawner__uget_unlimited(this))), jfm) {
            GDObjectSpawner__uset_capacity(this, ji(GDObjectSpawner__uget_capacity(this) - 1));
            jr_tpop(jfm);
        }
        GDObjectSpawner__uset_last(this, l_now);
        jr_tpop(jfm);
        GDObjectSpawner__uset_spawned(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}

