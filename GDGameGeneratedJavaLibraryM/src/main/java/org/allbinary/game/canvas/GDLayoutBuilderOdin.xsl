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
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.input.GameInputProcessorUtil
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEvent
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEventListener
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNodeStats
// jimport org.allbinary.game.layout.GDInitialVariables
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.displayable.MyCanvas
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name1"/><xsl:text>MotionGestureEventListener
// jimport org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.util.event.AllBinaryEventObject
// jimport org.allbinary.thread.NullRunnable
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.game.layout.GDUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder nullUtil arrayUtil pointFactory basicColorUtil smallBasicColorCacheFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory objectStrings gdNodeStatsFactory gdUtil gameGlobals gdExtensionGDNodes globals gdGlobalsObjectsFactory gdObjectsFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__sinit = 1;
    SpecialAnimation__clinit();
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_objectStrings(this, GDObjectStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdGlobalsObjectsFactory(this, GDGlobalsGDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdObjectsFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createSpecialAnimationImageResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this))), jr_str("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createSpecialAnimationTouchImageResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this))), jr_str("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources")), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createSpecialAnimationGDResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createGlobalSpecialAnimationImageResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this))), jr_str("GDGlobalSpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createGlobalsSpecialAnimationGDResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GDGlobalsGDResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__initFields(this);
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = 1;
        l_scaleTouchButtons: i64 = jd(1.0);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jm_toString_0(jm_appendfloat_1(jm_append_1(jm_append_1(StringMaker__new_0(), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this))), jr_str(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ")), l_scale)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        // local class MouseBaseMotionGestureEventListener
        jsetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this), MouseBaseMotionGestureEventListener__new_0());
        if jexc != 0 { return 0; }
        jsetf_lastPointGDNode(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__new_2(this, (-14489)));
        if jexc != 0 { return 0; }
        jsetf_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__new_2(this, (-19564)));
        if jexc != 0 { return 0; }
        l_externalEventNodes: i64 = 0;
        l_externalLayoutNodes: i64 = 0;
        l_externalActionNodes: i64 = 0;
        l_externalConditionNodes: i64 = 0;
        l_externalOtherEventNodes: i64 = 0;
        l_externalObjectEventNodes: i64 = 0;
        l_actionNodes: i64 = 0;
        l_conditionNodes: i64 = 0;
        l_otherEventNodes: i64 = 0;
        l_objectEventNodes: i64 = 0;
        l_nodeArray: i64 = jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this));
        l_size: i64 = jr_alen(l_nodeArray);
        l_globalImageResources: i64 = jm_createGlobalSpecialAnimationImageResources_0(this);
        if jexc != 0 { return 0; }
        l_imageResources: i64 = jm_createSpecialAnimationImageResources_0(this);
        if jexc != 0 { return 0; }
        l_touchImageResources: i64 = jm_createSpecialAnimationTouchImageResources_0(this);
        if jexc != 0 { return 0; }
        l_globalResources: i64 = jm_createGlobalsSpecialAnimationGDResources_0(this);
        if jexc != 0 { return 0; }
        l_resources: i64 = jm_createSpecialAnimationGDResources_0(this);
        if jexc != 0 { return 0; }
        l_externalEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalLayoutNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalActionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalConditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalOtherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalObjectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_actionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_conditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_otherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_objectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        for {
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        jm_build_0(this);
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_build_0 :: proc(this: i64) -&gt; i64 {
        for {
            jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jd(1.0);
            l_tempGameLayerUtil: i64 = TempGameLayerUtil__s_getInstance_0();
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            l_nodeList19171: i64 = BasicArrayListD__new_0();
            if jexc != 0 { break; }
            l_nodeList20149: i64 = BasicArrayListD__new_0();
            if jexc != 0 { break; }
            l_nodeList20263: i64 = BasicArrayListD__new_0();
            if jexc != 0 { break; }
            l_nodeList20359: i64 = BasicArrayListD__new_0();
            if jexc != 0 { break; }
            l_nodeList20608: i64 = BasicArrayListD__new_0();
            if jexc != 0 { break; }
            l_nodeList20882: i64 = BasicArrayListD__new_0();
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_anyKeyProcessorArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)), 0) == 0)) {
                jr_aset(jgetf_anyKeyProcessorArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)), 0, GameInputProcessor__s_getInstance_0());
                if jexc != 0 { break; }
            }
            GameInputProcessorUtil__s_init_1(jgetf_inputProcessorArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)));
            if jexc != 0 { break; }
            GameInputProcessorUtil__s_init_1(jgetf_unmappedInputProcessorArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)));
            if jexc != 0 { break; }
            jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jr_str("DepartScene - completed newCanvas is now false"), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
            if jexc != 0 { break; }
            jsetf_newCanvas(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobalsFactory(this), 0);
            jsetf_initialized(jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)), 1);
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}

