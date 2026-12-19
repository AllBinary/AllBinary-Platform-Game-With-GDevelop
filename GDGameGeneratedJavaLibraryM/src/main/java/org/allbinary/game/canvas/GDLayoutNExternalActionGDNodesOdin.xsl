<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>// package org.allbinary.game.canvas.node.action
/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas.node.action
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.ABToGBUtil
// jimport org.allbinary.game.canvas.GD0LayoutUtil
// jimport org.allbinary.game.canvas.GD0GDObjectsFactory
// jimport org.allbinary.game.canvas.GD0SpecialAnimationGDResources
// jimport org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GD0SpecialAnimationImageResources
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.canvas.GDGameSoftwareInfo
// jimport org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
// jimport org.allbinary.game.canvas.GDGlobalsGDResources
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.game.layer.behavior.PathFindingBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.string.CommonPhoneStrings
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.game.layout.GDUtil

// jclass GD0ExternalAction0GDNodes extends Object
// jfield GD0ExternalAction0GDNodes stringUtil EMPTY_STRING nullUtil arrayUtil basicColorUtil smallBasicColorCacheFactory pointFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources abeClientInformation scale halfScale scaleTouchButtons
GD0ExternalAction0GDNodes__sinit: i64 = 0;
GD0ExternalAction0GDNodes__sv_instance: i64 = 0;
GD0ExternalAction0GDNodes__sget_instance :: proc() -&gt; i64 { GD0ExternalAction0GDNodes__clinit(); return GD0ExternalAction0GDNodes__sv_instance; }
GD0ExternalAction0GDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0ExternalAction0GDNodes__clinit(); GD0ExternalAction0GDNodes__sv_instance = v; return v; }
GD0ExternalAction0GDNodes__clinit :: proc() -&gt; i64 {
    if GD0ExternalAction0GDNodes__sinit != 0 { return 0; }
    GD0ExternalAction0GDNodes__sinit = 1;
    Object__clinit();
    GD0ExternalAction0GDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0ExternalAction0GDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0ExternalAction0GDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_EMPTY_STRING(this, jgetf_EMPTY_STRING(GD0ExternalAction0GDNodes__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_gdObjectsFactory(this, GD0GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_imageResources(this, GD0SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_resources(this, GD0SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_abeClientInformation(this, GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION());
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_scale(this, jgetf_scale(GD0LayoutUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_halfScale(this, jd2f(jd(jf((GD0ExternalAction0GDNodes__uget_scale(this))) / jf(jd(2.0)))));
    if jexc != 0 { return 0; }
    GD0ExternalAction0GDNodes__uset_scaleTouchButtons(this, jd(1.0));
    if jexc != 0 { return 0; }
    return 0;
}
GD0ExternalAction0GDNodes__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GD0ExternalAction0GDNodes__initFields(this);
}
GD0ExternalAction0GDNodes__new_0 :: proc() -&gt; i64 {
    GD0ExternalAction0GDNodes__clinit();
    this := jnew(jcid_GD0ExternalAction0GDNodes, jsize_GD0ExternalAction0GDNodes);
    GD0ExternalAction0GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0ExternalAction0GDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0ExternalAction0GDNodes__clinit();
        if jt(jb(GD0ExternalAction0GDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0ExternalAction0GDNodes__sset_instance(GD0ExternalAction0GDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0ExternalAction0GDNodes__sget_instance(); }
    return 0;
}

</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text>// package org.allbinary.game.canvas.node.action
/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas.node.action
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.ABToGBUtil
// jimport org.allbinary.game.canvas.GD0LayoutUtil
// jimport org.allbinary.game.canvas.GD0GDObjectsFactory
// jimport org.allbinary.game.canvas.GD0SpecialAnimationGDResources
// jimport org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GD0SpecialAnimationImageResources
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.canvas.GDGameSoftwareInfo
// jimport org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
// jimport org.allbinary.game.canvas.GDGlobalsGDResources
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.game.layer.behavior.PathFindingBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.string.CommonPhoneStrings
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.game.layout.GDUtil

// jclass GD0ExternalAction1GDNodes extends Object
// jfield GD0ExternalAction1GDNodes stringUtil EMPTY_STRING nullUtil arrayUtil basicColorUtil smallBasicColorCacheFactory pointFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources abeClientInformation scale halfScale scaleTouchButtons
GD0ExternalAction1GDNodes__sinit: i64 = 0;
GD0ExternalAction1GDNodes__sv_instance: i64 = 0;
GD0ExternalAction1GDNodes__sget_instance :: proc() -&gt; i64 { GD0ExternalAction1GDNodes__clinit(); return GD0ExternalAction1GDNodes__sv_instance; }
GD0ExternalAction1GDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0ExternalAction1GDNodes__clinit(); GD0ExternalAction1GDNodes__sv_instance = v; return v; }
GD0ExternalAction1GDNodes__clinit :: proc() -&gt; i64 {
    if GD0ExternalAction1GDNodes__sinit != 0 { return 0; }
    GD0ExternalAction1GDNodes__sinit = 1;
    Object__clinit();
    GD0ExternalAction1GDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0ExternalAction1GDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0ExternalAction1GDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_EMPTY_STRING(this, jgetf_EMPTY_STRING(GD0ExternalAction1GDNodes__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_gdObjectsFactory(this, GD0GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_imageResources(this, GD0SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_resources(this, GD0SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_abeClientInformation(this, GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION());
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_scale(this, jgetf_scale(GD0LayoutUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_halfScale(this, jd2f(jd(jf((GD0ExternalAction1GDNodes__uget_scale(this))) / jf(jd(2.0)))));
    if jexc != 0 { return 0; }
    GD0ExternalAction1GDNodes__uset_scaleTouchButtons(this, jd(1.0));
    if jexc != 0 { return 0; }
    return 0;
}
GD0ExternalAction1GDNodes__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GD0ExternalAction1GDNodes__initFields(this);
}
GD0ExternalAction1GDNodes__new_0 :: proc() -&gt; i64 {
    GD0ExternalAction1GDNodes__clinit();
    this := jnew(jcid_GD0ExternalAction1GDNodes, jsize_GD0ExternalAction1GDNodes);
    GD0ExternalAction1GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0ExternalAction1GDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0ExternalAction1GDNodes__clinit();
        if jt(jb(GD0ExternalAction1GDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0ExternalAction1GDNodes__sset_instance(GD0ExternalAction1GDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0ExternalAction1GDNodes__sget_instance(); }
    return 0;
}

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>// package org.allbinary.game.canvas.node.action
/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas.node.action
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.ABToGBUtil
// jimport org.allbinary.game.canvas.GD1LayoutUtil
// jimport org.allbinary.game.canvas.GD1GDObjectsFactory
// jimport org.allbinary.game.canvas.GD1SpecialAnimationGDResources
// jimport org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GD1SpecialAnimationImageResources
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.canvas.GDGameSoftwareInfo
// jimport org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
// jimport org.allbinary.game.canvas.GDGlobalsGDResources
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.game.layer.behavior.PathFindingBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.string.CommonPhoneStrings
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.game.layout.GDUtil

// jclass GD1ExternalAction0GDNodes extends Object
// jfield GD1ExternalAction0GDNodes stringUtil EMPTY_STRING nullUtil arrayUtil basicColorUtil smallBasicColorCacheFactory pointFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources abeClientInformation scale halfScale scaleTouchButtons
GD1ExternalAction0GDNodes__sinit: i64 = 0;
GD1ExternalAction0GDNodes__sv_instance: i64 = 0;
GD1ExternalAction0GDNodes__sget_instance :: proc() -&gt; i64 { GD1ExternalAction0GDNodes__clinit(); return GD1ExternalAction0GDNodes__sv_instance; }
GD1ExternalAction0GDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1ExternalAction0GDNodes__clinit(); GD1ExternalAction0GDNodes__sv_instance = v; return v; }
GD1ExternalAction0GDNodes__clinit :: proc() -&gt; i64 {
    if GD1ExternalAction0GDNodes__sinit != 0 { return 0; }
    GD1ExternalAction0GDNodes__sinit = 1;
    Object__clinit();
    GD1ExternalAction0GDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1ExternalAction0GDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1ExternalAction0GDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_EMPTY_STRING(this, jgetf_EMPTY_STRING(GD1ExternalAction0GDNodes__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_gdObjectsFactory(this, GD1GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_imageResources(this, GD1SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_resources(this, GD1SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_abeClientInformation(this, GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION());
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_scale(this, jgetf_scale(GD1LayoutUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_halfScale(this, jd2f(jd(jf((GD1ExternalAction0GDNodes__uget_scale(this))) / jf(jd(2.0)))));
    if jexc != 0 { return 0; }
    GD1ExternalAction0GDNodes__uset_scaleTouchButtons(this, jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0)));
    if jexc != 0 { return 0; }
    return 0;
}
GD1ExternalAction0GDNodes__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GD1ExternalAction0GDNodes__initFields(this);
}
GD1ExternalAction0GDNodes__new_0 :: proc() -&gt; i64 {
    GD1ExternalAction0GDNodes__clinit();
    this := jnew(jcid_GD1ExternalAction0GDNodes, jsize_GD1ExternalAction0GDNodes);
    GD1ExternalAction0GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD1ExternalAction0GDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1ExternalAction0GDNodes__clinit();
        if jt(jb(GD1ExternalAction0GDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1ExternalAction0GDNodes__sset_instance(GD1ExternalAction0GDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1ExternalAction0GDNodes__sget_instance(); }
    return 0;
}

</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text>// package org.allbinary.game.canvas.node.action
/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas.node.action
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.ABToGBUtil
// jimport org.allbinary.game.canvas.GD1LayoutUtil
// jimport org.allbinary.game.canvas.GD1GDObjectsFactory
// jimport org.allbinary.game.canvas.GD1SpecialAnimationGDResources
// jimport org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GD1SpecialAnimationImageResources
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.canvas.GDGameSoftwareInfo
// jimport org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
// jimport org.allbinary.game.canvas.GDGlobalsGDResources
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.game.layer.behavior.PathFindingBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.string.CommonPhoneStrings
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.game.layout.GDUtil

// jclass GD1ExternalAction1GDNodes extends Object
// jfield GD1ExternalAction1GDNodes stringUtil EMPTY_STRING nullUtil arrayUtil basicColorUtil smallBasicColorCacheFactory pointFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources abeClientInformation scale halfScale scaleTouchButtons
GD1ExternalAction1GDNodes__sinit: i64 = 0;
GD1ExternalAction1GDNodes__sv_instance: i64 = 0;
GD1ExternalAction1GDNodes__sget_instance :: proc() -&gt; i64 { GD1ExternalAction1GDNodes__clinit(); return GD1ExternalAction1GDNodes__sv_instance; }
GD1ExternalAction1GDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1ExternalAction1GDNodes__clinit(); GD1ExternalAction1GDNodes__sv_instance = v; return v; }
GD1ExternalAction1GDNodes__clinit :: proc() -&gt; i64 {
    if GD1ExternalAction1GDNodes__sinit != 0 { return 0; }
    GD1ExternalAction1GDNodes__sinit = 1;
    Object__clinit();
    GD1ExternalAction1GDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1ExternalAction1GDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1ExternalAction1GDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_EMPTY_STRING(this, jgetf_EMPTY_STRING(GD1ExternalAction1GDNodes__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_gdObjectsFactory(this, GD1GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_imageResources(this, GD1SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_resources(this, GD1SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_abeClientInformation(this, GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION());
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_scale(this, jgetf_scale(GD1LayoutUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_halfScale(this, jd2f(jd(jf((GD1ExternalAction1GDNodes__uget_scale(this))) / jf(jd(2.0)))));
    if jexc != 0 { return 0; }
    GD1ExternalAction1GDNodes__uset_scaleTouchButtons(this, jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0)));
    if jexc != 0 { return 0; }
    return 0;
}
GD1ExternalAction1GDNodes__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GD1ExternalAction1GDNodes__initFields(this);
}
GD1ExternalAction1GDNodes__new_0 :: proc() -&gt; i64 {
    GD1ExternalAction1GDNodes__clinit();
    this := jnew(jcid_GD1ExternalAction1GDNodes, jsize_GD1ExternalAction1GDNodes);
    GD1ExternalAction1GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD1ExternalAction1GDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1ExternalAction1GDNodes__clinit();
        if jt(jb(GD1ExternalAction1GDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1ExternalAction1GDNodes__sset_instance(GD1ExternalAction1GDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1ExternalAction1GDNodes__sget_instance(); }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
