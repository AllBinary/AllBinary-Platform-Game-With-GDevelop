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
// jimport org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.game.resource.ResourceInitialization
// jimport org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory

// jclass GDGameJ2MEAnimationInterfaceFactoryResourceInitialization extends ResourceInitialization
GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__sinit: i64 = 0;
GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__clinit :: proc() -> i64 {
    if GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__sinit != 0 { return jr_classInitAgain(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__sinit, "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization"); }
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__sinit = 1;
    ResourceInitialization__clinit();
    if jexc != 0 { GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__sinit = 2; }
    return 0;
}
GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__init_0 :: proc(this: i64) -> i64 {
    ResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__initFields(this);
    return 0;
}
GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__new_0 :: proc() -> i64 {
    if GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__sinit != 1 { GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization, jsize_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization);
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameJ2MEAnimationInterfaceFactoryResourceInitialization__m_init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_featuredAnimationInterfaceFactoryInterfaceFactory: i64 = jr_own(FeaturedAnimationInterfaceFactoryInterfaceFactory__s_getInstance_0()); defer jr_ldrop(&l_featuredAnimationInterfaceFactoryInterfaceFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(l_featuredAnimationInterfaceFactoryInterfaceFactory, (jx(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__new_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sget_DEFAULT_IMAGE_ANIMATIONS())) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(l_featuredAnimationInterfaceFactoryInterfaceFactory, (jx(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

