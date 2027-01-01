/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer.special
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDConditionWithGroupActions extends Object
// jfield GDConditionWithGroupActions groupWithActionsList actionForGroupsList
// jref GDConditionWithGroupActions groupWithActionsList actionForGroupsList
GDConditionWithGroupActions__sinit: i64 = 0;
GDConditionWithGroupActions__sv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS: i64 = 0;
GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS :: proc() -> i64 { if GDConditionWithGroupActions__sinit != 1 { GDConditionWithGroupActions__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDConditionWithGroupActions__sv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS); }
GDConditionWithGroupActions__sset_NULL_GD_CONDITION_WITH_GROUP_ACTIONS :: proc(v: i64) -> i64 { if GDConditionWithGroupActions__sinit != 1 { GDConditionWithGroupActions__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDConditionWithGroupActions__sv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS, v); return v; }
GDConditionWithGroupActions__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDConditionWithGroupActions__sv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS, GDConditionWithGroupActions__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDConditionWithGroupActions__clinit :: proc() -> i64 {
    if GDConditionWithGroupActions__sinit != 0 { return jr_classInitAgain(GDConditionWithGroupActions__sinit, "org.allbinary.game.layer.special.GDConditionWithGroupActions"); }
    GDConditionWithGroupActions__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDConditionWithGroupActions__sinit = 2; return 0; }
    GDConditionWithGroupActions__sbody();
    if jexc != 0 { GDConditionWithGroupActions__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDConditionWithGroupActions__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDConditionWithGroupActions__uset_groupWithActionsList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDConditionWithGroupActions__uset_actionForGroupsList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDConditionWithGroupActions__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDConditionWithGroupActions__initFields(this);
    if jexc != 0 { return 0; }
    return 0;
}
GDConditionWithGroupActions__new_0 :: proc() -> i64 {
    if GDConditionWithGroupActions__sinit != 1 { GDConditionWithGroupActions__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDConditionWithGroupActions, jsize_GDConditionWithGroupActions);
    GDConditionWithGroupActions__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDConditionWithGroupActions__m_append_1 :: proc(this: i64, p_stringBuilder: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
    jfm := jr_enter();
    jbody: {
        jm_append_1(l_stringBuilder, jr_str("GDConditionWithGroupActions: "));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_size_0(GDConditionWithGroupActions__uget_groupWithActionsList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_appendint_1(l_stringBuilder, l_size);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuilder, (jx(jgetf_SPACE(CommonSeps__s_getInstance_0())) or_break jbody));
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
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_append_1(l_stringBuilder, (jx(jm_toString_0((jx(jm_get_1(GDConditionWithGroupActions__uget_groupWithActionsList(this), l_index)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}