// jclass MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener
// jfield MouseBaseMotionGestureEventListener gameGlobalsFactory globals
// jouter MouseBaseMotionGestureEventListener GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
MouseBaseMotionGestureEventListener__sinit: i64 = 0;
MouseBaseMotionGestureEventListener__clinit :: proc() -&gt; i64 {
    if MouseBaseMotionGestureEventListener__sinit != 0 { return 0; }
    MouseBaseMotionGestureEventListener__sinit = 1;
    GDMotionGestureEventListener__clinit();
    return 0;
}
MouseBaseMotionGestureEventListener__initFields :: proc(this: i64) -&gt; i64 {
    MouseBaseMotionGestureEventListener__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    MouseBaseMotionGestureEventListener__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
MouseBaseMotionGestureEventListener__init_0 :: proc(this: i64) -&gt; i64 {
    GDMotionGestureEventListener__init_0(this);
    if jexc != 0 { return 0; }
    return MouseBaseMotionGestureEventListener__initFields(this);
}
MouseBaseMotionGestureEventListener__new_0 :: proc() -&gt; i64 {
    MouseBaseMotionGestureEventListener__clinit();
    this := jnew(jcid_MouseBaseMotionGestureEventListener, jsize_MouseBaseMotionGestureEventListener);
    MouseBaseMotionGestureEventListener__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
MouseBaseMotionGestureEventListener__m_onMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
                for {
                    if jt(jnot(MouseBaseMotionGestureEventListener__uget_initialized(this))) {
                        { return 0; }
                    }
                    jsetf_point(MouseBaseMotionGestureEventListener__uget_gameGlobalsFactory(this), jm_getCurrentPoint_0(l_motionGestureEvent));
                    if jexc != 0 { break; }
                    jm_add_1(jr_aget(jgetf_motionEventListOfList(MouseBaseMotionGestureEventListener__uget_globals(this)), jgetf_inUseMotionEventListIndex(MouseBaseMotionGestureEventListener__uget_globals(this))), l_motionGestureEvent);
                    if jexc != 0 { break; }
                    break;
                }
                if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                    l_e: i64 = jexc;
                    jexc = 0;
                    l_logUtil: i64 = LogUtil__s_getInstance_0();
                    if jexc != 0 { return 0; }
                    l_commonStrings: i64 = CommonStrings__s_getInstance_0();
                    if jexc != 0 { return 0; }
                    jm_put_4(l_logUtil, jgetf_EXCEPTION(l_commonStrings), this, jgetf_PROCESS(l_commonStrings), l_e);
                    if jexc != 0 { return 0; }
                }
                if jexc != 0 { return 0; }
    return 0;
}
MouseBaseMotionGestureEventListener__m_onScrolledMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
                jm_add_1(jr_aget(jgetf_scrollingMotionEventListOfList(MouseBaseMotionGestureEventListener__uget_globals(this)), jgetf_inUseScrollingMotionEventListIndex(MouseBaseMotionGestureEventListener__uget_globals(this))), l_motionGestureEvent);
                if jexc != 0 { return 0; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1 extends GDNode
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1 jouter touchMotionGestureFactory gdUtil gameGlobals
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                { return 1; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2 extends GDNode
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2 jouter gdUtil gameGlobals
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                { return jm_processMotion_2(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
                { return jm_processReleased_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uget_gameGlobals(this)))); }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.input.GameInputProcessorUtil
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEvent
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEventListener
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layout.BaseGDNodeStats
// jimport org.allbinary.game.layout.GDInitialVariables
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.displayable.MyCanvas
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// jimport org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.util.event.AllBinaryEventObject
// jimport org.allbinary.thread.NullRunnable
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.game.layout.GDUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder nullUtil arrayUtil pointFactory basicColorUtil smallBasicColorCacheFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory objectStrings gdNodeStatsFactory gdUtil gameGlobals gdExtensionGDNodes globals gdGlobalsObjectsFactory gdObjectsFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__sinit = 1;
    SpecialAnimation__clinit();
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_objectStrings(this, GDObjectStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdGlobalsObjectsFactory(this, GDGlobalsGDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uset_gdObjectsFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createSpecialAnimationImageResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this))), jr_str("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createSpecialAnimationTouchImageResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this))), jr_str("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources")), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createSpecialAnimationGDResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createGlobalSpecialAnimationImageResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this))), jr_str("GDGlobalSpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_createGlobalsSpecialAnimationGDResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GDGlobalsGDResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__initFields(this);
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = 1;
        l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jm_toString_0(jm_appendfloat_1(jm_append_1(jm_append_1(StringMaker__new_0(), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this))), jr_str(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ")), l_scale)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        // local class MouseBaseMotionGestureEventListener
        jsetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this), MouseBaseMotionGestureEventListener__new_0());
        if jexc != 0 { return 0; }
        jsetf_lastPointGDNode(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__new_2(this, (-21310)));
        if jexc != 0 { return 0; }
        jsetf_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__new_2(this, (-22392)));
        if jexc != 0 { return 0; }
        l_externalEventNodes: i64 = 0;
        l_externalLayoutNodes: i64 = 0;
        l_externalActionNodes: i64 = 0;
        l_externalConditionNodes: i64 = 0;
        l_externalOtherEventNodes: i64 = 0;
        l_externalObjectEventNodes: i64 = 0;
        l_actionNodes: i64 = 0;
        l_conditionNodes: i64 = 0;
        l_otherEventNodes: i64 = 0;
        l_objectEventNodes: i64 = 0;
        l_nodeArray: i64 = jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this));
        l_size: i64 = jr_alen(l_nodeArray);
        l_globalImageResources: i64 = jm_createGlobalSpecialAnimationImageResources_0(this);
        if jexc != 0 { return 0; }
        l_imageResources: i64 = jm_createSpecialAnimationImageResources_0(this);
        if jexc != 0 { return 0; }
        l_touchImageResources: i64 = jm_createSpecialAnimationTouchImageResources_0(this);
        if jexc != 0 { return 0; }
        l_globalResources: i64 = jm_createGlobalsSpecialAnimationGDResources_0(this);
        if jexc != 0 { return 0; }
        l_resources: i64 = jm_createSpecialAnimationGDResources_0(this);
        if jexc != 0 { return 0; }
        l_externalEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalLayoutNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalActionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalConditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalOtherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_externalObjectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_actionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_conditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_otherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_objectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes__s_getInstance_0();
        if jexc != 0 { return 0; }
        for {
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        jm_build_0(this);
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__m_build_0 :: proc(this: i64) -&gt; i64 {
        for {
            jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
            if jexc != 0 { break; }
            l_tempGameLayerUtil: i64 = TempGameLayerUtil__s_getInstance_0();
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_anyKeyProcessorArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)), 0) == 0)) {
                jr_aset(jgetf_anyKeyProcessorArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)), 0, GameInputProcessor__s_getInstance_0());
                if jexc != 0 { break; }
            }
            GameInputProcessorUtil__s_init_1(jgetf_inputProcessorArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)));
            if jexc != 0 { break; }
            GameInputProcessorUtil__s_init_1(jgetf_unmappedInputProcessorArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)));
            if jexc != 0 { break; }
            jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jr_str("DepartScene - completed newCanvas is now false"), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
            if jexc != 0 { break; }
            jsetf_newCanvas(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_gameGlobalsFactory(this), 0);
            jsetf_initialized(jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_globals(this)), 1);
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}

