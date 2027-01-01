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
// jpackage org.allbinary.game.init
// jimport org.allbinary.game.resource.ResourceInitialization

// jclass GDGameResourceInitialization extends ResourceInitialization
GDGameResourceInitialization__sinit: i64 = 0;
GDGameResourceInitialization__clinit :: proc() -> i64 {
    if GDGameResourceInitialization__sinit != 0 { return jr_classInitAgain(GDGameResourceInitialization__sinit, "org.allbinary.game.init.GDGameResourceInitialization"); }
    GDGameResourceInitialization__sinit = 1;
    ResourceInitialization__clinit();
    if jexc != 0 { GDGameResourceInitialization__sinit = 2; }
    return 0;
}
GDGameResourceInitialization__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameResourceInitialization__init_0 :: proc(this: i64) -> i64 {
    ResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    GDGameResourceInitialization__initFields(this);
    return 0;
}
GDGameResourceInitialization__new_0 :: proc() -> i64 {
    if GDGameResourceInitialization__sinit != 1 { GDGameResourceInitialization__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameResourceInitialization, jsize_GDGameResourceInitialization);
    GDGameResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameResourceInitialization__m_init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        ResourceInitialization__m_init_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

