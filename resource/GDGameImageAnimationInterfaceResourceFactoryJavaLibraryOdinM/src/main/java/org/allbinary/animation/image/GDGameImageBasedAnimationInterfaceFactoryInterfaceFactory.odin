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
// jimport org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.logic.StdUtil

// jclass GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_IMAGE_ANIMATIONS: i64 = 0;
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sget_DEFAULT_IMAGE_ANIMATIONS :: proc() -> i64 { GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit(); return GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_IMAGE_ANIMATIONS; }
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sset_DEFAULT_IMAGE_ANIMATIONS :: proc(v: i64) -> i64 { GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit(); GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_IMAGE_ANIMATIONS = v; return v; }
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -> i64 {
    if GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return 0; }
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit();
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__sv_DEFAULT_IMAGE_ANIMATIONS = jr_str("Image Animations");
    return 0;
}
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__init_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4(this, l_name, jm_createHashtable_0(StdUtil__s_getInstance_0()), jm_createHashtable_0(StdUtil__s_getInstance_0()), jm_createHashtable_0(StdUtil__s_getInstance_0()));
        if jexc != 0 { return 0; }
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
    return 0;
}
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__new_1 :: proc(p_name: i64) -> i64 {
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    this := jnew(jcid_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__init_1(this, p_name);
    if jexc != 0 { return 0; }
    return this;
}
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
        jm_initImageCache_2(this, ImageCacheFactory__s_getInstance_0(), l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__m_initImageCache_2 :: proc(this: i64, p_imageCache: i64, p_level: i64) -> i64 {
    l_imageCache: i64 = p_imageCache;
    l_level: i64 = p_level;
        if jt(jm_isInitialized_0(this)) {
            { return 0; }
        }
        l_portion: i64 = 120;
        l_loadingString: i64 = jr_concat(jm_toString_0(this), jr_str(" Loading: "));
        if jexc != 0 { return 0; }
        l_index: i64 = 0;
        l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(l_progressCanvas, l_portion, jr_concat(l_loadingString, jr_strOfLong(jr_postinc(&l_index))));
        if jexc != 0 { return 0; }
        jm_addRectangles_0(this);
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(l_progressCanvas, l_portion, jr_concat(l_loadingString, jr_strOfLong(jr_postinc(&l_index))));
        if jexc != 0 { return 0; }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1(this, l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
        if jt(jb(jt(jb(l_level > 0)) && jt(jb(l_level < ji(Integer__sget_MAX_VALUE() - 100))))) {
            { return 1; }
        } else {
            { return BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1(this, l_level); }
        }
    return 0;
}
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -> i64 {
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jm_isFeature_1(l_features, jgetf_IMAGE_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))) && jt(jm_isFeature_1(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))))) && jt(jnot(jm_isDefault_1(l_features, jgetf_OPENGL(OpenGLFeatureFactory__s_getInstance_0())))))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0 :: proc(this: i64) -> i64 {
    return 0;
}