// jclass MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener
// jfield MouseBaseMotionGestureEventListener gameGlobalsFactory globals
// jouter MouseBaseMotionGestureEventListener GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
MouseBaseMotionGestureEventListener__sinit: i64 = 0;
MouseBaseMotionGestureEventListener__clinit :: proc() -&gt; i64 {
    if MouseBaseMotionGestureEventListener__sinit != 0 { return 0; }
    MouseBaseMotionGestureEventListener__sinit = 1;
    GDMotionGestureEventListener__clinit();
    return 0;
}
MouseBaseMotionGestureEventListener__initFields :: proc(this: i64) -&gt; i64 {
    MouseBaseMotionGestureEventListener__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    MouseBaseMotionGestureEventListener__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
MouseBaseMotionGestureEventListener__init_0 :: proc(this: i64) -&gt; i64 {
    GDMotionGestureEventListener__init_0(this);
    if jexc != 0 { return 0; }
    return MouseBaseMotionGestureEventListener__initFields(this);
}
MouseBaseMotionGestureEventListener__new_0 :: proc() -&gt; i64 {
    MouseBaseMotionGestureEventListener__clinit();
    this := jnew(jcid_MouseBaseMotionGestureEventListener, jsize_MouseBaseMotionGestureEventListener);
    MouseBaseMotionGestureEventListener__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
MouseBaseMotionGestureEventListener__m_onMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
                for {
                    if jt(jnot(MouseBaseMotionGestureEventListener__uget_initialized(this))) {
                        { return 0; }
                    }
                    jsetf_point(MouseBaseMotionGestureEventListener__uget_gameGlobalsFactory(this), jm_getCurrentPoint_0(l_motionGestureEvent));
                    if jexc != 0 { break; }
                    jm_add_1(jr_aget(jgetf_motionEventListOfList(MouseBaseMotionGestureEventListener__uget_globals(this)), jgetf_inUseMotionEventListIndex(MouseBaseMotionGestureEventListener__uget_globals(this))), l_motionGestureEvent);
                    if jexc != 0 { break; }
                    break;
                }
                if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                    l_e: i64 = jexc;
                    jexc = 0;
                    l_logUtil: i64 = LogUtil__s_getInstance_0();
                    if jexc != 0 { return 0; }
                    l_commonStrings: i64 = CommonStrings__s_getInstance_0();
                    if jexc != 0 { return 0; }
                    jm_put_4(l_logUtil, jgetf_EXCEPTION(l_commonStrings), this, jgetf_PROCESS(l_commonStrings), l_e);
                    if jexc != 0 { return 0; }
                }
                if jexc != 0 { return 0; }
    return 0;
}
MouseBaseMotionGestureEventListener__m_onScrolledMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
                jm_add_1(jr_aget(jgetf_scrollingMotionEventListOfList(MouseBaseMotionGestureEventListener__uget_globals(this)), jgetf_inUseScrollingMotionEventListIndex(MouseBaseMotionGestureEventListener__uget_globals(this))), l_motionGestureEvent);
                if jexc != 0 { return 0; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1 extends GDNode
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1 jouter touchMotionGestureFactory gdUtil gameGlobals
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_1__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                { return 1; }
    return 0;
}

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2 extends GDNode
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2 jouter gdUtil gameGlobals
// jouter GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2 GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__clinit :: proc() -&gt; i64 { return 0; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                { return jm_processMotion_2(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
                { return jm_processReleased_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_2__uget_gameGlobals(this)))); }
    return 0;
}

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
