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

// jclass GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory extends GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -> i64 {
    if GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return 0; }
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    return 0;
}
GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0 :: proc(this: i64) -> i64 {
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__init_1(this, jr_str("OpenGL Image Animations"));
        if jexc != 0 { return 0; }
        GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
    return 0;
}
GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0 :: proc() -> i64 {
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    this := jnew(jcid_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__m_initImageCache_2(this, OpenGLImageCacheFactory__s_getInstance_0(), l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -> i64 {
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jm_isFeature_1(l_features, jgetf_IMAGE_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))) && jt(jm_isFeature_1(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))))) && jt(jm_isDefault_1(l_features, jgetf_OPENGL(OpenGLFeatureFactory__s_getInstance_0()))))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}

