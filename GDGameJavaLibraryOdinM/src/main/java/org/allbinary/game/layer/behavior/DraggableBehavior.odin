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
// jpackage org.allbinary.game.layer.behavior
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.util.BasicArrayList

// jclass DraggableBehavior extends GDBehavior
DraggableBehavior__sinit: i64 = 0;
DraggableBehavior__sv_instance: i64 = 0;
DraggableBehavior__sget_instance :: proc() -> i64 { if DraggableBehavior__sinit != 1 { DraggableBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(DraggableBehavior__sv_instance); }
DraggableBehavior__sset_instance :: proc(v: i64) -> i64 { if DraggableBehavior__sinit != 1 { DraggableBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&DraggableBehavior__sv_instance, v); return v; }
DraggableBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&DraggableBehavior__sv_instance, DraggableBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
DraggableBehavior__clinit :: proc() -> i64 {
    if DraggableBehavior__sinit != 0 { return jr_classInitAgain(DraggableBehavior__sinit, "org.allbinary.game.layer.behavior.DraggableBehavior"); }
    DraggableBehavior__sinit = 1;
    GDBehavior__clinit();
    if jexc != 0 { DraggableBehavior__sinit = 2; return 0; }
    DraggableBehavior__sbody();
    if jexc != 0 { DraggableBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
DraggableBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
DraggableBehavior__s_getInstance_0 :: proc() -> i64 {
    if DraggableBehavior__sinit != 1 { DraggableBehavior__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(DraggableBehavior__sget_instance(), jfm); }
    return 0;
}
DraggableBehavior__init_0 :: proc(this: i64) -> i64 {
    GDBehavior__init_0(this);
    if jexc != 0 { return 0; }
    DraggableBehavior__initFields(this);
    return 0;
}
DraggableBehavior__new_0 :: proc() -> i64 {
    if DraggableBehavior__sinit != 1 { DraggableBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_DraggableBehavior, jsize_DraggableBehavior);
    DraggableBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
DraggableBehavior__m_process_3 :: proc(this: i64, p_gameLayerList: i64, p_index: i64, p_graphics: i64) -> i64 {
    l_gameLayerList: i64 = p_gameLayerList;
    l_index: i64 = p_index;
    l_graphics: i64 = p_graphics;
        { return 0; }
    return 0;
}

