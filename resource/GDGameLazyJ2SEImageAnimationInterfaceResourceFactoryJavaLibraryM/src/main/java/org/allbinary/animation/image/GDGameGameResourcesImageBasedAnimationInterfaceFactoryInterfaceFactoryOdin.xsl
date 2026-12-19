<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template name="odinString">
  <xsl:param name="s"/>
  <xsl:if test="string-length($s)">
    <xsl:variable name="c" select="substring($s,1,1)"/>
    <xsl:choose>
      <xsl:when test="$c='&quot;' or $c='\'"><xsl:text>\</xsl:text><xsl:value-of select="$c"/></xsl:when>
      <xsl:when test="$c='&#10;'"><xsl:text>\n</xsl:text></xsl:when>
      <xsl:otherwise><xsl:value-of select="$c"/></xsl:otherwise>
    </xsl:choose>
    <xsl:call-template name="odinString"><xsl:with-param name="s" select="substring($s,2)"/></xsl:call-template>
  </xsl:if>
</xsl:template>

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts[position()-1 = <GD_CURRENT_INDEX>]"><xsl:variable name="index" select="count(preceding-sibling::layouts)"/><xsl:text>// Generated Code Do Not Modify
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
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
// jimport org.allbinary.game.resource.ResourceLoadingLevelFactory
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.math.PrimitiveIntUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.communication.log.LogFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.media.ScaleProperties
// jimport org.allbinary.logic.StdUtil
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory stringUtil pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale NaN angleIncrement sequenceArray
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit = 1;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit();
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_specialAnimationResources(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scale(this, jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_halfScale(this, jd2f(jd(jf((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale(this))) / jf(jd(2.0)))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scaleTouchButtons(this, </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>))</xsl:text></xsl:when><xsl:otherwise><xsl:text>jd(1.0)</xsl:text></xsl:otherwise></xsl:choose><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_animationScale(this, 1);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_NaN(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_angleIncrement(this, 1);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_sequenceArray(this, jr_arrayOf([]i64{(-1)}));
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0 :: proc(this: i64) -&gt; i64 {
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4(this, jr_str("Game Image Animations"), jm_createHashtable_0(StdUtil__s_getInstance_0()), jm_createHashtable_0(StdUtil__s_getInstance_0()), jm_createHashtable_0(StdUtil__s_getInstance_0()));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1 :: proc(this: i64, p_level: i64) -&gt; i64 {
    l_level: i64 = p_level;
        jm_init_2(this, ImageCacheFactory__s_getInstance_0(), l_level);
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2 :: proc(this: i64, p_imageCache: i64, p_level: i64) -&gt; i64 {
    l_imageCache: i64 = p_imageCache;
    l_level: i64 = p_level;
        if jt(jm_isInitialized_0(this)) {
            { return 0; }
        }
        for {
            l_gameTickDisplayInfoSingleton: i64 = GameTickDisplayInfoSingleton__s_getInstance_0();
            if jexc != 0 { break; }
</xsl:text>
<xsl:for-each select="objects">
  <xsl:variable name="obj" select="name"/>
  <xsl:variable name="key" select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
  <xsl:variable name="instance" select="../instances[name=$obj][1]"/>
  <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
  <xsl:variable name="method"><xsl:value-of select="name"/><xsl:choose>
    <xsl:when test="type='Sprite'">SpriteAnimations</xsl:when>
    <xsl:when test="type='TextObject::Text'">TextObjectAnimations</xsl:when>
    <xsl:otherwise><xsl:message terminate="yes">Unsupported Janet animation type</xsl:message></xsl:otherwise>
  </xsl:choose></xsl:variable>
  <xsl:text>            jm_add</xsl:text><xsl:value-of select="$method"/><xsl:text>_1(this, l_imageCache);
            if jexc != 0 { break; }
</xsl:text></xsl:for-each><xsl:text>            jm_init_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3(jm_getHashtable_0(this), jm_getRectangleHashtable_0(this), jm_getRectangleArrayOfArraysHashtable_0(this)), (-1));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1(this, l_level);
        if jexc != 0 { return 0; }
    return 0;
}
</xsl:text>
<xsl:for-each select="objects">
  <xsl:variable name="obj" select="name"/>
  <xsl:variable name="key" select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
  <xsl:variable name="instance" select="../instances[name=$obj][1]"/>
  <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
  <xsl:variable name="method"><xsl:value-of select="name"/><xsl:choose>
    <xsl:when test="type='Sprite'">SpriteAnimations</xsl:when>
    <xsl:when test="type='TextObject::Text'">TextObjectAnimations</xsl:when>
    <xsl:otherwise><xsl:message terminate="yes">Unsupported Janet animation type</xsl:message></xsl:otherwise>
  </xsl:choose></xsl:variable>
  <xsl:text></xsl:text><xsl:choose><xsl:when test="type='Sprite'"><xsl:text>GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_add</xsl:text><xsl:value-of select="$obj"/><xsl:text>SpriteAnimations_1 :: proc(this: i64, p_imageCache: i64) -&gt; i64 {
    l_imageCache: i64 = p_imageCache;
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray: i64 = jm_get_1(jm_getHashtableP_0(l_imageCache), jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray == 0)) {
            jthrow(Exception__new_1(jr_str("</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")));
            if jexc != 0 { return 0; }
        } else {
            jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil(this), jr_str("</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray found"), this, jgetf_INIT(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings(this)));
            if jexc != 0 { return 0; }
        }
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: i64 = jr_arrayOf([]i64{</xsl:text><xsl:choose><xsl:when test="$obj='Background'"><xsl:text>GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__new_4(this, </xsl:text></xsl:when><xsl:otherwise><xsl:text>LazyImageRotationAnimationFactory__new_3(</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text><xsl:value-of select="$index+1"/><xsl:text>, </xsl:text><xsl:value-of select="position()-1"/><xsl:text>, AllBinaryJ2SEImageRotationAnimationFactory__new_6(jr_aget(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray, 0), jm_getWidth_0(jr_aget(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray, 0)), jm_getHeight_0(jr_aget(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray, 0)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2(</xsl:text><xsl:choose><xsl:when test="animations[1]/directions[1]/looping='true'"><xsl:text>(-1)</xsl:text></xsl:when><xsl:otherwise><xsl:text>1</xsl:text></xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:choose><xsl:when test="animations[1]/directions[1]/timeBetweenFrames"><xsl:text></xsl:text><xsl:value-of select="round(animations[1]/directions[1]/timeBetweenFrames*1000)"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text>1000</xsl:text></xsl:otherwise></xsl:choose><xsl:text>), 1))});
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: i64 = jr_newArray(0);
        if jexc != 0 { return 0; }
        jm_add_2(this, jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)), AnimationInterfaceFactoryInterfaceComposite__new_1(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        if jexc != 0 { return 0; }
        jm_add_2(this, jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)), BaseAnimationInterfaceFactoryInterfaceComposite__new_1(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory(this), 0, 0), </xsl:text><xsl:choose><xsl:when test="$instance/width != 0 and $instance/height != 0"><xsl:text></xsl:text><xsl:value-of select="$instance/width"/><xsl:text>, </xsl:text><xsl:value-of select="$instance/height"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:choose><xsl:when test="$instance"><xsl:text>jm_getWidth_0(jr_aget(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray, 0))</xsl:text></xsl:when><xsl:otherwise><xsl:text>jm_getHeight_0(jr_aget(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray, 0))</xsl:text></xsl:otherwise></xsl:choose><xsl:text>, jm_getHeight_0(jr_aget(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray, 0))</xsl:text></xsl:otherwise></xsl:choose><xsl:text>);
        if jexc != 0 { return 0; }
        jm_addRectangle_2(this, jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)), l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo);
        if jexc != 0 { return 0; }
</xsl:text><xsl:choose><xsl:when test="not(string(animations[1]/name))"><xsl:text></xsl:text><xsl:choose><xsl:when test="$mask"><xsl:text>        l_rectangleArrayOfArrays: i64 = jr_newArray2(1, 360);
        if jexc != 0 { return 0; }
        l_hackScale: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale(this);
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>1CollisionMask: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory(this), jr_d2i((jd2f(jd(jf(jd(</xsl:text><xsl:value-of select="$mask/array[1]/x"/><xsl:text>.0)) * jf(l_hackScale))))), jr_d2i((jd2f(jd(jf(jd(</xsl:text><xsl:value-of select="$mask/array[1]/y"/><xsl:text>.0)) * jf(l_hackScale)))))), jr_d2i((jd2f(jd(jf(jd2f(jl2d((ji(</xsl:text><xsl:value-of select="$mask/array[3]/x"/><xsl:text> - </xsl:text><xsl:value-of select="$mask/array[1]/x"/><xsl:text>))))) * jf(l_hackScale))))), jr_d2i((jd2f(jd(jf(jd2f(jl2d((ji(</xsl:text><xsl:value-of select="$mask/array[4]/y"/><xsl:text> - </xsl:text><xsl:value-of select="$mask/array[1]/y"/><xsl:text>))))) * jf(l_hackScale))))));
        if jexc != 0 { return 0; }
        if true {
            l_index2: i64 = 0;
            jfirst_N70259 := true;
            for {
                if !jfirst_N70259 {
                    l_index2 = ji(l_index2 + 1);
                }
                jfirst_N70259 = false;
                if !jt(jb(l_index2 &lt; 1)) { break; }
            if true {
                l_index: i64 = 0;
                jfirst_N70267 := true;
                for {
                    if !jfirst_N70267 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N70267 = false;
                    if !jt(jb(l_index &lt; 360)) { break; }
                jr_aset(jr_aget(l_rectangleArrayOfArrays, l_index2), l_index, l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>1CollisionMask);
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addRectangleArrayOfArrays_2(this, jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)), l_rectangleArrayOfArrays);
        if jexc != 0 { return 0; }
</xsl:text></xsl:when><xsl:otherwise><xsl:text>        l_rectangleArrayOfArrays: i64 = jr_newArray2(1, 360);
        if jexc != 0 { return 0; }
        l_autoScale: i64 = jd(1.0);
        l_newX: i64 = jidiv((jlsub(jd2f(jd(jf(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo)) * jf(jd(1.44)))), jm_getWidth_0(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo))), 2);
        if jexc != 0 { return 0; }
        l_newY: i64 = jidiv((jlsub(jd2f(jd(jf(jm_getHeight_0(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo)) * jf(jd(1.44)))), jm_getHeight_0(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo))), 2);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>RotationCollisionMask: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory(this), jr_d2i((jd2f(jd(jf(jd2f(jd(jf(l_newX) * jf(jd(3.0))))) * jf(l_autoScale))))), jr_d2i((jd2f(jd(jf(jd2f(jd(jf(l_newY) * jf(jd(3.0))))) * jf(l_autoScale)))))), ji((jd2f(jd(jf(ji(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo) * 3)) * jf(l_autoScale))))), ji((jd2f(jd(jf(ji(jm_getHeight_0(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo) * 3)) * jf(l_autoScale))))));
        if jexc != 0 { return 0; }
        if true {
            l_index2: i64 = 0;
            jfirst_N74534 := true;
            for {
                if !jfirst_N74534 {
                    l_index2 = ji(l_index2 + 1);
                }
                jfirst_N74534 = false;
                if !jt(jb(l_index2 &lt; 1)) { break; }
            if true {
                l_index: i64 = 0;
                jfirst_N74542 := true;
                for {
                    if !jfirst_N74542 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N74542 = false;
                    if !jt(jb(l_index &lt; 360)) { break; }
                jr_aset(jr_aget(l_rectangleArrayOfArrays, l_index2), l_index, l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>RotationCollisionMask);
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addRectangleArrayOfArrays_2(this, jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)), l_rectangleArrayOfArrays);
        if jexc != 0 { return 0; }
</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>    return 0;
}
</xsl:text></xsl:when><xsl:otherwise><xsl:text>GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_add</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextObjectAnimations_1 :: proc(this: i64, p_imageCache: i64) -&gt; i64 {
    l_imageCache: i64 = p_imageCache;
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextAnimationSize: i64 = (jidiv(ji(</xsl:text><xsl:value-of select="characterSize"/><xsl:text> * 3), 2));
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: i64 = jr_arrayOf([]i64{CustomTextAnimationFactory__new_3(jr_str("</xsl:text><xsl:call-template name="odinString"><xsl:with-param name="s" select="string"/></xsl:call-template><xsl:text>"), l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory__s_getInstance_0())});
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: i64 = jr_newArray(0);
        if jexc != 0 { return 0; }
        jm_add_2(this, jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)), AnimationInterfaceFactoryInterfaceComposite__new_1(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        if jexc != 0 { return 0; }
        jm_add_2(this, jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)), BaseAnimationInterfaceFactoryInterfaceComposite__new_1(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory(this), 0, 0), ji(l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextAnimationSize * (ji(12 - 1))), l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextAnimationSize);
        if jexc != 0 { return 0; }
        jm_addRectangle_2(this, jgetf_</xsl:text><xsl:value-of select="$key"/><xsl:text>_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources(this)), l_</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo);
        if jexc != 0 { return 0; }
    return 0;
}
</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:for-each><xsl:text>GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1 :: proc(this: i64, p_level: i64) -&gt; i64 {
    l_level: i64 = p_level;
        if jt(jb(l_level == jm_getLevel_0(jgetf_LOAD_GAME(ResourceLoadingLevelFactory__s_getInstance_0())))) {
            { return 1; }
        } else {
            { return BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1(this, l_level); }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0 :: proc(this: i64) -&gt; i64 {
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jm_isFeature_1(l_features, jgetf_IMAGE_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))) &amp;&amp; jt(jm_isFeature_1(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS(GraphicsFeatureFactory__s_getInstance_0()))))) &amp;&amp; jt(jnot(jm_isDefault_1(l_features, jgetf_OPENGL(OpenGLFeatureFactory__s_getInstance_0())))))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}

