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
// jimport org.allbinary.game.resource.ResourceLoadingLevelFactory
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.logic.StdUtil

// jclass GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_EARLY_IMAGE_ANIMATIONS: i64 = 0;
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sget_DEFAULT_EARLY_IMAGE_ANIMATIONS :: proc() -> i64 { GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit(); return GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_EARLY_IMAGE_ANIMATIONS; }
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sset_DEFAULT_EARLY_IMAGE_ANIMATIONS :: proc(v: i64) -> i64 { GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit(); GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_EARLY_IMAGE_ANIMATIONS = v; return v; }
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -> i64 {
    if GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return 0; }
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit();
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_EARLY_IMAGE_ANIMATIONS = jr_str("Early Image Animations");
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4(this, l_name, jm_createHashtable_0(StdUtil__s_getInstance_0()), jm_createHashtable_0(StdUtil__s_getInstance_0()), jm_createHashtable_0(StdUtil__s_getInstance_0()));
        if jexc != 0 { return 0; }
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_1 :: proc(p_name: i64) -> i64 {
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    this := jnew(jcid_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_1(this, p_name);
    if jexc != 0 { return 0; }
    return this;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
        jm_initImageCache_2(this, ImageCacheFactory__s_getInstance_0(), l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_initImageCache_2 :: proc(this: i64, p_imageCache: i64, p_level: i64) -> i64 {
    l_imageCache: i64 = p_imageCache;
    l_level: i64 = p_level;
        if jt(jm_isInitialized_0(this)) {
            { return 0; }
        }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1(this, l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -> i64 {
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jm_isFeature_1(l_features, jgetf_IMAGE_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))) && jt(jm_isFeature_1(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))))) && jt(jnot(jm_isDefault_1(l_features, jgetf_OPENGL(OpenGLFeatureFactory__s_getInstance_0())))))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
        if jt(jb(l_level == jm_getLevel_0(jgetf_LOAD_EARLY(ResourceLoadingLevelFactory__s_getInstance_0())))) {
            { return 1; }
        } else {
            { return BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1(this, l_level); }
        }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0 :: proc(this: i64) -> i64 {
    return 0;
}

