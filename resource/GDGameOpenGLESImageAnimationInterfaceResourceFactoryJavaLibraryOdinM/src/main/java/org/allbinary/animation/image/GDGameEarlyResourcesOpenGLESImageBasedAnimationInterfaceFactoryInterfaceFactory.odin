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
// jpackage org.allbinary.animation.image
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.image.opengles.OpenGLImageCacheFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GraphicsFeatureFactory

// jclass GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory extends GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -> i64 {
    if GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return jr_classInitAgain(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit, "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory"); }
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    if jexc != 0 { GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 2; }
    return 0;
}
GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_1(this, jr_str("Early OpenGL Image Animations"));
        if jexc != 0 { return 0; }
        GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
        jr_tpop(jfm);
    return 0;
}
GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0 :: proc() -> i64 {
    if GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 1 { GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
    jfm := jr_enter();
    jbody: {
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_initImageCache_2(this, (jx(OpenGLImageCacheFactory__s_getInstance_0()) or_break jbody), l_level);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_features: i64 = jr_own(Features__s_getInstance_0()); defer jr_ldrop(&l_features);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_IMAGE_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0())) or_break jbody))) or_break jbody)) && jt((jx(jm_isFeature_1(l_features, (jx(jgetf_IMAGE_TO_ARRAY_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0())) or_break jbody))) or_break jbody)))) && jt((jx(jm_isDefault_1(l_features, (jx(jgetf_OPENGL(OpenGLFeatureFactory__s_getInstance_0())) or_break jbody))) or_break jbody)))), jfm) {
            { return 1; }
        } else {
            { return 0; }
        }
    }
    return 0;
}

