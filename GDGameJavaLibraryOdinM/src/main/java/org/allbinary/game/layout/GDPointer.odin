// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout

// jclass GDPointer extends Object
// jfield GDPointer visible latestButton rightPresses
GDPointer__sinit: i64 = 0;
GDPointer__sv_instance: i64 = 0;
GDPointer__sget_instance :: proc() -> i64 { if GDPointer__sinit != 1 { GDPointer__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDPointer__sv_instance); }
GDPointer__sset_instance :: proc(v: i64) -> i64 { if GDPointer__sinit != 1 { GDPointer__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDPointer__sv_instance, v); return v; }
GDPointer__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDPointer__sv_instance, GDPointer__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPointer__clinit :: proc() -> i64 {
    if GDPointer__sinit != 0 { return jr_classInitAgain(GDPointer__sinit, "org.allbinary.game.layout.GDPointer"); }
    GDPointer__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPointer__sinit = 2; return 0; }
    GDPointer__sbody();
    if jexc != 0 { GDPointer__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDPointer__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDPointer__uset_visible(this, 1);
    jr_tpop(jfm);
    GDPointer__uset_latestButton(this, 1);
    jr_tpop(jfm);
    return 0;
}
GDPointer__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPointer__initFields(this);
}
GDPointer__new_0 :: proc() -> i64 {
    if GDPointer__sinit != 1 { GDPointer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPointer, jsize_GDPointer);
    GDPointer__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPointer__m_watchButtons_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDPointer__m_recordButton_1 :: proc(this: i64, p_button: i64) -> i64 {
    l_button: i64 = p_button;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_button == 3)), jfm) {
            GDPointer__uset_rightPresses(this, ji(GDPointer__uget_rightPresses(this) + 1));
            jr_tpop(jfm);
        }
        GDPointer__uset_latestButton(this, l_button);
        jr_tpop(jfm);
    return 0;
}
GDPointer__m_rightPresses_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDPointer__uget_rightPresses(this), jfm); }
    return 0;
}
GDPointer__m_latestButton_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDPointer__uget_latestButton(this), jfm); }
    return 0;
}
GDPointer__s_getInstance_0 :: proc() -> i64 {
    if GDPointer__sinit != 1 { GDPointer__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDPointer__sget_instance(), jfm); }
    return 0;
}
GDPointer__s_install_1 :: proc(p_pointer: i64) -> i64 {
    if GDPointer__sinit != 1 { GDPointer__clinit(); if jexc != 0 { return 0; } }
    l_pointer: i64 = p_pointer;
    jfm := jr_enter();
        GDPointer__sset_instance(l_pointer);
        jr_tpop(jfm);
    return 0;
}
GDPointer__m_setVisible_1 :: proc(this: i64, p_show: i64) -> i64 {
    l_show: i64 = p_show;
    jfm := jr_enter();
        if jr_tv(jt(jb(GDPointer__uget_visible(this) != l_show)), jfm) {
            GDPointer__uset_visible(this, l_show);
            jr_tpop(jfm);
            jm_updateCursor_1(this, l_show);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDPointer__m_updateCursor_1 :: proc(this: i64, p_show: i64) -> i64 {
    l_show: i64 = p_show;
    return 0;
}

