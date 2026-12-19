<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.animation.image
// jimport javax.microedition.lcdui.Image
// jimport javax.microedition.lcdui.Font
// jimport org.allbinary.animation.AnimationBehaviorFactory
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.IndexedAnimationBehaviorFactory
// jimport org.allbinary.animation.NullRotationAnimationFactory
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.compound.SliderAnimationInterfaceFactory
// jimport org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
// jimport org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.animation.image.LazyImageRotationAnimationFactory
// jimport org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
// jimport org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
// jimport org.allbinary.animation.text.CustomTextAnimationFactory
// jimport org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
// jimport org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
// jimport org.allbinary.game.resource.ResourceLoadingLevelFactory
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.math.PrimitiveIntUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.communication.log.LogFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.StdUtil
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jfield GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory specialAnimationResources scale NaN angleIncrement sequenceArray
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -&gt; i64 {
    if GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return 0; }
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit();
    return 0;
}
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -&gt; i64 {
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_specialAnimationResources(this, GDGlobalSpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scale(this, jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)));
    if jexc != 0 { return 0; }
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_NaN(this, 0);
    if jexc != 0 { return 0; }
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_angleIncrement(this, 1);
    if jexc != 0 { return 0; }
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_sequenceArray(this, jr_arrayOf([]i64{(-1)}));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0 :: proc(this: i64) -&gt; i64 {
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4(this, jr_str("Game Image Animations"), jm_createHashtable_0(StdUtil__s_getInstance_0()), jm_createHashtable_0(StdUtil__s_getInstance_0()), jm_createHashtable_0(StdUtil__s_getInstance_0()));
        if jexc != 0 { return 0; }
        GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
    return 0;
}
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0 :: proc() -&gt; i64 {
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    this := jnew(jcid_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -&gt; i64 {
    l_level: i64 = p_level;
        jm_init_2(this, ImageCacheFactory__s_getInstance_0(), l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2 :: proc(this: i64, p_imageCache: i64, p_level: i64) -&gt; i64 {
    l_imageCache: i64 = p_imageCache;
    l_level: i64 = p_level;
        if jt(jm_isInitialized_0(this)) {
            { return 0; }
        }
        for {
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil(this), jgetf_EXCEPTION(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1(this, l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1 :: proc(this: i64, p_level: i64) -&gt; i64 {
    l_level: i64 = p_level;
        if jt(jb(l_level == jm_getLevel_0(jgetf_LOAD_GAME(ResourceLoadingLevelFactory__s_getInstance_0())))) {
            { return 1; }
        } else {
            { return BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1(this, l_level); }
        }
    return 0;
}
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -&gt; i64 {
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jm_isFeature_1(l_features, jgetf_IMAGE_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))) &amp;&amp; jt(jm_isFeature_1(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))))) &amp;&amp; jt(jnot(jm_isDefault_1(l_features, jgetf_OPENGL(OpenGLFeatureFactory__s_getInstance_0())))))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
