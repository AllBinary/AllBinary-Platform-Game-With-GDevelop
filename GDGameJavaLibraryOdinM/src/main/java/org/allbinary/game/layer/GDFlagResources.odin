/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport org.allbinary.game.layer.waypoint.FlagGameResources
// jimport org.allbinary.logic.NullUtil

// jclass GDFlagResources extends FlagGameResources
GDFlagResources__sinit: i64 = 0;
GDFlagResources__sv_instance: i64 = 0;
GDFlagResources__sget_instance :: proc() -> i64 { if GDFlagResources__sinit != 1 { GDFlagResources__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDFlagResources__sv_instance); }
GDFlagResources__sset_instance :: proc(v: i64) -> i64 { if GDFlagResources__sinit != 1 { GDFlagResources__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDFlagResources__sv_instance, v); return v; }
GDFlagResources__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDFlagResources__sv_instance, jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDFlagResources__clinit :: proc() -> i64 {
    if GDFlagResources__sinit != 0 { return jr_classInitAgain(GDFlagResources__sinit, "org.allbinary.game.layer.GDFlagResources"); }
    GDFlagResources__sinit = 1;
    FlagGameResources__clinit();
    if jexc != 0 { GDFlagResources__sinit = 2; return 0; }
    GDFlagResources__sbody();
    if jexc != 0 { GDFlagResources__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDFlagResources__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDFlagResources__s_getInstance_0 :: proc() -> i64 {
    if GDFlagResources__sinit != 1 { GDFlagResources__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDFlagResources__sget_instance() == (jx(jgetf_NULL_OBJECT(NullUtil__s_getInstance_0())) or_break jbody))), jfm) {
            GDFlagResources__sset_instance((jx(GDFlagResources__new_0()) or_break jbody));
            jr_tpop(jfm);
        }
        { return jr_ret(GDFlagResources__sget_instance(), jfm); }
    }
    return 0;
}
GDFlagResources__init_0 :: proc(this: i64) -> i64 {
    FlagGameResources__init_0(this);
    if jexc != 0 { return 0; }
    GDFlagResources__initFields(this);
    jfm := jr_enter();
        l_ROOT: i64 = jr_own(jr_str("/gd_flag")); defer jr_ldrop(&l_ROOT);
        l_SMALL: i64 = jr_own(jr_str("_64_by_64.png")); defer jr_ldrop(&l_SMALL);
        l_MEDIUM: i64 = jr_own(l_SMALL); defer jr_ldrop(&l_MEDIUM);
        jr_tpop(jfm);
        l_SIZE_FOUR: i64 = jr_own(l_SMALL); defer jr_ldrop(&l_SIZE_FOUR);
        jr_tpop(jfm);
        l_SIZE_FIVE: i64 = jr_own(l_SMALL); defer jr_ldrop(&l_SIZE_FIVE);
        jr_tpop(jfm);
        l_SIZE_SIX: i64 = jr_own(l_SMALL); defer jr_ldrop(&l_SIZE_SIX);
        jr_tpop(jfm);
        l_SIZE: i64 = jr_own(jr_arrayOfR([]i64{l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX})); defer jr_ldrop(&l_SIZE);
        jr_tpop(jfm);
        FlagGameResources__m_init_2(this, l_ROOT, l_SIZE);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDFlagResources__uset_NAME(this, jr_str("Player Waypoint"));
        jr_tpop(jfm);
    return 0;
}
GDFlagResources__new_0 :: proc() -> i64 {
    if GDFlagResources__sinit != 1 { GDFlagResources__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDFlagResources, jsize_GDFlagResources);
    GDFlagResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