</xsl:text><xsl:choose><xsl:when test="objects[type='Sprite' and name='Background']"><xsl:text>// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 extends LazyImageRotationAnimationFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 jouter
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__new_4 :: proc(p_jouter: i64, a1: i64, a2: i64, a3: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__uset_jouter(this, p_jouter);
    LazyImageRotationAnimationFactory__init_3(this, a1, a2, a3);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__m_setInitialScale_1 :: proc(this: i64, p_scaleProperties: i64) -&gt; i64 {
    l_scaleProperties: i64 = p_scaleProperties;
                l_scaleProperties1: i64 = ScaleProperties__new_0();
                if jexc != 0 { return 0; }
                jsetf_shouldScale(l_scaleProperties1, jgetf_shouldScale(l_scaleProperties));
                jsetf_scaleX(l_scaleProperties1, jidiv(ji(jgetf_scaleX(l_scaleProperties) * 116), 100));
                jsetf_scaleY(l_scaleProperties1, jidiv(ji(jgetf_scaleY(l_scaleProperties) * 116), 100));
                jsetf_scaleWidth(l_scaleProperties1, jidiv(ji(jgetf_scaleWidth(l_scaleProperties) * 116), 100));
                jsetf_scaleHeight(l_scaleProperties1, jidiv(ji(jgetf_scaleHeight(l_scaleProperties) * 116), 100));
                LazyImageRotationAnimationFactory__m_setInitialScale_1(this, l_scaleProperties1);
                if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
