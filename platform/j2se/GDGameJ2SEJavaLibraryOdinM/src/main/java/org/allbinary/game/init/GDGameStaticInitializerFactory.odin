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
// jimport org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization

// jclass GDGameStaticInitializerFactory extends BasicBuildGameInitializerFactory
GDGameStaticInitializerFactory__sinit: i64 = 0;
GDGameStaticInitializerFactory__sv_STATIC: i64 = 0;
GDGameStaticInitializerFactory__sget_STATIC :: proc() -> i64 { if GDGameStaticInitializerFactory__sinit != 1 { GDGameStaticInitializerFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameStaticInitializerFactory__sv_STATIC); }
GDGameStaticInitializerFactory__sset_STATIC :: proc(v: i64) -> i64 { if GDGameStaticInitializerFactory__sinit != 1 { GDGameStaticInitializerFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameStaticInitializerFactory__sv_STATIC, v); return v; }
GDGameStaticInitializerFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jbody: {
    jr_sset(&GDGameStaticInitializerFactory__sv_STATIC, J2MEGDGameStaticInitializer__new_2(jr_arrayOfR([]i64{(jx(GDGameJ2MEEarlyResourceInitialization__new_0()) or_break jbody), (jx(GDGameResourceInitialization__new_0()) or_break jbody), (jx(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__new_0()) or_break jbody), (jx(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__new_0()) or_break jbody)}), 15));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameStaticInitializerFactory__clinit :: proc() -> i64 {
    if GDGameStaticInitializerFactory__sinit != 0 { return jr_classInitAgain(GDGameStaticInitializerFactory__sinit, "org.allbinary.game.init.GDGameStaticInitializerFactory"); }
    GDGameStaticInitializerFactory__sinit = 1;
    BasicBuildGameInitializerFactory__clinit();
    if jexc != 0 { GDGameStaticInitializerFactory__sinit = 2; return 0; }
    GDGameStaticInitializerFactory__sbody();
    if jexc != 0 { GDGameStaticInitializerFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameStaticInitializerFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameStaticInitializerFactory__init_0 :: proc(this: i64) -> i64 {
    BasicBuildGameInitializerFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameStaticInitializerFactory__initFields(this);
}
GDGameStaticInitializerFactory__new_0 :: proc() -> i64 {
    if GDGameStaticInitializerFactory__sinit != 1 { GDGameStaticInitializerFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameStaticInitializerFactory, jsize_GDGameStaticInitializerFactory);
    GDGameStaticInitializerFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameStaticInitializerFactory__m_getInstance_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameStaticInitializerFactory__sget_STATIC(), jfm); }
    return 0;
}

