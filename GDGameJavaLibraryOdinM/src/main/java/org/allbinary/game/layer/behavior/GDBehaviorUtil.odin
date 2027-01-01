/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// jpackage org.allbinary.game.layer.behavior

// jclass GDBehaviorUtil extends Object
// jfield GDBehaviorUtil PATHFINDING_BEHAVIOR_INDEX DRAGGABLE_BEHAVIOR_INDEX PHYSICS2_BEHAVIOR_INDEX TOPDOWNMOVEMENT_BEHAVIOR_INDEX SPRITEPROJECTION_BEHAVIOR_INDEX MAX
GDBehaviorUtil__sinit: i64 = 0;
GDBehaviorUtil__sv_instance: i64 = 0;
GDBehaviorUtil__sget_instance :: proc() -> i64 { if GDBehaviorUtil__sinit != 1 { GDBehaviorUtil__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDBehaviorUtil__sv_instance); }
GDBehaviorUtil__sset_instance :: proc(v: i64) -> i64 { if GDBehaviorUtil__sinit != 1 { GDBehaviorUtil__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDBehaviorUtil__sv_instance, v); return v; }
GDBehaviorUtil__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDBehaviorUtil__sv_instance, GDBehaviorUtil__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDBehaviorUtil__clinit :: proc() -> i64 {
    if GDBehaviorUtil__sinit != 0 { return jr_classInitAgain(GDBehaviorUtil__sinit, "org.allbinary.game.layer.behavior.GDBehaviorUtil"); }
    GDBehaviorUtil__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDBehaviorUtil__sinit = 2; return 0; }
    GDBehaviorUtil__sbody();
    if jexc != 0 { GDBehaviorUtil__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDBehaviorUtil__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDBehaviorUtil__uset_PATHFINDING_BEHAVIOR_INDEX(this, 0);
    jr_tpop(jfm);
    GDBehaviorUtil__uset_DRAGGABLE_BEHAVIOR_INDEX(this, 1);
    jr_tpop(jfm);
    GDBehaviorUtil__uset_PHYSICS2_BEHAVIOR_INDEX(this, 2);
    jr_tpop(jfm);
    GDBehaviorUtil__uset_TOPDOWNMOVEMENT_BEHAVIOR_INDEX(this, ji(GDBehaviorUtil__uget_PHYSICS2_BEHAVIOR_INDEX(this) + 1));
    jr_tpop(jfm);
    GDBehaviorUtil__uset_SPRITEPROJECTION_BEHAVIOR_INDEX(this, ji(GDBehaviorUtil__uget_TOPDOWNMOVEMENT_BEHAVIOR_INDEX(this) + 1));
    jr_tpop(jfm);
    GDBehaviorUtil__uset_MAX(this, ji(GDBehaviorUtil__uget_SPRITEPROJECTION_BEHAVIOR_INDEX(this) + 1));
    jr_tpop(jfm);
    return 0;
}
GDBehaviorUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDBehaviorUtil__initFields(this);
}
GDBehaviorUtil__new_0 :: proc() -> i64 {
    if GDBehaviorUtil__sinit != 1 { GDBehaviorUtil__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDBehaviorUtil, jsize_GDBehaviorUtil);
    GDBehaviorUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDBehaviorUtil__s_getInstance_0 :: proc() -> i64 {
    if GDBehaviorUtil__sinit != 1 { GDBehaviorUtil__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDBehaviorUtil__sget_instance(), jfm); }
    return 0;
}
GDBehaviorUtil__m_getInstance_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_index == GDBehaviorUtil__uget_PATHFINDING_BEHAVIOR_INDEX(this))), jfm) {
            { return jr_ret(PathFindingBehavior__s_getInstance_0(), jfm); }
        } else if jr_tv(jt(jb(l_index == GDBehaviorUtil__uget_DRAGGABLE_BEHAVIOR_INDEX(this))), jfm) {
            { return jr_ret(DraggableBehavior__s_getInstance_0(), jfm); }
        } else {
            jthrow(RuntimeException__new_0());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}

