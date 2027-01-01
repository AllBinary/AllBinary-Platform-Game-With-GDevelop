/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// jpackage org.allbinary.game.layout

// jclass GDStrings extends Object
// jfield GDStrings CANVAS_NEW SCENE_NEW LONG_RUNNING_WHILE_LOOP
// jref GDStrings CANVAS_NEW SCENE_NEW LONG_RUNNING_WHILE_LOOP
GDStrings__sinit: i64 = 0;
GDStrings__sv_instance: i64 = 0;
GDStrings__sget_instance :: proc() -> i64 { if GDStrings__sinit != 1 { GDStrings__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDStrings__sv_instance); }
GDStrings__sset_instance :: proc(v: i64) -> i64 { if GDStrings__sinit != 1 { GDStrings__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDStrings__sv_instance, v); return v; }
GDStrings__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDStrings__sv_instance, GDStrings__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDStrings__clinit :: proc() -> i64 {
    if GDStrings__sinit != 0 { return jr_classInitAgain(GDStrings__sinit, "org.allbinary.game.layout.GDStrings"); }
    GDStrings__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDStrings__sinit = 2; return 0; }
    GDStrings__sbody();
    if jexc != 0 { GDStrings__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDStrings__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDStrings__uset_CANVAS_NEW(this, jr_str("Canvas is to new to process this action: "));
    jr_tpop(jfm);
    GDStrings__uset_SCENE_NEW(this, jr_str("Scene is to new to process this action: "));
    jr_tpop(jfm);
    GDStrings__uset_LONG_RUNNING_WHILE_LOOP(this, jr_str(" Long Running While Loop: "));
    jr_tpop(jfm);
    return 0;
}
GDStrings__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDStrings__initFields(this);
}
GDStrings__new_0 :: proc() -> i64 {
    if GDStrings__sinit != 1 { GDStrings__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDStrings, jsize_GDStrings);
    GDStrings__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDStrings__s_getInstance_0 :: proc() -> i64 {
    if GDStrings__sinit != 1 { GDStrings__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDStrings__sget_instance(), jfm); }
    return 0;
}

