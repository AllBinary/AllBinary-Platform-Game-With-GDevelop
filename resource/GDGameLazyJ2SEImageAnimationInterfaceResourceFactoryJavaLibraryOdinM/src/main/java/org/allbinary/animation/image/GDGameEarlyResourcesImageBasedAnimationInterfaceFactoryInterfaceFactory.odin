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
// jprivate GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory addRectangles_0
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_EARLY_IMAGE_ANIMATIONS: i64 = 0;
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sget_DEFAULT_EARLY_IMAGE_ANIMATIONS :: proc() -> i64 { return jr_str("Early Image Animations"); }
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sset_DEFAULT_EARLY_IMAGE_ANIMATIONS :: proc(v: i64) -> i64 { if GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 1 { GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_EARLY_IMAGE_ANIMATIONS, v); return v; }
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -> i64 {
    if GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return jr_classInitAgain(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit, "org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"); }
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit();
    jfm := jr_enter();
    jr_sset(&GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_EARLY_IMAGE_ANIMATIONS, jr_str("Early Image Animations"));
    jr_tpop(jfm);
    if jexc != 0 { GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 2; }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4(this, l_name, (jx(jm_createHashtable_0((jx(StdUtil__s_getInstance_0()) or_break jbody))) or_break jbody), (jx(jm_createHashtable_0((jx(StdUtil__s_getInstance_0()) or_break jbody))) or_break jbody), (jx(jm_createHashtable_0((jx(StdUtil__s_getInstance_0()) or_break jbody))) or_break jbody));
        if jexc != 0 { return 0; }
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_1 :: proc(p_name: i64) -> i64 {
    if GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 1 { GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_1(this, p_name);
    if jexc != 0 { return 0; }
    return this;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
    jfm := jr_enter();
    jbody: {
        jm_initImageCache_2(this, (jx(ImageCacheFactory__s_getInstance_0()) or_break jbody), l_level);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_initImageCache_2 :: proc(this: i64, p_imageCache: i64, p_level: i64) -> i64 {
    l_imageCache: i64 = p_imageCache;
    l_level: i64 = p_level;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isInitialized_0(this)) or_break jbody)), jfm) {
            { return 0; }
        }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1(this, l_level);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_features: i64 = jr_own(Features__s_getInstance_0()); defer jr_ldrop(&l_features);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_IMAGE_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0())) or_break jbody))) or_break jbody)) && jt((jx(jm_isFeature_1(l_features, (jx(jgetf_IMAGE_TO_ARRAY_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0())) or_break jbody))) or_break jbody)))) && jt(jnot((jx(jm_isDefault_1(l_features, (jx(jgetf_OPENGL(OpenGLFeatureFactory__s_getInstance_0())) or_break jbody))) or_break jbody))))), jfm) {
            { return 1; }
        } else {
            { return 0; }
        }
    }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_level == (jx(jm_getLevel_0((jx(jgetf_LOAD_EARLY(ResourceLoadingLevelFactory__s_getInstance_0())) or_break jbody))) or_break jbody))), jfm) {
            { return 1; }
        } else {
            { return jr_tv(BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1(this, l_level), jfm); }
        }
    }
    return 0;
}
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0 :: proc(this: i64) -> i64 {
    return 0;
}

