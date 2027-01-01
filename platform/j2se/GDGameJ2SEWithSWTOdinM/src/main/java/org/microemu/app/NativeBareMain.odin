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
// jpackage org.microemu.app

// jclass NativeBareMain extends Object
NativeBareMain__sinit: i64 = 0;
NativeBareMain__clinit :: proc() -> i64 {
    if NativeBareMain__sinit != 0 { return jr_classInitAgain(NativeBareMain__sinit, "org.microemu.app.NativeBareMain"); }
    NativeBareMain__sinit = 1;
    Object__clinit();
    if jexc != 0 { NativeBareMain__sinit = 2; }
    return 0;
}
NativeBareMain__initFields :: proc(this: i64) -> i64 {
    return 0;
}
NativeBareMain__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return NativeBareMain__initFields(this);
}
NativeBareMain__new_0 :: proc() -> i64 {
    if NativeBareMain__sinit != 1 { NativeBareMain__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_NativeBareMain, jsize_NativeBareMain);
    NativeBareMain__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
NativeBareMain__s_main_1 :: proc(p_args: i64) -> i64 {
    if NativeBareMain__sinit != 1 { NativeBareMain__clinit(); if jexc != 0 { return 0; } }
    l_args: i64 = p_args;
    jfm := jr_enter();
        BareMain__s_main2_7(l_args, jr_str("GDGameDesktopMIDlet"), jr_str("/gd_icon.ico"), 1280, 720, 0, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

