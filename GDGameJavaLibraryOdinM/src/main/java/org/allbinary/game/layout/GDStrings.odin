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
GDStrings__sinit: i64 = 0;
GDStrings__sv_instance: i64 = 0;
GDStrings__sget_instance :: proc() -> i64 { GDStrings__clinit(); return GDStrings__sv_instance; }
GDStrings__sset_instance :: proc(v: i64) -> i64 { GDStrings__clinit(); GDStrings__sv_instance = v; return v; }
GDStrings__clinit :: proc() -> i64 {
    if GDStrings__sinit != 0 { return 0; }
    GDStrings__sinit = 1;
    Object__clinit();
    GDStrings__sv_instance = GDStrings__new_0();
    return 0;
}
GDStrings__initFields :: proc(this: i64) -> i64 {
    GDStrings__uset_CANVAS_NEW(this, jr_str("Canvas is to new to process this action: "));
    if jexc != 0 { return 0; }
    GDStrings__uset_SCENE_NEW(this, jr_str("Scene is to new to process this action: "));
    if jexc != 0 { return 0; }
    GDStrings__uset_LONG_RUNNING_WHILE_LOOP(this, jr_str(" Long Running While Loop: "));
    if jexc != 0 { return 0; }
    return 0;
}
GDStrings__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDStrings__initFields(this);
}
GDStrings__new_0 :: proc() -> i64 {
    GDStrings__clinit();
    this := jnew(jcid_GDStrings, jsize_GDStrings);
    GDStrings__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDStrings__s_getInstance_0 :: proc() -> i64 {
    GDStrings__clinit();
        { return GDStrings__sget_instance(); }
    return 0;
}

