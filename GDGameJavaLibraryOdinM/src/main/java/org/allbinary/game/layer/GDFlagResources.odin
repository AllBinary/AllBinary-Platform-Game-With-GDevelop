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
GDFlagResources__sget_instance :: proc() -> i64 { GDFlagResources__clinit(); return GDFlagResources__sv_instance; }
GDFlagResources__sset_instance :: proc(v: i64) -> i64 { GDFlagResources__clinit(); GDFlagResources__sv_instance = v; return v; }
GDFlagResources__clinit :: proc() -> i64 {
    if GDFlagResources__sinit != 0 { return 0; }
    GDFlagResources__sinit = 1;
    FlagGameResources__clinit();
    GDFlagResources__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GDFlagResources__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDFlagResources__s_getInstance_0 :: proc() -> i64 {
    GDFlagResources__clinit();
        if jt(jb(GDFlagResources__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GDFlagResources__sset_instance(GDFlagResources__new_0());
            if jexc != 0 { return 0; }
        }
        { return GDFlagResources__sget_instance(); }
    return 0;
}
GDFlagResources__init_0 :: proc(this: i64) -> i64 {
    FlagGameResources__init_0(this);
    if jexc != 0 { return 0; }
    GDFlagResources__initFields(this);
        l_ROOT: i64 = jr_str("/gd_flag");
        l_SMALL: i64 = jr_str("_64_by_64.png");
        l_MEDIUM: i64 = l_SMALL;
        l_SIZE_FOUR: i64 = l_SMALL;
        l_SIZE_FIVE: i64 = l_SMALL;
        l_SIZE_SIX: i64 = l_SMALL;
        l_SIZE: i64 = jr_arrayOf([]i64{l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX});
        FlagGameResources__m_init_2(this, l_ROOT, l_SIZE);
        if jexc != 0 { return 0; }
        GDFlagResources__uset_NAME(this, jr_str("Player Waypoint"));
    return 0;
}
GDFlagResources__new_0 :: proc() -> i64 {
    GDFlagResources__clinit();
    this := jnew(jcid_GDFlagResources, jsize_GDFlagResources);
    GDFlagResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

