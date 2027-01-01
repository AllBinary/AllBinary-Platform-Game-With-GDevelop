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

// jclass GDBehavior extends Object
GDBehavior__sinit: i64 = 0;
GDBehavior__clinit :: proc() -> i64 {
    if GDBehavior__sinit != 0 { return jr_classInitAgain(GDBehavior__sinit, "org.allbinary.game.layer.behavior.GDBehavior"); }
    GDBehavior__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDBehavior__sinit = 2; }
    return 0;
}
GDBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDBehavior__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDBehavior__initFields(this);
}
GDBehavior__new_0 :: proc() -> i64 {
    if GDBehavior__sinit != 1 { GDBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDBehavior, jsize_GDBehavior);
    GDBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDBehavior__m_process_3 :: proc(this: i64, p_gameLayerList: i64, p_index: i64, p_graphics: i64) -> i64 {
    l_gameLayerList: i64 = p_gameLayerList;
    l_index: i64 = p_index;
    l_graphics: i64 = p_graphics;
        { return 0; }
    return 0;
}

