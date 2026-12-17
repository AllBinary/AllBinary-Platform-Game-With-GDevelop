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
GDConditionWithGroupActions__sinit: i64 = 0;
GDConditionWithGroupActions__sv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS: i64 = 0;
GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS :: proc() -> i64 { GDConditionWithGroupActions__clinit(); return GDConditionWithGroupActions__sv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS; }
GDConditionWithGroupActions__sset_NULL_GD_CONDITION_WITH_GROUP_ACTIONS :: proc(v: i64) -> i64 { GDConditionWithGroupActions__clinit(); GDConditionWithGroupActions__sv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = v; return v; }
GDConditionWithGroupActions__clinit :: proc() -> i64 {
    if GDConditionWithGroupActions__sinit != 0 { return 0; }
    GDConditionWithGroupActions__sinit = 1;
    Object__clinit();
    GDConditionWithGroupActions__sv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = GDConditionWithGroupActions__new_0();
    return 0;
}
GDConditionWithGroupActions__initFields :: proc(this: i64) -> i64 {
    GDConditionWithGroupActions__uset_groupWithActionsList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDConditionWithGroupActions__uset_actionForGroupsList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDConditionWithGroupActions__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDConditionWithGroupActions__initFields(this);
    return 0;
}
GDConditionWithGroupActions__new_0 :: proc() -> i64 {
    GDConditionWithGroupActions__clinit();
    this := jnew(jcid_GDConditionWithGroupActions, jsize_GDConditionWithGroupActions);
    GDConditionWithGroupActions__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDConditionWithGroupActions__m_append_1 :: proc(this: i64, p_stringBuilder: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
        jm_append_1(l_stringBuilder, jr_str("GDConditionWithGroupActions: "));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_size_0(GDConditionWithGroupActions__uget_groupWithActionsList(this));
        if jexc != 0 { return 0; }
        jm_appendint_1(l_stringBuilder, l_size);
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuilder, jgetf_SPACE(CommonSeps__s_getInstance_0()));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66019 := true;
            for {
                if !jfirst_N66019 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66019 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_append_1(l_stringBuilder, jm_toString_0(jm_get_1(GDConditionWithGroupActions__uget_groupWithActionsList(this), l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}

