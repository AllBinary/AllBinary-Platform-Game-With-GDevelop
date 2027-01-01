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
// jimport org.allbinary.game.resource.ResourceInitialization

// jclass GDGameJ2MEEarlyResourceInitialization extends ResourceInitialization
GDGameJ2MEEarlyResourceInitialization__sinit: i64 = 0;
GDGameJ2MEEarlyResourceInitialization__clinit :: proc() -> i64 {
    if GDGameJ2MEEarlyResourceInitialization__sinit != 0 { return jr_classInitAgain(GDGameJ2MEEarlyResourceInitialization__sinit, "org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization"); }
    GDGameJ2MEEarlyResourceInitialization__sinit = 1;
    ResourceInitialization__clinit();
    if jexc != 0 { GDGameJ2MEEarlyResourceInitialization__sinit = 2; }
    return 0;
}
GDGameJ2MEEarlyResourceInitialization__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameJ2MEEarlyResourceInitialization__init_0 :: proc(this: i64) -> i64 {
    ResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameJ2MEEarlyResourceInitialization__initFields(this);
}
GDGameJ2MEEarlyResourceInitialization__new_0 :: proc() -> i64 {
    if GDGameJ2MEEarlyResourceInitialization__sinit != 1 { GDGameJ2MEEarlyResourceInitialization__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameJ2MEEarlyResourceInitialization, jsize_GDGameJ2MEEarlyResourceInitialization);
    GDGameJ2MEEarlyResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameJ2MEEarlyResourceInitialization__m_init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        ResourceInitialization__m_init_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

