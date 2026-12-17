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
// jimport org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.game.resource.ResourceInitialization

// jclass GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization extends ResourceInitialization
GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__sinit: i64 = 0;
GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__clinit :: proc() -> i64 {
    if GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__sinit != 0 { return 0; }
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__sinit = 1;
    ResourceInitialization__clinit();
    return 0;
}
GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__init_0 :: proc(this: i64) -> i64 {
    ResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__initFields(this);
    return 0;
}
GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__new_0 :: proc() -> i64 {
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__clinit();
    this := jnew(jcid_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization, jsize_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization);
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization__m_init_0 :: proc(this: i64) -> i64 {
        l_featuredAnimationInterfaceFactoryInterfaceFactory: i64 = FeaturedAnimationInterfaceFactoryInterfaceFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_add_1(l_featuredAnimationInterfaceFactoryInterfaceFactory, GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_1(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sget_DEFAULT_EARLY_IMAGE_ANIMATIONS()));
        if jexc != 0 { return 0; }
        jm_add_1(l_featuredAnimationInterfaceFactoryInterfaceFactory, GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0());
        if jexc != 0 { return 0; }
    return 0;
}

