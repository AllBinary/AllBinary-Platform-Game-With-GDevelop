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
// jimport org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.game.resource.ResourceInitialization
// jimport org.allbinary.game.init.GDGameStaticInitializer

// jclass J2MEGDGameStaticInitializer extends GDGameStaticInitializer
J2MEGDGameStaticInitializer__sinit: i64 = 0;
J2MEGDGameStaticInitializer__clinit :: proc() -> i64 {
    if J2MEGDGameStaticInitializer__sinit != 0 { return jr_classInitAgain(J2MEGDGameStaticInitializer__sinit, "org.allbinary.game.init.J2MEGDGameStaticInitializer"); }
    J2MEGDGameStaticInitializer__sinit = 1;
    GDGameStaticInitializer__clinit();
    if jexc != 0 { J2MEGDGameStaticInitializer__sinit = 2; }
    return 0;
}
J2MEGDGameStaticInitializer__initFields :: proc(this: i64) -> i64 {
    return 0;
}
J2MEGDGameStaticInitializer__init_2 :: proc(this: i64, p_resourceInitializationArray: i64, p_portion: i64) -> i64 {
    l_resourceInitializationArray: i64 = p_resourceInitializationArray;
    l_portion: i64 = p_portion;
    jfm := jr_enter();
        GDGameStaticInitializer__init_2(this, l_resourceInitializationArray, l_portion);
        if jexc != 0 { return 0; }
        J2MEGDGameStaticInitializer__initFields(this);
        jr_tpop(jfm);
    return 0;
}
J2MEGDGameStaticInitializer__new_2 :: proc(p_resourceInitializationArray: i64, p_portion: i64) -> i64 {
    if J2MEGDGameStaticInitializer__sinit != 1 { J2MEGDGameStaticInitializer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_J2MEGDGameStaticInitializer, jsize_J2MEGDGameStaticInitializer);
    J2MEGDGameStaticInitializer__init_2(this, p_resourceInitializationArray, p_portion);
    if jexc != 0 { return 0; }
    return this;
}
J2MEGDGameStaticInitializer__m_initFeatureResources_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_add_1((jx(FeaturedAnimationInterfaceFactoryInterfaceFactory__s_getInstance_0()) or_break jbody), (jx(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__new_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sget_DEFAULT_IMAGE_ANIMATIONS())) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

