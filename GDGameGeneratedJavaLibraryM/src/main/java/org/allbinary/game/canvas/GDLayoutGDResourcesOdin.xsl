<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.RotationAnimationFactory
// jimport org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.animation.compound.SliderAnimationInterfaceFactory
// jimport org.allbinary.animation.NullAnimationFactory
// jimport org.allbinary.animation.NullRotationAnimationFactory
// jimport org.allbinary.animation.text.CustomTextAnimationFactory
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.GDCustomGameLayerFactory
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
// jimport org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
// jimport org.allbinary.game.layer.GDAnimationBehaviorBase
// jimport org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
// jimport org.allbinary.game.layer.GDPrimitiveDrawing
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
// jimport org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
// jimport org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
// jimport org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
// jimport org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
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
// jimport org.allbinary.media.ScaleProperties
// jimport org.allbinary.game.layer.GDRotationBehaviorFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.game.layer.NullGDGameLayerFactory
// jimport org.allbinary.logic.NullUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources pointFactory basicColorUtil smallBasicColorCacheFactory globals specialAnimationResources animationInterfaceFactoryInterfaceFactory </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sinit = 1;
    SpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_specialAnimationResources(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_animationInterfaceFactoryInterfaceFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__initFields(this);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_scale: i64 = jm_getScaleThreed_1(GDConfig__s_getInstance_0(), jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0()));
        if jexc != 0 { return 0; }
        jm_init_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), 0);
        if jexc != 0 { return 0; }
        l_colorAsInt: i64 = 0;
        l_basicColor: i64 = 0;
        l_size: i64 = 0;
        l_animationInterfaceFactoryInterfaceComposite1: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER1_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite1));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite1: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER1_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite1));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER1_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER1_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite2: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER2_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite2));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite2: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER2_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite2));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER2_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER2_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite3: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER3_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite3));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite3: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER3_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite3));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER3_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INVADER3_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite4: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SHIP_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite4));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite4: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SHIP_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite4));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SHIP_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SHIP_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite5: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BACKGROUND_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite5));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite5: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite5));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BACKGROUND_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BACKGROUND_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite6: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BULLET_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite6));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite6: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BULLET_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite6));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BULLET_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BULLET_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite7: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_LEFT_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite7));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite7: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_LEFT_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite7));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_LEFT_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_LEFT_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite8: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_RIGHT_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite8));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite8: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_RIGHT_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite8));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_RIGHT_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_RIGHT_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite9: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_FIRE_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite9));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite9: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_FIRE_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite9));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_FIRE_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_FIRE_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite10: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SCORETEXT_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite10));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite10: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SCORETEXT_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite10));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SCORETEXT_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SCORETEXT_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_colorAsInt = jm_getARGB_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_basicColorUtil(this), 255, 255, 255, 255);
        if jexc != 0 { return 0; }
        l_basicColor = jm_getAndOrCreate_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_smallBasicColorCacheFactory(this), l_colorAsInt);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), 0);
        if jexc != 0 { return 0; }
        jsetf_basicColor(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, l_basicColor);
        jm_setWidth_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo(this), jr_d2i((jd2f(jd(f64(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory)) / jf(l_scale))))));
        if jexc != 0 { return 0; }
        jm_setHeight_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo(this), ji((jm_getHeight_0(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__new_13(this, l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays(this), GDAnimationBehaviorBaseFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite11: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SCORENUM_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite11));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite11: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SCORENUM_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite11));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SCORENUM_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_SCORENUM_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_colorAsInt = jm_getARGB_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_basicColorUtil(this), 255, 255, 255, 255);
        if jexc != 0 { return 0; }
        l_basicColor = jm_getAndOrCreate_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_smallBasicColorCacheFactory(this), l_colorAsInt);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), 0);
        if jexc != 0 { return 0; }
        jsetf_basicColor(l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, l_basicColor);
        jm_setWidth_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo(this), jr_d2i((jd2f(jd(f64(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory)) / jf(l_scale))))));
        if jexc != 0 { return 0; }
        jm_setHeight_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo(this), ji((jm_getHeight_0(l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__new_13(this, l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays(this), GDAnimationBehaviorBaseFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite12: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite12));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite12: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite12));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite13: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BOMB_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite13));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite13: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BOMB_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite13));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BOMB_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BOMB_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite14: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_COUNT_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite14));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite14: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_COUNT_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite14));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_COUNT_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_COUNT_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_colorAsInt = jm_getARGB_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_basicColorUtil(this), 255, 255, 255, 255);
        if jexc != 0 { return 0; }
        l_basicColor = jm_getAndOrCreate_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_smallBasicColorCacheFactory(this), l_colorAsInt);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), 0);
        if jexc != 0 { return 0; }
        jsetf_basicColor(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, l_basicColor);
        jm_setWidth_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo(this), jr_d2i((jd2f(jd(f64(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory)) / jf(l_scale))))));
        if jexc != 0 { return 0; }
        jm_setHeight_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo(this), ji((jm_getHeight_0(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__new_13(this, l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays(this), GDAnimationBehaviorBaseFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite15: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BOMBTEXTNUM_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite15));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite15: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite15));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BOMBTEXTNUM_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BOMBTEXTNUM_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_colorAsInt = jm_getARGB_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_basicColorUtil(this), 255, 255, 255, 255);
        if jexc != 0 { return 0; }
        l_basicColor = jm_getAndOrCreate_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_smallBasicColorCacheFactory(this), l_colorAsInt);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), 0);
        if jexc != 0 { return 0; }
        jsetf_basicColor(l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, l_basicColor);
        jm_setWidth_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo(this), jr_d2i((jd2f(jd(f64(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory)) / jf(l_scale))))));
        if jexc != 0 { return 0; }
        jm_setHeight_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo(this), ji((jm_getHeight_0(l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__new_13(this, l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays(this), GDAnimationBehaviorBaseFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite16: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BASE_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite16));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite16: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BASE_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite16));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BASE_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BASE_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory(this));
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1 extends GDCustomGameLayerFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1 jouter c_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory c_scale pointFactory
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__new_13 :: proc(p_jouter: i64, p_c_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory: i64, p_c_scale: i64, a1: i64, a2: i64, a3: i64, a4: i64, a5: i64, a6: i64, a7: i64, a8: i64, a9: i64, a10: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uset_jouter(this, p_jouter);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uset_c_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory(this, p_c_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uset_c_scale(this, p_c_scale);
    GDCustomGameLayerFactory__init_10(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
                l_customTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_animationInterfaceFactoryInterfaceArray(this), 0);
                if jexc != 0 { return 0; }
                jsetf_width(l_gdObject, jr_d2i((jd2f(jd(f64(jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_c_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory(this))) / jf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_c_scale(this)))))));
                if jexc != 0 { return 0; }
                jsetf_height(l_gdObject, ji((jm_getHeight_0(l_customTextAnimationFactory))));
                if jexc != 0 { return 0; }
                l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_pointFactory(this)), ji((jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_layerInfo(this)))), ji((jm_getHeight_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_layerInfo(this)))));
                if jexc != 0 { return 0; }
                { return l_rectangle; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2 extends GDCustomGameLayerFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2 jouter c_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory c_scale pointFactory
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__new_13 :: proc(p_jouter: i64, p_c_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory: i64, p_c_scale: i64, a1: i64, a2: i64, a3: i64, a4: i64, a5: i64, a6: i64, a7: i64, a8: i64, a9: i64, a10: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uset_jouter(this, p_jouter);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uset_c_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory(this, p_c_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uset_c_scale(this, p_c_scale);
    GDCustomGameLayerFactory__init_10(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
                l_customTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_animationInterfaceFactoryInterfaceArray(this), 0);
                if jexc != 0 { return 0; }
                jsetf_width(l_gdObject, jr_d2i((jd2f(jd(f64(jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_c_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory(this))) / jf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_c_scale(this)))))));
                if jexc != 0 { return 0; }
                jsetf_height(l_gdObject, ji((jm_getHeight_0(l_customTextAnimationFactory))));
                if jexc != 0 { return 0; }
                l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_pointFactory(this)), ji((jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_layerInfo(this)))), ji((jm_getHeight_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_layerInfo(this)))));
                if jexc != 0 { return 0; }
                { return l_rectangle; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3 extends GDCustomGameLayerFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3 jouter c_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory c_scale pointFactory
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__new_13 :: proc(p_jouter: i64, p_c_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory: i64, p_c_scale: i64, a1: i64, a2: i64, a3: i64, a4: i64, a5: i64, a6: i64, a7: i64, a8: i64, a9: i64, a10: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uset_jouter(this, p_jouter);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uset_c_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory(this, p_c_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uset_c_scale(this, p_c_scale);
    GDCustomGameLayerFactory__init_10(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
                l_customTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_animationInterfaceFactoryInterfaceArray(this), 0);
                if jexc != 0 { return 0; }
                jsetf_width(l_gdObject, jr_d2i((jd2f(jd(f64(jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_c_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory(this))) / jf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_c_scale(this)))))));
                if jexc != 0 { return 0; }
                jsetf_height(l_gdObject, ji((jm_getHeight_0(l_customTextAnimationFactory))));
                if jexc != 0 { return 0; }
                l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_pointFactory(this)), ji((jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_layerInfo(this)))), ji((jm_getHeight_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_layerInfo(this)))));
                if jexc != 0 { return 0; }
                { return l_rectangle; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4 extends GDCustomGameLayerFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4 jouter c_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory c_scale pointFactory
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__new_13 :: proc(p_jouter: i64, p_c_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory: i64, p_c_scale: i64, a1: i64, a2: i64, a3: i64, a4: i64, a5: i64, a6: i64, a7: i64, a8: i64, a9: i64, a10: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uset_jouter(this, p_jouter);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uset_c_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory(this, p_c_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uset_c_scale(this, p_c_scale);
    GDCustomGameLayerFactory__init_10(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
                l_customTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_animationInterfaceFactoryInterfaceArray(this), 0);
                if jexc != 0 { return 0; }
                jsetf_width(l_gdObject, jr_d2i((jd2f(jd(f64(jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_c_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory(this))) / jf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_c_scale(this)))))));
                if jexc != 0 { return 0; }
                jsetf_height(l_gdObject, ji((jm_getHeight_0(l_customTextAnimationFactory))));
                if jexc != 0 { return 0; }
                l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_pointFactory(this)), ji((jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_layerInfo(this)))), ji((jm_getHeight_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_layerInfo(this)))));
                if jexc != 0 { return 0; }
                { return l_rectangle; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.RotationAnimationFactory
// jimport org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.animation.compound.SliderAnimationInterfaceFactory
// jimport org.allbinary.animation.NullAnimationFactory
// jimport org.allbinary.animation.NullRotationAnimationFactory
// jimport org.allbinary.animation.text.CustomTextAnimationFactory
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.GDCustomGameLayerFactory
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
// jimport org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
// jimport org.allbinary.game.layer.GDAnimationBehaviorBase
// jimport org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
// jimport org.allbinary.game.layer.GDPrimitiveDrawing
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
// jimport org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
// jimport org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
// jimport org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
// jimport org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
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
// jimport org.allbinary.media.ScaleProperties
// jimport org.allbinary.game.layer.GDRotationBehaviorFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.game.layer.NullGDGameLayerFactory
// jimport org.allbinary.logic.NullUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources pointFactory basicColorUtil smallBasicColorCacheFactory globals specialAnimationResources animationInterfaceFactoryInterfaceFactory </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sinit = 1;
    SpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_specialAnimationResources(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_animationInterfaceFactoryInterfaceFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory(this, NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__initFields(this);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_scale: i64 = jm_getScaleThreed_1(GDConfig__s_getInstance_0(), jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0()));
        if jexc != 0 { return 0; }
        jm_init_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), 1);
        if jexc != 0 { return 0; }
        l_colorAsInt: i64 = 0;
        l_basicColor: i64 = 0;
        l_size: i64 = 0;
        l_animationInterfaceFactoryInterfaceComposite1: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BACKGROUND_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite1));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite1: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite1));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BACKGROUND_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_BACKGROUND_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory(this, GDCustomGameLayerFactory__new_10(NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays(this), GDRotationBehaviorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite2: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_TITLE_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite2));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite2: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_TITLE_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite2));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_TITLE_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_TITLE_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_colorAsInt = jm_getARGB_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_basicColorUtil(this), 255, 178, 0, 0);
        if jexc != 0 { return 0; }
        l_basicColor = jm_getAndOrCreate_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_smallBasicColorCacheFactory(this), l_colorAsInt);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), 0);
        if jexc != 0 { return 0; }
        jsetf_basicColor(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, l_basicColor);
        jm_setWidth_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo(this), jr_d2i((jd2f(jd(f64(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory)) / jf(l_scale))))));
        if jexc != 0 { return 0; }
        jm_setHeight_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo(this), ji((jm_getHeight_0(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__new_13(this, l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays(this), GDAnimationBehaviorBaseFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite3: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION1_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite3));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite3: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite3));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION1_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION1_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_colorAsInt = jm_getARGB_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_basicColorUtil(this), 255, 250, 251, 133);
        if jexc != 0 { return 0; }
        l_basicColor = jm_getAndOrCreate_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_smallBasicColorCacheFactory(this), l_colorAsInt);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), 0);
        if jexc != 0 { return 0; }
        jsetf_basicColor(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, l_basicColor);
        jm_setWidth_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo(this), jr_d2i((jd2f(jd(f64(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory)) / jf(l_scale))))));
        if jexc != 0 { return 0; }
        jm_setHeight_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo(this), ji((jm_getHeight_0(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__new_13(this, l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays(this), GDAnimationBehaviorBaseFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite4: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION2_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite4));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite4: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite4));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION2_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION2_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_colorAsInt = jm_getARGB_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_basicColorUtil(this), 255, 145, 218, 76);
        if jexc != 0 { return 0; }
        l_basicColor = jm_getAndOrCreate_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_smallBasicColorCacheFactory(this), l_colorAsInt);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), 0);
        if jexc != 0 { return 0; }
        jsetf_basicColor(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, l_basicColor);
        jm_setWidth_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo(this), jr_d2i((jd2f(jd(f64(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory)) / jf(l_scale))))));
        if jexc != 0 { return 0; }
        jm_setHeight_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo(this), ji((jm_getHeight_0(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__new_13(this, l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays(this), GDAnimationBehaviorBaseFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        l_animationInterfaceFactoryInterfaceComposite5: i64 = jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION1B_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this, jm_getAnimationInterfaceFactoryInterfaceArray_0(l_animationInterfaceFactoryInterfaceComposite5));
        if jexc != 0 { return 0; }
        l_baseAnimationInterfaceFactoryInterfaceComposite5: i64 = (jm_getBasicAnimationInterfaceFactoryInstance_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this, jm_getBasicAnimationInterfaceFactoryInterfaceArray_0(l_baseAnimationInterfaceFactoryInterfaceComposite5));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo(this, jm_getRectangle_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION1B_RECTANGLE_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays(this, jm_getRectangleArrayOfArrays_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory(this), jgetf_INSTRUCTION1B_ANIMATION_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_specialAnimationResources(this))));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_colorAsInt = jm_getARGB_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_basicColorUtil(this), 255, 250, 251, 133);
        if jexc != 0 { return 0; }
        l_basicColor = jm_getAndOrCreate_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_smallBasicColorCacheFactory(this), l_colorAsInt);
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), 0);
        if jexc != 0 { return 0; }
        jsetf_basicColor(l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, l_basicColor);
        jm_setWidth_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo(this), jr_d2i((jd2f(jd(f64(jm_getWidth_0(l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory)) / jf(l_scale))))));
        if jexc != 0 { return 0; }
        jm_setHeight_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo(this), ji((jm_getHeight_0(l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__new_13(this, l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0(), jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this)), jr_arrayOf([]i64{jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_globals(this))}), l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays(this), GDAnimationBehaviorBaseFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1 extends GDCustomGameLayerFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1 jouter c_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory c_scale pointFactory
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__new_13 :: proc(p_jouter: i64, p_c_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory: i64, p_c_scale: i64, a1: i64, a2: i64, a3: i64, a4: i64, a5: i64, a6: i64, a7: i64, a8: i64, a9: i64, a10: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uset_jouter(this, p_jouter);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uset_c_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory(this, p_c_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uset_c_scale(this, p_c_scale);
    GDCustomGameLayerFactory__init_10(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
                l_customTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_animationInterfaceFactoryInterfaceArray(this), 0);
                if jexc != 0 { return 0; }
                jsetf_width(l_gdObject, jr_d2i((jd2f(jd(f64(jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_c_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory(this))) / jf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_c_scale(this)))))));
                if jexc != 0 { return 0; }
                jsetf_height(l_gdObject, ji((jm_getHeight_0(l_customTextAnimationFactory))));
                if jexc != 0 { return 0; }
                l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_pointFactory(this)), ji((jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_layerInfo(this)))), ji((jm_getHeight_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_1__uget_layerInfo(this)))));
                if jexc != 0 { return 0; }
                { return l_rectangle; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2 extends GDCustomGameLayerFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2 jouter c_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory c_scale pointFactory
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__new_13 :: proc(p_jouter: i64, p_c_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory: i64, p_c_scale: i64, a1: i64, a2: i64, a3: i64, a4: i64, a5: i64, a6: i64, a7: i64, a8: i64, a9: i64, a10: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uset_jouter(this, p_jouter);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uset_c_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory(this, p_c_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uset_c_scale(this, p_c_scale);
    GDCustomGameLayerFactory__init_10(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
                l_customTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_animationInterfaceFactoryInterfaceArray(this), 0);
                if jexc != 0 { return 0; }
                jsetf_width(l_gdObject, jr_d2i((jd2f(jd(f64(jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_c_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory(this))) / jf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_c_scale(this)))))));
                if jexc != 0 { return 0; }
                jsetf_height(l_gdObject, ji((jm_getHeight_0(l_customTextAnimationFactory))));
                if jexc != 0 { return 0; }
                l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_pointFactory(this)), ji((jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_layerInfo(this)))), ji((jm_getHeight_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_2__uget_layerInfo(this)))));
                if jexc != 0 { return 0; }
                { return l_rectangle; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3 extends GDCustomGameLayerFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3 jouter c_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory c_scale pointFactory
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__new_13 :: proc(p_jouter: i64, p_c_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory: i64, p_c_scale: i64, a1: i64, a2: i64, a3: i64, a4: i64, a5: i64, a6: i64, a7: i64, a8: i64, a9: i64, a10: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uset_jouter(this, p_jouter);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uset_c_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory(this, p_c_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uset_c_scale(this, p_c_scale);
    GDCustomGameLayerFactory__init_10(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
                l_customTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_animationInterfaceFactoryInterfaceArray(this), 0);
                if jexc != 0 { return 0; }
                jsetf_width(l_gdObject, jr_d2i((jd2f(jd(f64(jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_c_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory(this))) / jf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_c_scale(this)))))));
                if jexc != 0 { return 0; }
                jsetf_height(l_gdObject, ji((jm_getHeight_0(l_customTextAnimationFactory))));
                if jexc != 0 { return 0; }
                l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_pointFactory(this)), ji((jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_layerInfo(this)))), ji((jm_getHeight_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_3__uget_layerInfo(this)))));
                if jexc != 0 { return 0; }
                { return l_rectangle; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4 extends GDCustomGameLayerFactory
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4 jouter c_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory c_scale pointFactory
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__new_13 :: proc(p_jouter: i64, p_c_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory: i64, p_c_scale: i64, a1: i64, a2: i64, a3: i64, a4: i64, a5: i64, a6: i64, a7: i64, a8: i64, a9: i64, a10: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uset_jouter(this, p_jouter);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uset_c_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory(this, p_c_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uset_c_scale(this, p_c_scale);
    GDCustomGameLayerFactory__init_10(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
                l_customTextAnimationFactory: i64 = jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_animationInterfaceFactoryInterfaceArray(this), 0);
                if jexc != 0 { return 0; }
                jsetf_width(l_gdObject, jr_d2i((jd2f(jd(f64(jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_c_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory(this))) / jf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_c_scale(this)))))));
                if jexc != 0 { return 0; }
                jsetf_height(l_gdObject, ji((jm_getHeight_0(l_customTextAnimationFactory))));
                if jexc != 0 { return 0; }
                l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_pointFactory(this)), ji((jm_getWidth_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_layerInfo(this)))), ji((jm_getHeight_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_4__uget_layerInfo(this)))));
                if jexc != 0 { return 0; }
                { return l_rectangle; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[16]/name"/>
<xsl:variable name="name2" select="$scene/objects[1]/name"/>
<xsl:variable name="name3" select="$scene/objects[2]/name"/>
<xsl:variable name="name4" select="$scene/objects[3]/name"/>
<xsl:variable name="name5" select="$scene/objects[4]/name"/>
<xsl:variable name="name6" select="$scene/objects[5]/name"/>
<xsl:variable name="name7" select="$scene/objects[6]/name"/>
<xsl:variable name="name8" select="$scene/objects[7]/name"/>
<xsl:variable name="name9" select="$scene/objects[8]/name"/>
<xsl:variable name="name10" select="$scene/objects[9]/name"/>
<xsl:variable name="name11" select="$scene/objects[10]/name"/>
<xsl:variable name="name12" select="$scene/objects[11]/name"/>
<xsl:variable name="name13" select="$scene/objects[12]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[14]/name"/>
<xsl:variable name="name16" select="$scene/objects[15]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
