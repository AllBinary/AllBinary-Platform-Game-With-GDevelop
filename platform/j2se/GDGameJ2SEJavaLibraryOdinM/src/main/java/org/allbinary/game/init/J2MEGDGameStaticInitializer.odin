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
    if J2MEGDGameStaticInitializer__sinit != 0 { return 0; }
    J2MEGDGameStaticInitializer__sinit = 1;
    GDGameStaticInitializer__clinit();
    return 0;
}
J2MEGDGameStaticInitializer__initFields :: proc(this: i64) -> i64 {
    return 0;
}
J2MEGDGameStaticInitializer__init_2 :: proc(this: i64, p_resourceInitializationArray: i64, p_portion: i64) -> i64 {
    l_resourceInitializationArray: i64 = p_resourceInitializationArray;
    l_portion: i64 = p_portion;
        GDGameStaticInitializer__init_2(this, l_resourceInitializationArray, l_portion);
        if jexc != 0 { return 0; }
        J2MEGDGameStaticInitializer__initFields(this);
    return 0;
}
J2MEGDGameStaticInitializer__new_2 :: proc(p_resourceInitializationArray: i64, p_portion: i64) -> i64 {
    J2MEGDGameStaticInitializer__clinit();
    this := jnew(jcid_J2MEGDGameStaticInitializer, jsize_J2MEGDGameStaticInitializer);
    J2MEGDGameStaticInitializer__init_2(this, p_resourceInitializationArray, p_portion);
    if jexc != 0 { return 0; }
    return this;
}
J2MEGDGameStaticInitializer__m_initFeatureResources_0 :: proc(this: i64) -> i64 {
        jm_add_1(FeaturedAnimationInterfaceFactoryInterfaceFactory__s_getInstance_0(), GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__new_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sget_DEFAULT_IMAGE_ANIMATIONS()));
        if jexc != 0 { return 0; }
    return 0;
}

