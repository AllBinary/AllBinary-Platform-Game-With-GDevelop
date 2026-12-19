<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.NullAnimationFactory
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.RotationAnimationFactory
// jimport org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.animation.text.CustomTextAnimationFactory
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.GDCustomGameLayerFactory
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
// jimport org.allbinary.game.layer.GDAnimationBehaviorBase
// jimport org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.game.layer.GDRotationBehaviorFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.logic.NullUtil

// jclass GDGlobalsGDResources extends SpecialAnimation
// jfield GDGlobalsGDResources basicColorUtil pointFactory smallBasicColorCacheFactory gdUtil gameGlobals gdExtensionGDNodes specialAnimationResources animationInterfaceFactoryInterfaceFactory
GDGlobalsGDResources__sinit: i64 = 0;
GDGlobalsGDResources__sv_instance: i64 = 0;
GDGlobalsGDResources__sget_instance :: proc() -&gt; i64 { GDGlobalsGDResources__clinit(); return GDGlobalsGDResources__sv_instance; }
GDGlobalsGDResources__sset_instance :: proc(v: i64) -&gt; i64 { GDGlobalsGDResources__clinit(); GDGlobalsGDResources__sv_instance = v; return v; }
GDGlobalsGDResources__clinit :: proc() -&gt; i64 {
    if GDGlobalsGDResources__sinit != 0 { return 0; }
    GDGlobalsGDResources__sinit = 1;
    SpecialAnimation__clinit();
    GDGlobalsGDResources__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GDGlobalsGDResources__initFields :: proc(this: i64) -&gt; i64 {
    GDGlobalsGDResources__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDResources__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDResources__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDResources__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDResources__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDResources__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDResources__uset_specialAnimationResources(this, GDGlobalSpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDResources__uset_animationInterfaceFactoryInterfaceFactory(this, GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGlobalsGDResources__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GDGlobalsGDResources__clinit();
        if jt(jb(GDGlobalsGDResources__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GDGlobalsGDResources__sset_instance(GDGlobalsGDResources__new_0());
            if jexc != 0 { return 0; }
        }
        { return GDGlobalsGDResources__sget_instance(); }
    return 0;
}
GDGlobalsGDResources__s_getInstance_0 :: proc() -&gt; i64 {
    GDGlobalsGDResources__clinit();
        { return GDGlobalsGDResources__sget_instance(); }
    return 0;
}
GDGlobalsGDResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GDGlobalsGDResources__initFields(this);
        jm_putF_3(GDGlobalsGDResources__uget_logUtil(this), jgetf_START(GDGlobalsGDResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGlobalsGDResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = OpenGLFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_isThreed: i64 = 0;
        if jt(jb(jt(jm_isFeature_1(l_features, jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory))) || jt(jm_isFeature_1(l_features, jgetf_OPENGL_3D(l_openGLFeatureFactory))))) {
            l_isThreed = 1;
        }
        jm_init_1(GDGlobalsGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), (-1));
        if jexc != 0 { return 0; }
        l_scale: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
        if jexc != 0 { return 0; }
        l_colorAsInt: i64 = 0;
        l_basicColor: i64 = 0;
        l_size: i64 = 0;
        jm_putF_3(GDGlobalsGDResources__uget_logUtil(this), jgetf_END(GDGlobalsGDResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGlobalsGDResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGlobalsGDResources__new_0 :: proc() -&gt; i64 {
    GDGlobalsGDResources__clinit();
    this := jnew(jcid_GDGlobalsGDResources, jsize_GDGlobalsGDResources);
    GDGlobalsGDResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
