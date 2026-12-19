<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts[position()-1 = <GD_CURRENT_INDEX>]"><xsl:variable name="index" select="count(preceding-sibling::layouts)"/><xsl:text></xsl:text><xsl:choose><xsl:when test="$index=0"><xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.animation.image
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.animation.AnimationBehaviorFactory
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.IndexedAnimationBehaviorFactory
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.image.LazyImageRotationAnimationFactory
// jimport org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
// jimport org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
// jimport org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.image.opengles.OpenGLImageCacheFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.math.PrimitiveIntUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.communication.log.LogFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.media.ScaleProperties
// jimport org.allbinary.logic.StdUtil
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit();
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_specialAnimationResources(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scale(this, jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_halfScale(this, jd2f(jd(jf((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale(this))) / jf(jd(2.0)))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scaleTouchButtons(this, jd(1.0));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_animationScale(this, 1);
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3 :: proc(this: i64, p_hashtable: i64, p_rectangleHashtable: i64, p_rectangleArrayHashtable: i64) -&gt; i64 {
    l_hashtable: i64 = p_hashtable;
    l_rectangleHashtable: i64 = p_rectangleHashtable;
    l_rectangleArrayHashtable: i64 = p_rectangleArrayHashtable;
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4(this, jr_str("Game Image Animations"), l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable);
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3 :: proc(p_hashtable: i64, p_rectangleHashtable: i64, p_rectangleArrayHashtable: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3(this, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -&gt; i64 {
    l_level: i64 = p_level;
        jm_init_2(this, ImageCacheFactory__s_getInstance_0(), l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2 :: proc(this: i64, p_imageCache: i64, p_level: i64) -&gt; i64 {
    l_imageCache: i64 = p_imageCache;
    l_level: i64 = p_level;
        if jt(jm_isInitialized_0(this)) {
            { return 0; }
        }
        for {
            l_NaN: i64 = 0;
            l_angleIncrement: i64 = 1;
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1(this, l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1 :: proc(this: i64, p_level: i64) -&gt; i64 {
    l_level: i64 = p_level;
        if jt(jb(l_level == 1)) {
            { return 1; }
        }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -&gt; i64 {
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_graphicsFeatureFactory: i64 = GraphicsFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = OpenGLFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jb(jt(jm_isFeature_1(l_features, jgetf_IMAGE_GRAPHICS(l_graphicsFeatureFactory))) &amp;&amp; jt(jm_isFeature_1(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS(l_graphicsFeatureFactory))))) &amp;&amp; jt(jm_isDefault_1(l_features, jgetf_OPENGL(l_openGLFeatureFactory))))) &amp;&amp; jt((jb(jt(jm_isFeature_1(l_features, jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory))) || jt(jm_isFeature_1(l_features, jgetf_OPENGL_3D(l_openGLFeatureFactory)))))))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}

</xsl:text></xsl:when><xsl:otherwise><xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.animation.image
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.animation.AnimationBehaviorFactory
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.IndexedAnimationBehaviorFactory
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.image.LazyImageRotationAnimationFactory
// jimport org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
// jimport org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
// jimport org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.image.opengles.OpenGLImageCacheFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.math.PrimitiveIntUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.communication.log.LogFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.media.ScaleProperties
// jimport org.allbinary.logic.StdUtil
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit();
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_specialAnimationResources(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scale(this, jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_halfScale(this, jd2f(jd(jf((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale(this))) / jf(jd(2.0)))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scaleTouchButtons(this, jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_animationScale(this, 1);
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3 :: proc(this: i64, p_hashtable: i64, p_rectangleHashtable: i64, p_rectangleArrayHashtable: i64) -&gt; i64 {
    l_hashtable: i64 = p_hashtable;
    l_rectangleHashtable: i64 = p_rectangleHashtable;
    l_rectangleArrayHashtable: i64 = p_rectangleArrayHashtable;
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4(this, jr_str("Game Image Animations"), l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable);
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3 :: proc(p_hashtable: i64, p_rectangleHashtable: i64, p_rectangleArrayHashtable: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3(this, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -&gt; i64 {
    l_level: i64 = p_level;
        jm_init_2(this, ImageCacheFactory__s_getInstance_0(), l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2 :: proc(this: i64, p_imageCache: i64, p_level: i64) -&gt; i64 {
    l_imageCache: i64 = p_imageCache;
    l_level: i64 = p_level;
        if jt(jm_isInitialized_0(this)) {
            { return 0; }
        }
        for {
            l_NaN: i64 = 0;
            l_angleIncrement: i64 = 1;
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1(this, l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1 :: proc(this: i64, p_level: i64) -&gt; i64 {
    l_level: i64 = p_level;
        if jt(jb(l_level == 1)) {
            { return 1; }
        }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -&gt; i64 {
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_graphicsFeatureFactory: i64 = GraphicsFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = OpenGLFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jb(jt(jm_isFeature_1(l_features, jgetf_IMAGE_GRAPHICS(l_graphicsFeatureFactory))) &amp;&amp; jt(jm_isFeature_1(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS(l_graphicsFeatureFactory))))) &amp;&amp; jt(jm_isDefault_1(l_features, jgetf_OPENGL(l_openGLFeatureFactory))))) &amp;&amp; jt((jb(jt(jm_isFeature_1(l_features, jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory))) || jt(jm_isFeature_1(l_features, jgetf_OPENGL_3D(l_openGLFeatureFactory)))))))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}

</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
