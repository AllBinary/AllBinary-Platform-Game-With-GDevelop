// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.IdentityHashMap
// jimport org.jbox2d.dynamics.Body
// jimport org.jbox2d.dynamics.contacts.ContactEdge

// jclass GDPhysicsContacts extends Object
// jfield GDPhysicsContacts previous current
// jref GDPhysicsContacts previous current
GDPhysicsContacts__sinit: i64 = 0;
GDPhysicsContacts__clinit :: proc() -> i64 {
    if GDPhysicsContacts__sinit != 0 { return jr_classInitAgain(GDPhysicsContacts__sinit, "org.allbinary.game.canvas.GDPhysicsContacts"); }
    GDPhysicsContacts__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPhysicsContacts__sinit = 2; }
    return 0;
}
GDPhysicsContacts__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDPhysicsContacts__uset_previous(this, IdentityHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPhysicsContacts__uset_current(this, IdentityHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPhysicsContacts__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPhysicsContacts__initFields(this);
}
GDPhysicsContacts__new_0 :: proc() -> i64 {
    if GDPhysicsContacts__sinit != 1 { GDPhysicsContacts__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPhysicsContacts, jsize_GDPhysicsContacts);
    GDPhysicsContacts__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPhysicsContacts__m_begin_1 :: proc(this: i64, p_body: i64) -> i64 {
    l_body: i64 = p_body;
    jfm := jr_enter();
    jbody: {
        jm_clear_0(GDPhysicsContacts__uget_previous(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_edge: i64 = jr_own(jm_getContactList_0(l_body)); defer jr_ldrop(&l_edge); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    jr_lset(&l_edge, jgetf_next(l_edge)); jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_edge != 0)), jfm) { break; }
            if jr_tv(jt((jx(jm_isTouching_0((jx(jgetf_contact(l_edge)) or_break jbody))) or_break jbody)), jfm) {
                jm_put_2(GDPhysicsContacts__uget_previous(this), (jx(jgetf_other(l_edge)) or_break jbody), Boolean__sget_TRUE());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        jm_clear_0(GDPhysicsContacts__uget_current(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPhysicsContacts__m_sample_1 :: proc(this: i64, p_body: i64) -> i64 {
    l_body: i64 = p_body;
    jfm := jr_enter();
    jbody: {
        if true {
            l_edge: i64 = jr_own(jm_getContactList_0(l_body)); defer jr_ldrop(&l_edge); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    jr_lset(&l_edge, jgetf_next(l_edge)); jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_edge != 0)), jfm) { break; }
            if jr_tv(jt((jx(jm_isTouching_0((jx(jgetf_contact(l_edge)) or_break jbody))) or_break jbody)), jfm) {
                jm_put_2(GDPhysicsContacts__uget_current(this), (jx(jgetf_other(l_edge)) or_break jbody), Boolean__sget_TRUE());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDPhysicsContacts__m_touching_2 :: proc(this: i64, p_other: i64, p_started: i64) -> i64 {
    l_other: i64 = p_other;
    l_started: i64 = p_started;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDPhysicsContacts__uget_current(this), l_other)) or_break jbody)) && jt((jb(jt(jnot(l_started)) || jt(jnot(jm_containsKey_1(GDPhysicsContacts__uget_previous(this), l_other))))))), jfm); }
    }
    return 0;
}

