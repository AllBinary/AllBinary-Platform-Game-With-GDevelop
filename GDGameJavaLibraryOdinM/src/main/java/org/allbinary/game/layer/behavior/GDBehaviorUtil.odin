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
// jfield GDBehaviorUtil PATHFINDING_BEHAVIOR_INDEX DRAGGABLE_BEHAVIOR_INDEX MAX
GDBehaviorUtil__sinit: i64 = 0;
GDBehaviorUtil__sv_instance: i64 = 0;
GDBehaviorUtil__sget_instance :: proc() -> i64 { GDBehaviorUtil__clinit(); return GDBehaviorUtil__sv_instance; }
GDBehaviorUtil__sset_instance :: proc(v: i64) -> i64 { GDBehaviorUtil__clinit(); GDBehaviorUtil__sv_instance = v; return v; }
GDBehaviorUtil__clinit :: proc() -> i64 {
    if GDBehaviorUtil__sinit != 0 { return 0; }
    GDBehaviorUtil__sinit = 1;
    Object__clinit();
    GDBehaviorUtil__sv_instance = GDBehaviorUtil__new_0();
    return 0;
}
GDBehaviorUtil__initFields :: proc(this: i64) -> i64 {
    GDBehaviorUtil__uset_PATHFINDING_BEHAVIOR_INDEX(this, 0);
    if jexc != 0 { return 0; }
    GDBehaviorUtil__uset_DRAGGABLE_BEHAVIOR_INDEX(this, 1);
    if jexc != 0 { return 0; }
    GDBehaviorUtil__uset_MAX(this, ji(GDBehaviorUtil__uget_DRAGGABLE_BEHAVIOR_INDEX(this) + 1));
    if jexc != 0 { return 0; }
    return 0;
}
GDBehaviorUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDBehaviorUtil__initFields(this);
}
GDBehaviorUtil__new_0 :: proc() -> i64 {
    GDBehaviorUtil__clinit();
    this := jnew(jcid_GDBehaviorUtil, jsize_GDBehaviorUtil);
    GDBehaviorUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDBehaviorUtil__s_getInstance_0 :: proc() -> i64 {
    GDBehaviorUtil__clinit();
        { return GDBehaviorUtil__sget_instance(); }
    return 0;
}
GDBehaviorUtil__m_getInstance_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
        if jt(jb(l_index == GDBehaviorUtil__uget_PATHFINDING_BEHAVIOR_INDEX(this))) {
            { return PathFindingBehavior__s_getInstance_0(); }
        } else if jt(jb(l_index == GDBehaviorUtil__uget_DRAGGABLE_BEHAVIOR_INDEX(this))) {
            { return DraggableBehavior__s_getInstance_0(); }
        } else {
            jthrow(RuntimeException__new_0());
            if jexc != 0 { return 0; }
        }
    return 0;
}

