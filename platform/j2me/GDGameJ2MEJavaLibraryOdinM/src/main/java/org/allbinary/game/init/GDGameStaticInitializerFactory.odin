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
GDGameStaticInitializerFactory__sget_STATIC :: proc() -> i64 { GDGameStaticInitializerFactory__clinit(); return GDGameStaticInitializerFactory__sv_STATIC; }
GDGameStaticInitializerFactory__sset_STATIC :: proc(v: i64) -> i64 { GDGameStaticInitializerFactory__clinit(); GDGameStaticInitializerFactory__sv_STATIC = v; return v; }
GDGameStaticInitializerFactory__clinit :: proc() -> i64 {
    if GDGameStaticInitializerFactory__sinit != 0 { return 0; }
    GDGameStaticInitializerFactory__sinit = 1;
    BasicBuildGameInitializerFactory__clinit();
    GDGameStaticInitializerFactory__sv_STATIC = J2MEGDGameStaticInitializer__new_2(jr_arrayOf([]i64{GDGameJ2MEEarlyResourceInitialization__new_0(), GDGameResourceInitialization__new_0(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__new_0(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__new_0()}), 15);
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
    GDGameStaticInitializerFactory__clinit();
    this := jnew(jcid_GDGameStaticInitializerFactory, jsize_GDGameStaticInitializerFactory);
    GDGameStaticInitializerFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameStaticInitializerFactory__m_getInstance_0 :: proc(this: i64) -> i64 {
        { return GDGameStaticInitializerFactory__sget_STATIC(); }
    return 0;
}

