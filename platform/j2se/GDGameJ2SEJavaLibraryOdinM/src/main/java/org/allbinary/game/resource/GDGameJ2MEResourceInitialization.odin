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
// jpackage org.allbinary.game.resource
// jimport org.allbinary.game.init.GDGameResourceInitialization

// jclass GDGameJ2MEResourceInitialization extends GDGameResourceInitialization
GDGameJ2MEResourceInitialization__sinit: i64 = 0;
GDGameJ2MEResourceInitialization__clinit :: proc() -> i64 {
    if GDGameJ2MEResourceInitialization__sinit != 0 { return jr_classInitAgain(GDGameJ2MEResourceInitialization__sinit, "org.allbinary.game.resource.GDGameJ2MEResourceInitialization"); }
    GDGameJ2MEResourceInitialization__sinit = 1;
    GDGameResourceInitialization__clinit();
    if jexc != 0 { GDGameJ2MEResourceInitialization__sinit = 2; }
    return 0;
}
GDGameJ2MEResourceInitialization__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameJ2MEResourceInitialization__init_0 :: proc(this: i64) -> i64 {
    GDGameResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameJ2MEResourceInitialization__initFields(this);
}
GDGameJ2MEResourceInitialization__new_0 :: proc() -> i64 {
    if GDGameJ2MEResourceInitialization__sinit != 1 { GDGameJ2MEResourceInitialization__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameJ2MEResourceInitialization, jsize_GDGameJ2MEResourceInitialization);
    GDGameJ2MEResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameJ2MEResourceInitialization__m_init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDGameResourceInitialization__m_init_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

