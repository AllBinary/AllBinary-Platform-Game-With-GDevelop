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
// jpackage org.allbinary.game.layout

// jclass GDObjectFactory extends Object
GDObjectFactory__sinit: i64 = 0;
GDObjectFactory__clinit :: proc() -> i64 {
    if GDObjectFactory__sinit != 0 { return jr_classInitAgain(GDObjectFactory__sinit, "org.allbinary.game.layout.GDObjectFactory"); }
    GDObjectFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDObjectFactory__sinit = 2; }
    return 0;
}
GDObjectFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDObjectFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDObjectFactory__initFields(this);
}
GDObjectFactory__new_0 :: proc() -> i64 {
    if GDObjectFactory__sinit != 1 { GDObjectFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDObjectFactory, jsize_GDObjectFactory);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

