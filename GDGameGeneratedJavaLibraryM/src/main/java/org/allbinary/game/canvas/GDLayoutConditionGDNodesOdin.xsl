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
<xsl:variable name="id0" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($conditions[8]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($conditions[9]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($conditions[11]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($conditions[12]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($conditions[14]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($conditions[15]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($conditions[50]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.input.GDRGameInputProcessor
// jimport org.allbinary.game.score.HighScore
// jimport org.allbinary.game.score.HighScores
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDCustomGameLayer
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDNodes
// jimport org.allbinary.game.layout.GDNodeUtil
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.BaseGDNodeStats
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.screen.DisplayPointScalar
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.layer.AllBinaryLayerManager
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.input.motion.button.TouchScreenFactory
// jimport org.allbinary.math.LayerDistanceUtil
// jimport org.allbinary.math.RectangleCollisionUtil
// jimport org.allbinary.thread.NullRunnable
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.physics.velocity.VelocityProperties
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.logic.system.os.GenericOperatingSystem
// jimport org.allbinary.logic.system.os.OperatingSystemFactory
// jimport org.allbinary.thread.ABRunnable
// jimport org.allbinary.game.layout.GDUtil

// jclass GD0SpecialAnimationConditionGDNodes extends SpecialAnimation
// jfield GD0SpecialAnimationConditionGDNodes nullUtil arrayUtil stringUtil EMPTY_STRING touchScreenFactory touchMotionGestureFactory rectangleCollisionUtil smallIntegerSingletonFactory groupLayerManagerListener gameGlobalsFactory gdNodes objectStrings gdNodeStatsFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
GD0SpecialAnimationConditionGDNodes__sinit: i64 = 0;
GD0SpecialAnimationConditionGDNodes__sv_instance: i64 = 0;
GD0SpecialAnimationConditionGDNodes__sget_instance :: proc() -&gt; i64 { GD0SpecialAnimationConditionGDNodes__clinit(); return GD0SpecialAnimationConditionGDNodes__sv_instance; }
GD0SpecialAnimationConditionGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0SpecialAnimationConditionGDNodes__clinit(); GD0SpecialAnimationConditionGDNodes__sv_instance = v; return v; }
GD0SpecialAnimationConditionGDNodes__clinit :: proc() -&gt; i64 {
    if GD0SpecialAnimationConditionGDNodes__sinit != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD0SpecialAnimationConditionGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0SpecialAnimationConditionGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_EMPTY_STRING(this, jgetf_EMPTY_STRING(GD0SpecialAnimationConditionGDNodes__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_touchScreenFactory(this, TouchScreenFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_groupLayerManagerListener(this, GroupLayerManagerListener__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gdNodes(this, jm_getOrCreateInstance_1(GDNodeUtil__s_getInstance_0(), 0));
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_objectStrings(this, GDObjectStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_gdObjectsFactory(this, GD0GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_imageResources(this, GD0SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes__uset_resources(this, GD0SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes__clinit();
        if jt(jb(GD0SpecialAnimationConditionGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0SpecialAnimationConditionGDNodes__sset_instance(GD0SpecialAnimationConditionGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0SpecialAnimationConditionGDNodes__sget_instance(); }
    return 0;
}
GD0SpecialAnimationConditionGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD0SpecialAnimationConditionGDNodes__initFields(this);
        for {
            jm_putF_3(GD0SpecialAnimationConditionGDNodes__uget_logUtil(this), jgetf_START(GD0SpecialAnimationConditionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationConditionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD0LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jd(1.0);
            l_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_1__new_2(this, </xsl:text><xsl:value-of select="$id0"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_2__new_2(this, </xsl:text><xsl:value-of select="$id1"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_3__new_2(this, </xsl:text><xsl:value-of select="$id2"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_4__new_2(this, </xsl:text><xsl:value-of select="$id3"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id3"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_5__new_2(this, </xsl:text><xsl:value-of select="$id4"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id4"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_6__new_2(this, </xsl:text><xsl:value-of select="$id5"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id5"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_7__new_2(this, </xsl:text><xsl:value-of select="$id6"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id6"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_8__new_2(this, </xsl:text><xsl:value-of select="$id7"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id7"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_9__new_2(this, </xsl:text><xsl:value-of select="$id8"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id8"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_10__new_2(this, </xsl:text><xsl:value-of select="$id9"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id9"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_11__new_2(this, </xsl:text><xsl:value-of select="$id10"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id10"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_12__new_2(this, </xsl:text><xsl:value-of select="$id11"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id11"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_13__new_2(this, </xsl:text><xsl:value-of select="$id12"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id12"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_14__new_2(this, </xsl:text><xsl:value-of select="$id13"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id13"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_15__new_2(this, </xsl:text><xsl:value-of select="$id14"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id14"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_16__new_2(this, </xsl:text><xsl:value-of select="$id15"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id15"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_17__new_2(this, </xsl:text><xsl:value-of select="$id16"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id16"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_18__new_2(this, </xsl:text><xsl:value-of select="$id17"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id17"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_19__new_2(this, </xsl:text><xsl:value-of select="$id18"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id18"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_20__new_2(this, </xsl:text><xsl:value-of select="$id19"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id19"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_21__new_2(this, </xsl:text><xsl:value-of select="$id20"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id20"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_22__new_2(this, </xsl:text><xsl:value-of select="$id21"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id21"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_23__new_2(this, </xsl:text><xsl:value-of select="$id22"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id22"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_24__new_2(this, </xsl:text><xsl:value-of select="$id23"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id23"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_25__new_2(this, </xsl:text><xsl:value-of select="$id24"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id24"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_26__new_2(this, </xsl:text><xsl:value-of select="$id25"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id25"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>);
            if jexc != 0 { break; }
            jm_add_1(jgetf_runnableList(GD0SpecialAnimationConditionGDNodes__uget_gdNodes(this)), jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_28__new_2(this, </xsl:text><xsl:value-of select="$id26"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id26"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_29__new_2(this, </xsl:text><xsl:value-of select="$id27"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id27"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>);
            if jexc != 0 { break; }
            jm_add_1(jgetf_runnableList(GD0SpecialAnimationConditionGDNodes__uget_gdNodes(this)), jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_31__new_2(this, </xsl:text><xsl:value-of select="$id28"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id28"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_32__new_2(this, </xsl:text><xsl:value-of select="$id29"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id29"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>);
            if jexc != 0 { break; }
            jm_add_1(jgetf_runnableList(GD0SpecialAnimationConditionGDNodes__uget_gdNodes(this)), jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_34__new_2(this, </xsl:text><xsl:value-of select="$id30"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id30"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_35__new_2(this, </xsl:text><xsl:value-of select="$id31"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id31"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_38__new_2(this, </xsl:text><xsl:value-of select="$id32"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id32"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_39__new_2(this, </xsl:text><xsl:value-of select="$id33"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id33"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_42__new_2(this, </xsl:text><xsl:value-of select="$id34"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id34"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_43__new_2(this, </xsl:text><xsl:value-of select="$id35"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id35"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_46__new_2(this, </xsl:text><xsl:value-of select="$id36"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id36"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_47__new_2(this, </xsl:text><xsl:value-of select="$id37"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id37"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_48__new_2(this, </xsl:text><xsl:value-of select="$id38"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id38"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_49__new_2(this, </xsl:text><xsl:value-of select="$id39"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id39"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_50__new_2(this, </xsl:text><xsl:value-of select="$id40"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id40"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_51__new_2(this, </xsl:text><xsl:value-of select="$id41"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id41"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_52__new_2(this, </xsl:text><xsl:value-of select="$id42"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id42"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_53__new_2(this, </xsl:text><xsl:value-of select="$id43"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id43"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_54__new_2(this, </xsl:text><xsl:value-of select="$id44"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id44"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_55__new_2(this, </xsl:text><xsl:value-of select="$id45"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id45"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_56__new_2(this, </xsl:text><xsl:value-of select="$id46"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id46"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_57__new_2(this, </xsl:text><xsl:value-of select="$id47"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id47"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_58__new_2(this, </xsl:text><xsl:value-of select="$id48"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id48"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_59__new_2(this, </xsl:text><xsl:value-of select="$id49"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id49"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>: i64 = GD0SpecialAnimationConditionGDNodes_60__new_2(this, </xsl:text><xsl:value-of select="$id50"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id50"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>);
            if jexc != 0 { break; }
            jm_putF_3(GD0SpecialAnimationConditionGDNodes__uget_logUtil(this), jgetf_END(GD0SpecialAnimationConditionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationConditionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD0SpecialAnimationConditionGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD0SpecialAnimationConditionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationConditionGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes__new_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes__clinit();
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes, jsize_GD0SpecialAnimationConditionGDNodes);
    GD0SpecialAnimationConditionGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

// jclass GD0SpecialAnimationConditionGDNodes_1 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_1 jouter gameGlobalsFactory CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_1 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_1__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_1__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_1__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_1__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_1__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_1, jsize_GD0SpecialAnimationConditionGDNodes_1);
    GD0SpecialAnimationConditionGDNodes_1__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_1__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jgetf_newCanvas(GD0SpecialAnimationConditionGDNodes_1__uget_gameGlobalsFactory(this))) {
                        jm_putF_3(GD0SpecialAnimationConditionGDNodes_1__uget_logUtil(this), GD0SpecialAnimationConditionGDNodes_1__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(this), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_1__uget_commonStrings(this)));
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_1__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_1__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_1__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_1__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_1__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_1__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_1__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_1__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_2 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_2 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_2 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_2__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_2__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_2__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_2__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_2__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_2__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_2__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_2, jsize_GD0SpecialAnimationConditionGDNodes_2);
    GD0SpecialAnimationConditionGDNodes_2__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_2__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_invader1Count(GD0SpecialAnimationConditionGDNodes_2__uget_globals(this)) &lt; 9)) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_2__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_2__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(jb(jgetf_invader1Count(GD0SpecialAnimationConditionGDNodes_2__uget_globals(this)) &lt; 9)) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_2__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_2__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_2__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_2__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_2__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_2__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_3 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_3 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_3 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_3__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_3__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_3__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_3__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_3__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_3__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_3__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_3, jsize_GD0SpecialAnimationConditionGDNodes_3);
    GD0SpecialAnimationConditionGDNodes_3__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_3__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_3__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_invader1Count(GD0SpecialAnimationConditionGDNodes_3__uget_globals(this)) &lt; 9)) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_3__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_3__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(jb(jgetf_invader1Count(GD0SpecialAnimationConditionGDNodes_3__uget_globals(this)) &lt; 9)) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_3__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_3__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_3__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_3__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_3__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_3__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_4 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_4 jouter gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_4 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_4__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_4__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_4__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_4__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_4__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_4__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_4__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_4__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_4__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_4, jsize_GD0SpecialAnimationConditionGDNodes_4);
    GD0SpecialAnimationConditionGDNodes_4__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_4__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_4__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    if jt(jb(jgetf_controlsTimeoutTime(GD0SpecialAnimationConditionGDNodes_4__uget_gameGlobals(this)) == (-1))) {
                        l_result = 1;
                    } else {
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_4__m_processIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
                    GDNode__m_processIndexStats_1(this, l_index);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_4__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_4__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_4__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_4__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_4__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_4__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_4__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_4__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_5 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_5 jouter gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_5 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_5__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_5__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_5__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_5__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_5__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_5__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_5__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_5__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_5__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_5, jsize_GD0SpecialAnimationConditionGDNodes_5);
    GD0SpecialAnimationConditionGDNodes_5__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_5__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_5__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    if jt(jb(jgetf_controlsTimeoutTime(GD0SpecialAnimationConditionGDNodes_5__uget_gameGlobals(this)) &lt; (jgetf_startTime(GD0SpecialAnimationConditionGDNodes_5__uget_gameTickTimeDelayHelper(this)) - 3000))) {
                        l_result = 1;
                    } else {
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_5__m_processIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
                    GDNode__m_processIndexStats_1(this, l_index);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_5__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_5__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_5__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_5__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_5__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_5__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_5__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_5__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_6 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_6 jouter gameTickTimeDelayHelper gdUtil gameGlobals globals resources EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_6 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_6__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_6__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_6__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_6__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_6__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_6__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_6__uset_resources(this, GD0SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_6__uset_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id51"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_6__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_6__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_6, jsize_GD0SpecialAnimationConditionGDNodes_6);
    GD0SpecialAnimationConditionGDNodes_6__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_6__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_6__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    jsetf_delay(jgetf_InvaderTimerTimeDelayHelper(GD0SpecialAnimationConditionGDNodes_6__uget_globals(this)), ji((jldiv(ji(1000 * jm_Variable_1(GD0SpecialAnimationConditionGDNodes_6__uget_gdUtil(this), jgetf_delayNominator(GD0SpecialAnimationConditionGDNodes_6__uget_globals(this)))), jm_GlobalVariable_1(GD0SpecialAnimationConditionGDNodes_6__uget_gdUtil(this), jgetf_defaultDenominator(GD0SpecialAnimationConditionGDNodes_6__uget_gameGlobals(this)))))));
                    if jexc != 0 { return 0; }
                    if jt(jm_isTime_1(jgetf_InvaderTimerTimeDelayHelper(GD0SpecialAnimationConditionGDNodes_6__uget_globals(this)), jgetf_startTime(GD0SpecialAnimationConditionGDNodes_6__uget_gameTickTimeDelayHelper(this)))) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_6__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_6__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_6__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_6__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_6__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_6__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_6__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_6__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_7 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_7 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_7 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_7__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_7__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_7__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_7__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_7__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_7__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> type=BuiltinCommonInstructions::And parameters="));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_7__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_7, jsize_GD0SpecialAnimationConditionGDNodes_7);
    GD0SpecialAnimationConditionGDNodes_7__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_7__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_7__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)))))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)))))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processSub_0(this);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_7__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processMotionSub_2(this, l_motionGestureEvent, l_lastMotionGestureInput);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_7__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))), l_gameLayerArray))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))), l_gameLayerArray))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processArraySub_1(this, l_gameLayerArray);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_7__m_processSub_0 :: proc(this: i64) -&gt; i64 {
                    jm_processCreate_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_7__m_processMotionSub_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    jm_processCreate_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_7__m_processArraySub_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)));
                    if jexc != 0 { return 0; }
                    jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))), l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_7__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_7__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_7__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_8 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_8 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_8 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_8__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_8__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_8__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_8__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_8__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_8__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_8__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_8, jsize_GD0SpecialAnimationConditionGDNodes_8);
    GD0SpecialAnimationConditionGDNodes_8__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_8__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_8__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_bombCount(GD0SpecialAnimationConditionGDNodes_8__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_8__uget_gdUtil(this), jgetf_BOMB_MAX(GD0SpecialAnimationConditionGDNodes_8__uget_globals(this))))) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_8__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_8__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_Invader1GDGameLayer: i64 = jr_aget(l_gameLayerArray, 4);
                        if jexc != 0 { break; }
                        l_Invader1: i64 = jgetf_gdObject(l_Invader1GDGameLayer);
                        if jt(jb(jgetf_bombCount(GD0SpecialAnimationConditionGDNodes_8__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_8__uget_gdUtil(this), jgetf_BOMB_MAX(GD0SpecialAnimationConditionGDNodes_8__uget_globals(this))))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_8__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_8__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_8__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_8__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_8__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_8__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_9 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_9 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_9 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_9__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_9__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_9__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_9__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_9__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_9__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_9__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_9, jsize_GD0SpecialAnimationConditionGDNodes_9);
    GD0SpecialAnimationConditionGDNodes_9__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_9__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_9__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_randomValue(GD0SpecialAnimationConditionGDNodes_9__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_9__uget_gdUtil(this), jgetf_bombFrequency(GD0SpecialAnimationConditionGDNodes_9__uget_globals(this))))) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_9__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_9__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_Invader1GDGameLayer: i64 = jr_aget(l_gameLayerArray, 4);
                        if jexc != 0 { break; }
                        l_Invader1: i64 = jgetf_gdObject(l_Invader1GDGameLayer);
                        if jt(jb(jgetf_randomValue(GD0SpecialAnimationConditionGDNodes_9__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_9__uget_gdUtil(this), jgetf_bombFrequency(GD0SpecialAnimationConditionGDNodes_9__uget_globals(this))))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_9__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_9__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_9__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_9__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_9__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_9__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_10 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_10 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_10 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_10__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_10__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_10__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_10__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_10__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_10__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=BuiltinCommonInstructions::And parameters="));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_10__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_10, jsize_GD0SpecialAnimationConditionGDNodes_10);
    GD0SpecialAnimationConditionGDNodes_10__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_10__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_10__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)))))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)))))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processSub_0(this);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_10__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processMotionSub_2(this, l_motionGestureEvent, l_lastMotionGestureInput);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_10__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))), l_gameLayerArray))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))), l_gameLayerArray))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processArraySub_1(this, l_gameLayerArray);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_10__m_processSub_0 :: proc(this: i64) -&gt; i64 {
                    jm_processCreate_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_10__m_processMotionSub_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    jm_processCreate_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_10__m_processArraySub_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)));
                    if jexc != 0 { return 0; }
                    jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))), l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_10__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_10__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_10__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_11 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_11 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_11 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_11__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_11__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_11__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_11__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_11__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_11__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id10"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_11__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_11, jsize_GD0SpecialAnimationConditionGDNodes_11);
    GD0SpecialAnimationConditionGDNodes_11__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_11__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_11__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_bombCount(GD0SpecialAnimationConditionGDNodes_11__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_11__uget_gdUtil(this), jgetf_BOMB_MAX(GD0SpecialAnimationConditionGDNodes_11__uget_globals(this))))) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_11__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_11__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_Invader2GDGameLayer: i64 = jr_aget(l_gameLayerArray, 5);
                        if jexc != 0 { break; }
                        l_Invader2: i64 = jgetf_gdObject(l_Invader2GDGameLayer);
                        if jt(jb(jgetf_bombCount(GD0SpecialAnimationConditionGDNodes_11__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_11__uget_gdUtil(this), jgetf_BOMB_MAX(GD0SpecialAnimationConditionGDNodes_11__uget_globals(this))))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_11__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_11__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_11__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_11__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_11__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_11__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_12 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_12 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_12 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_12__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_12__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_12__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_12__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_12__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_12__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id11"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_12__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_12, jsize_GD0SpecialAnimationConditionGDNodes_12);
    GD0SpecialAnimationConditionGDNodes_12__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_12__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_12__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_randomValue(GD0SpecialAnimationConditionGDNodes_12__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_12__uget_gdUtil(this), jgetf_bombFrequency(GD0SpecialAnimationConditionGDNodes_12__uget_globals(this))))) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_12__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_12__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_Invader2GDGameLayer: i64 = jr_aget(l_gameLayerArray, 5);
                        if jexc != 0 { break; }
                        l_Invader2: i64 = jgetf_gdObject(l_Invader2GDGameLayer);
                        if jt(jb(jgetf_randomValue(GD0SpecialAnimationConditionGDNodes_12__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_12__uget_gdUtil(this), jgetf_bombFrequency(GD0SpecialAnimationConditionGDNodes_12__uget_globals(this))))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_12__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_12__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_12__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_12__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_12__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_12__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_13 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_13 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_13 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_13__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_13__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_13__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_13__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_13__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_13__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters="));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_13__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_13, jsize_GD0SpecialAnimationConditionGDNodes_13);
    GD0SpecialAnimationConditionGDNodes_13__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_13__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_13__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)))))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)))))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processSub_0(this);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_13__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processMotionSub_2(this, l_motionGestureEvent, l_lastMotionGestureInput);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_13__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 1;
                    if jt(jnot(jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), l_gameLayerArray))) {
                        l_result = 0;
                    }
                    if jt(jnot(jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), l_gameLayerArray))) {
                        l_result = 0;
                    }
                    if jt(l_result) {
                        jm_processArraySub_1(this, l_gameLayerArray);
                        if jexc != 0 { return 0; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_13__m_processSub_0 :: proc(this: i64) -&gt; i64 {
                    jm_processCreate_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_13__m_processMotionSub_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    jm_processCreate_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_13__m_processArraySub_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)));
                    if jexc != 0 { return 0; }
                    jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))), l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    jm_processEnd_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_13__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_13__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_13__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_14 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_14 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_14 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_14__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_14__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_14__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_14__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_14__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_14__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_14__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_14, jsize_GD0SpecialAnimationConditionGDNodes_14);
    GD0SpecialAnimationConditionGDNodes_14__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_14__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_14__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_bombCount(GD0SpecialAnimationConditionGDNodes_14__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_14__uget_gdUtil(this), jgetf_BOMB_MAX(GD0SpecialAnimationConditionGDNodes_14__uget_globals(this))))) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_14__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_14__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_Invader3GDGameLayer: i64 = jr_aget(l_gameLayerArray, 6);
                        if jexc != 0 { break; }
                        l_Invader3: i64 = jgetf_gdObject(l_Invader3GDGameLayer);
                        if jt(jb(jgetf_bombCount(GD0SpecialAnimationConditionGDNodes_14__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_14__uget_gdUtil(this), jgetf_BOMB_MAX(GD0SpecialAnimationConditionGDNodes_14__uget_globals(this))))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_14__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_14__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_14__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_14__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_14__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_14__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_15 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_15 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_15 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_15__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_15__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_15__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_15__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_15__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_15__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_15__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_15, jsize_GD0SpecialAnimationConditionGDNodes_15);
    GD0SpecialAnimationConditionGDNodes_15__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_15__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_15__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_randomValue(GD0SpecialAnimationConditionGDNodes_15__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_15__uget_gdUtil(this), jgetf_bombFrequency(GD0SpecialAnimationConditionGDNodes_15__uget_globals(this))))) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_15__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_15__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_Invader3GDGameLayer: i64 = jr_aget(l_gameLayerArray, 6);
                        if jexc != 0 { break; }
                        l_Invader3: i64 = jgetf_gdObject(l_Invader3GDGameLayer);
                        if jt(jb(jgetf_randomValue(GD0SpecialAnimationConditionGDNodes_15__uget_globals(this)) &lt; jm_Variable_1(GD0SpecialAnimationConditionGDNodes_15__uget_gdUtil(this), jgetf_bombFrequency(GD0SpecialAnimationConditionGDNodes_15__uget_globals(this))))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_15__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_15__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_15__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_15__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_15__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_15__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_16 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_16 jouter gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_16 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_16__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_16__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_16__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_16__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_16__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_16__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_16__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id15"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_16__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_16, jsize_GD0SpecialAnimationConditionGDNodes_16);
    GD0SpecialAnimationConditionGDNodes_16__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_16__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_16__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_16__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_16__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_EnemyGDGameLayer: i64 = jr_aget(l_gameLayerArray, 0);
                        if jexc != 0 { break; }
                        l_Enemy: i64 = jgetf_gdObject(l_EnemyGDGameLayer);
                        if jt(jb(jm_getXP_0(l_EnemyGDGameLayer) &lt; 60)) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_16__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_16__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_16__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_16__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_16__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_16__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_17 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_17 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_17 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_17__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_17__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_17__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_17__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_17__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_17__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id16"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_17__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_17, jsize_GD0SpecialAnimationConditionGDNodes_17);
    GD0SpecialAnimationConditionGDNodes_17__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_17__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_17__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jf(jgetf_delayNominator(GD0SpecialAnimationConditionGDNodes_17__uget_globals(this))) &gt; jf(jd(0.1)))) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_17__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_17__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_EnemyGDGameLayer: i64 = jr_aget(l_gameLayerArray, 0);
                        if jexc != 0 { break; }
                        l_Enemy: i64 = jgetf_gdObject(l_EnemyGDGameLayer);
                        if jt(jb(jf(jgetf_delayNominator(GD0SpecialAnimationConditionGDNodes_17__uget_globals(this))) &gt; jf(jd(0.1)))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_17__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_17__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_17__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_17__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_17__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_17__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_18 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_18 jouter gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_18 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_18__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_18__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_18__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_18__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_18__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_18__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_18__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_18__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_18, jsize_GD0SpecialAnimationConditionGDNodes_18);
    GD0SpecialAnimationConditionGDNodes_18__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_18__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_18__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_18__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_18__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_EnemyGDGameLayer: i64 = jr_aget(l_gameLayerArray, 0);
                        if jexc != 0 { break; }
                        l_Enemy: i64 = jgetf_gdObject(l_EnemyGDGameLayer);
                        if jt(jb(jm_getXP_0(l_EnemyGDGameLayer) &gt; jm_SceneWindowWidth_0(GD0SpecialAnimationConditionGDNodes_18__uget_gdUtil(this)))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_18__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_18__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_18__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_18__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_18__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_18__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_19 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_19 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_19 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_19__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_19__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_19__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_19__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_19__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_19__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_19__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_19, jsize_GD0SpecialAnimationConditionGDNodes_19);
    GD0SpecialAnimationConditionGDNodes_19__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_19__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_19__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_EnemySize2: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if true {
                        l_EnemyIndex2: i64 = 0;
                        jfirst_N99529 := true;
                        for {
                            if !jfirst_N99529 {
                                l_EnemyIndex2 = ji(l_EnemyIndex2 + 1);
                            }
                            jfirst_N99529 = false;
                            if !jt(jb(l_EnemyIndex2 &lt; l_EnemySize2)) { break; }
                        l_gdGameLayerList2: i64 = (jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this)), l_EnemyIndex2));
                        if jexc != 0 { break; }
                        l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this));
                        l_index2: i64 = 0;
                        for jt(jb(l_index2 &lt; jm_size_0(l_gdGameLayerList2))) {
                            l_initialSize2: i64 = jm_size_0(l_gdGameLayerList2);
                            if jexc != 0 { break; }
                            l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index2);
                            if jexc != 0 { break; }
                            l_index: i64 = 0;
                            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                                if jexc != 0 { break; }
                                l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                                if jexc != 0 { break; }
                                if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                    if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                        jm_putF_3(GD0SpecialAnimationConditionGDNodes_19__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_19__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_19__uget_commonStrings(this)));
                                        if jexc != 0 { break; }
                                        { return l_result; }
                                    }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_19__uget_gameGlobals(this)), 0, l_gameLayer2);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_19__uget_gameGlobals(this)), 1, l_gameLayer);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_19__uget_gameGlobals(this)), 0, l_gameLayer2);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_19__uget_gameGlobals(this)), 44, l_gameLayer);
                                    if jexc != 0 { break; }
                                    l_result = 1;
                                }
                                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                    l_index = ji(l_index - 1);
                                }
                                l_index = ji(l_index + 1);
                            }
                            if jexc != 0 { break; }
                            if jt(jb(l_initialSize2 &gt; jm_size_0(l_gdGameLayerList2))) {
                                l_index2 = ji(l_index2 - 1);
                            }
                            l_index2 = ji(l_index2 + 1);
                        }
                        if jexc != 0 { break; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_19__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_EnemySize2: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if true {
                        l_EnemyIndex2: i64 = 0;
                        jfirst_N100836 := true;
                        for {
                            if !jfirst_N100836 {
                                l_EnemyIndex2 = ji(l_EnemyIndex2 + 1);
                            }
                            jfirst_N100836 = false;
                            if !jt(jb(l_EnemyIndex2 &lt; l_EnemySize2)) { break; }
                        l_gdGameLayerList2: i64 = (jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this)), l_EnemyIndex2));
                        if jexc != 0 { break; }
                        l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this));
                        l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index3);
                        if jexc != 0 { break; }
                        l_index: i64 = 0;
                        for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                            l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                            if jexc != 0 { break; }
                            l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                            if jexc != 0 { break; }
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_19__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_19__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_19__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_19__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_19__uget_gameGlobals(this)), 1, l_gameLayer);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_19__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_19__uget_gameGlobals(this)), 44, l_gameLayer);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                l_index = ji(l_index - 1);
                            }
                            l_index = ji(l_index + 1);
                        }
                        if jexc != 0 { break; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_19__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_19__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    l_result: i64 = 0;
                    for {
                        l_BaseGDGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this));
                        if jt(jb(jm_size_0(l_BaseGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BaseGDGameLayer25: i64 = jm_get_1(l_BaseGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Base25: i64 = jgetf_gdObject(l_BaseGDGameLayer25);
                        l_sizeG: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this)));
                        if jexc != 0 { break; }
                        if true {
                            l_indexG: i64 = 0;
                            jfirst_N102364 := true;
                            for {
                                if !jfirst_N102364 {
                                    l_indexG = ji(l_indexG + 1);
                                }
                                jfirst_N102364 = false;
                                if !jt(jb(l_indexG &lt; l_sizeG)) { break; }
                            l_EnemyGDGameLayerList: i64 = jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_19__uget_globals(this)), l_indexG);
                            if jexc != 0 { break; }
                            if jt(jb(jm_size_0(l_EnemyGDGameLayerList) == 0)) {
                                { return 0; }
                            }
                            l_EnemyGDGameLayer: i64 = jm_get_1(l_EnemyGDGameLayerList, 0);
                            if jexc != 0 { break; }
                            l_Enemy: i64 = jgetf_gdObject(l_EnemyGDGameLayer);
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_BaseGDGameLayer25), l_BaseGDGameLayer25, l_EnemyGDGameLayer)) {
                                if jt(jm_isDestroyed_0(l_BaseGDGameLayer25)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_19__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_19__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(this), jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_19__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(l_gameLayerArray, 0, l_EnemyGDGameLayer);
                                if jexc != 0 { break; }
                                jr_aset(l_gameLayerArray, 44, l_BaseGDGameLayer25);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            }
                        }
                        if jexc != 0 { break; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_19__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_19__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_19__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_19__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_19__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_19__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_20 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_20 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_20 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_20__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_20__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_20__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_20__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_20__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_20__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_20__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_20, jsize_GD0SpecialAnimationConditionGDNodes_20);
    GD0SpecialAnimationConditionGDNodes_20__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_20__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_20__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_20__uget_globals(this)) &lt; 3)) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_20__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_20__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_20__uget_globals(this)) &lt; 3)) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_20__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_20__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_20__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_20__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_20__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_20__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_21 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_21 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_21 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_21__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_21__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_21__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_21__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_21__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_21__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id20"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_21__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_21, jsize_GD0SpecialAnimationConditionGDNodes_21);
    GD0SpecialAnimationConditionGDNodes_21__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_21__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_21__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_21__uget_globals(this)) &lt; 7)) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_21__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_21__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_21__uget_globals(this)) &lt; 7)) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_21__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_21__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_21__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_21__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_21__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_21__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_22 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_22 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_22 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_22__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_22__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_22__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_22__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_22__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_22__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id21"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_22__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_22, jsize_GD0SpecialAnimationConditionGDNodes_22);
    GD0SpecialAnimationConditionGDNodes_22__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_22__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_22__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_22__uget_globals(this)) &lt; 12)) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_22__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_22__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_22__uget_globals(this)) &lt; 12)) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_22__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_22__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_22__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_22__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_22__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_22__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_23 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_23 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_23 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_23__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_23__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_23__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_23__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_23__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_23__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id22"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_23__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_23, jsize_GD0SpecialAnimationConditionGDNodes_23);
    GD0SpecialAnimationConditionGDNodes_23__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_23__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_23__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_23__uget_globals(this)) &lt; 18)) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_23__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_23__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_23__uget_globals(this)) &lt; 18)) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_23__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_23__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_23__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_23__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_23__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_23__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_24 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_24 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_24 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_24__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_24__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_24__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_24__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_24__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_24__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: "));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_24__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_24, jsize_GD0SpecialAnimationConditionGDNodes_24);
    GD0SpecialAnimationConditionGDNodes_24__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_24__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_24__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_24__uget_globals(this)) &lt; 23)) {
                        GDNode__m_processStatsE_0(this);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_24__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_24__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(jb(jgetf_enemyCount(GD0SpecialAnimationConditionGDNodes_24__uget_globals(this)) &lt; 23)) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_24__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_24__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_24__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_24__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_24__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_24__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_25 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_25 jouter touchMotionGestureFactory gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> released
// jouter GD0SpecialAnimationConditionGDNodes_25 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_25__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_25__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_25__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_25__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_25__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_25__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_25__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=SourisBouton parameters=,Left,"));
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_25__uset_released(this, 1);
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_25__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_25, jsize_GD0SpecialAnimationConditionGDNodes_25);
    GD0SpecialAnimationConditionGDNodes_25__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_25__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_25__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_25__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    if jt(jb(jm_getMotionGesture_0(l_motionGestureEvent) == jgetf_RELEASED(GD0SpecialAnimationConditionGDNodes_25__uget_touchMotionGestureFactory(this)))) {
                        GD0SpecialAnimationConditionGDNodes_25__uset_released(this, 1);
                        { return 0; }
                    }
                    if jt(jb(jm_getMotionGesture_0(l_motionGestureEvent) == jgetf_PRESSED(GD0SpecialAnimationConditionGDNodes_25__uget_touchMotionGestureFactory(this)))) {
                        GD0SpecialAnimationConditionGDNodes_25__uset_released(this, 0);
                    }
                    if jt(GD0SpecialAnimationConditionGDNodes_25__uget_released(this)) {
                        { return 0; }
                    }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_25__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
                    jm_processReleasedStats_0(this);
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_25__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_25__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_25__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_25__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_25__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_25__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_25__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_25__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_26 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_26 jouter touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> runnable
// jouter GD0SpecialAnimationConditionGDNodes_26 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_26__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_26__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_26__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_26__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_26__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_26__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_26__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_26__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,"));
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_26__uset_runnable(this, GD0SpecialAnimationConditionGDNodes_27__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_26__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_26, jsize_GD0SpecialAnimationConditionGDNodes_26);
    GD0SpecialAnimationConditionGDNodes_26__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_26__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_26__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    GD0SpecialAnimationConditionGDNodes_26__uset_currentRunnable(this, GD0SpecialAnimationConditionGDNodes_26__uget_runnable(this));
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_26__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    l_size: i64 = jm_size_0(jgetf_LeftGDGameLayerList(GD0SpecialAnimationConditionGDNodes_26__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    l_gameLayer: i64 = 0;
                    if true {
                        l_index: i64 = 0;
                        jfirst_N114449 := true;
                        for {
                            if !jfirst_N114449 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N114449 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        l_gameLayer = jm_get_1(jgetf_LeftGDGameLayerList(GD0SpecialAnimationConditionGDNodes_26__uget_globals(this)), l_index);
                        if jexc != 0 { break; }
                        l_point: i64 = jm_getCurrentPoint_0(l_motionGestureEvent);
                        if jexc != 0 { break; }
                        if jt(jm_isInside_6(GD0SpecialAnimationConditionGDNodes_26__uget_rectangleCollisionUtil(this), jm_getXP_0(l_gameLayer), ji(jm_getYP_0(l_gameLayer) - 2), jm_getX2_0(l_gameLayer), ji(jm_getY2_0(l_gameLayer) + 2), jm_getX_0(l_point), jm_getY_0(l_point))) {
                            if jt(jb(l_lastMotionGestureInput == jgetf_PRESSED(GD0SpecialAnimationConditionGDNodes_26__uget_touchMotionGestureFactory(this)))) {
                                { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                            } else if jt(jb(l_lastMotionGestureInput == jgetf_RELEASED(GD0SpecialAnimationConditionGDNodes_26__uget_touchMotionGestureFactory(this)))) {
                                jm_processReleased_0(this);
                                if jexc != 0 { break; }
                            }
                        } else {
                            jm_processReleased_0(this);
                            if jexc != 0 { break; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_26__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processReleasedStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(GD0SpecialAnimationConditionGDNodes_26__uget_currentRunnable(this) != NullRunnable__s_getInstance_0())) {
                        GD0SpecialAnimationConditionGDNodes_26__uset_currentRunnable(this, NullRunnable__s_getInstance_0());
                        if jexc != 0 { return 0; }
                        jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_26__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_26__uget_gameGlobals(this))));
                        if jexc != 0 { return 0; }
                    } else {
                    }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_26__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_26__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_26__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_26__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_26__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_26__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_26__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_27 extends ABRunnable
// jfield GD0SpecialAnimationConditionGDNodes_27 jouter globals logUtil commonStrings gdNodeStatsFactory gdUtil gameGlobals
// jouter GD0SpecialAnimationConditionGDNodes_27 GD0SpecialAnimationConditionGDNodes_26
GD0SpecialAnimationConditionGDNodes_27__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_27__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_27__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_27__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_27__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_27__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_27__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_27__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_27__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_27, jsize_GD0SpecialAnimationConditionGDNodes_27);
    GD0SpecialAnimationConditionGDNodes_27__uset_jouter(this, p_jouter);
    ABRunnable__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_27__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_27__m_run_0 :: proc(this: i64) -&gt; i64 {
                        for {
                            jm_push_2(GD0SpecialAnimationConditionGDNodes_27__uget_gdNodeStatsFactory(this), 0, </xsl:text><xsl:value-of select="$id25"/><xsl:text>);
                            if jexc != 0 { break; }
                            jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_27__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_27__uget_gameGlobals(this))));
                            if jexc != 0 { break; }
                            jm_push_2(GD0SpecialAnimationConditionGDNodes_27__uget_gdNodeStatsFactory(this), 1, </xsl:text><xsl:value-of select="$id25"/><xsl:text>);
                            if jexc != 0 { break; }
                            break;
                        }
                        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                            l_e: i64 = jexc;
                            jexc = 0;
                            jm_put_4(GD0SpecialAnimationConditionGDNodes_27__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_27__uget_commonStrings(this))), jr_str("Runnable")), this, jgetf_RUN(GD0SpecialAnimationConditionGDNodes_27__uget_commonStrings(this)), l_e);
                            if jexc != 0 { return 0; }
                        }
                        if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_28 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_28 jouter gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_28 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_28__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_28__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_28__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_28__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_28__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_28__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_28__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_28__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_28, jsize_GD0SpecialAnimationConditionGDNodes_28);
    GD0SpecialAnimationConditionGDNodes_28__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_28__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_28__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_size: i64 = jm_size_0(jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_28__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    l_ShipGDGameLayer: i64 = 0;
                    l_Ship: i64 = 0;
                    if true {
                        l_index: i64 = 0;
                        jfirst_N116510 := true;
                        for {
                            if !jfirst_N116510 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N116510 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        l_ShipGDGameLayer = jm_get_1(jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_28__uget_globals(this)), l_index);
                        if jexc != 0 { break; }
                        l_Ship = jgetf_gdObject(l_ShipGDGameLayer);
                        if jt(jb(jm_getXP_0(l_ShipGDGameLayer) &gt; 50)) {
                            { return 1; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_28__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_28__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(1) {
                            jthrow(RuntimeException__new_0());
                        if jexc != 0 { break; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_28__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_28__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_28__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_28__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_28__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_28__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_29 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_29 jouter touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> runnable
// jouter GD0SpecialAnimationConditionGDNodes_29 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_29__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_29__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_29__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_29__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_29__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_29__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_29__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_29__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,"));
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_29__uset_runnable(this, GD0SpecialAnimationConditionGDNodes_30__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_29__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_29, jsize_GD0SpecialAnimationConditionGDNodes_29);
    GD0SpecialAnimationConditionGDNodes_29__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_29__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_29__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    GD0SpecialAnimationConditionGDNodes_29__uset_currentRunnable(this, GD0SpecialAnimationConditionGDNodes_29__uget_runnable(this));
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_29__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    l_size: i64 = jm_size_0(jgetf_RightGDGameLayerList(GD0SpecialAnimationConditionGDNodes_29__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    l_gameLayer: i64 = 0;
                    if true {
                        l_index: i64 = 0;
                        jfirst_N118912 := true;
                        for {
                            if !jfirst_N118912 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N118912 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        l_gameLayer = jm_get_1(jgetf_RightGDGameLayerList(GD0SpecialAnimationConditionGDNodes_29__uget_globals(this)), l_index);
                        if jexc != 0 { break; }
                        l_point: i64 = jm_getCurrentPoint_0(l_motionGestureEvent);
                        if jexc != 0 { break; }
                        if jt(jm_isInside_6(GD0SpecialAnimationConditionGDNodes_29__uget_rectangleCollisionUtil(this), jm_getXP_0(l_gameLayer), ji(jm_getYP_0(l_gameLayer) - 2), jm_getX2_0(l_gameLayer), ji(jm_getY2_0(l_gameLayer) + 2), jm_getX_0(l_point), jm_getY_0(l_point))) {
                            if jt(jb(l_lastMotionGestureInput == jgetf_PRESSED(GD0SpecialAnimationConditionGDNodes_29__uget_touchMotionGestureFactory(this)))) {
                                { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                            } else if jt(jb(l_lastMotionGestureInput == jgetf_RELEASED(GD0SpecialAnimationConditionGDNodes_29__uget_touchMotionGestureFactory(this)))) {
                                jm_processReleased_0(this);
                                if jexc != 0 { break; }
                            }
                        } else {
                            jm_processReleased_0(this);
                            if jexc != 0 { break; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_29__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processReleasedStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(GD0SpecialAnimationConditionGDNodes_29__uget_currentRunnable(this) != NullRunnable__s_getInstance_0())) {
                        GD0SpecialAnimationConditionGDNodes_29__uset_currentRunnable(this, NullRunnable__s_getInstance_0());
                        if jexc != 0 { return 0; }
                        jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_29__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_29__uget_gameGlobals(this))));
                        if jexc != 0 { return 0; }
                    } else {
                    }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_29__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_29__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_29__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_29__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_29__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_29__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_29__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_30 extends ABRunnable
// jfield GD0SpecialAnimationConditionGDNodes_30 jouter globals logUtil commonStrings gdNodeStatsFactory gdUtil gameGlobals
// jouter GD0SpecialAnimationConditionGDNodes_30 GD0SpecialAnimationConditionGDNodes_29
GD0SpecialAnimationConditionGDNodes_30__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_30__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_30__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_30__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_30__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_30__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_30__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_30__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_30__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_30, jsize_GD0SpecialAnimationConditionGDNodes_30);
    GD0SpecialAnimationConditionGDNodes_30__uset_jouter(this, p_jouter);
    ABRunnable__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_30__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_30__m_run_0 :: proc(this: i64) -&gt; i64 {
                        for {
                            jm_push_2(GD0SpecialAnimationConditionGDNodes_30__uget_gdNodeStatsFactory(this), 0, </xsl:text><xsl:value-of select="$id27"/><xsl:text>);
                            if jexc != 0 { break; }
                            jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_30__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_30__uget_gameGlobals(this))));
                            if jexc != 0 { break; }
                            jm_push_2(GD0SpecialAnimationConditionGDNodes_30__uget_gdNodeStatsFactory(this), 1, </xsl:text><xsl:value-of select="$id27"/><xsl:text>);
                            if jexc != 0 { break; }
                            break;
                        }
                        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                            l_e: i64 = jexc;
                            jexc = 0;
                            jm_put_4(GD0SpecialAnimationConditionGDNodes_30__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_30__uget_commonStrings(this))), jr_str("Runnable")), this, jgetf_RUN(GD0SpecialAnimationConditionGDNodes_30__uget_commonStrings(this)), l_e);
                            if jexc != 0 { return 0; }
                        }
                        if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_31 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_31 jouter gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_31 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_31__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_31__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_31__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_31__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_31__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_31__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_31__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_31__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_31, jsize_GD0SpecialAnimationConditionGDNodes_31);
    GD0SpecialAnimationConditionGDNodes_31__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_31__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_31__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_size: i64 = jm_size_0(jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_31__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    l_ShipGDGameLayer: i64 = 0;
                    l_Ship: i64 = 0;
                    if true {
                        l_index: i64 = 0;
                        jfirst_N120973 := true;
                        for {
                            if !jfirst_N120973 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N120973 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        l_ShipGDGameLayer = jm_get_1(jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_31__uget_globals(this)), l_index);
                        if jexc != 0 { break; }
                        l_Ship = jgetf_gdObject(l_ShipGDGameLayer);
                        if jt(jb(jm_getXP_0(l_ShipGDGameLayer) &lt; jm_SceneWindowWidth_0(GD0SpecialAnimationConditionGDNodes_31__uget_gdUtil(this)))) {
                            { return 1; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_31__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_31__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(1) {
                            jthrow(RuntimeException__new_0());
                        if jexc != 0 { break; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_31__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_31__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_31__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_31__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_31__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_31__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_32 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_32 jouter touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> runnable
// jouter GD0SpecialAnimationConditionGDNodes_32 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_32__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_32__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_32__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_32__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_32__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_32__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_32__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_32__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,"));
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_32__uset_runnable(this, GD0SpecialAnimationConditionGDNodes_33__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_32__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_32, jsize_GD0SpecialAnimationConditionGDNodes_32);
    GD0SpecialAnimationConditionGDNodes_32__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_32__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_32__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    GD0SpecialAnimationConditionGDNodes_32__uset_currentRunnable(this, GD0SpecialAnimationConditionGDNodes_32__uget_runnable(this));
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_32__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    l_size: i64 = jm_size_0(jgetf_FireGDGameLayerList(GD0SpecialAnimationConditionGDNodes_32__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    l_gameLayer: i64 = 0;
                    if true {
                        l_index: i64 = 0;
                        jfirst_N123390 := true;
                        for {
                            if !jfirst_N123390 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N123390 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        l_gameLayer = jm_get_1(jgetf_FireGDGameLayerList(GD0SpecialAnimationConditionGDNodes_32__uget_globals(this)), l_index);
                        if jexc != 0 { break; }
                        l_point: i64 = jm_getCurrentPoint_0(l_motionGestureEvent);
                        if jexc != 0 { break; }
                        if jt(jm_isInside_6(GD0SpecialAnimationConditionGDNodes_32__uget_rectangleCollisionUtil(this), jm_getXP_0(l_gameLayer), ji(jm_getYP_0(l_gameLayer) - 2), jm_getX2_0(l_gameLayer), ji(jm_getY2_0(l_gameLayer) + 2), jm_getX_0(l_point), jm_getY_0(l_point))) {
                            if jt(jb(l_lastMotionGestureInput == jgetf_PRESSED(GD0SpecialAnimationConditionGDNodes_32__uget_touchMotionGestureFactory(this)))) {
                                { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                            } else if jt(jb(l_lastMotionGestureInput == jgetf_RELEASED(GD0SpecialAnimationConditionGDNodes_32__uget_touchMotionGestureFactory(this)))) {
                                jm_processReleased_0(this);
                                if jexc != 0 { break; }
                            }
                        } else {
                            jm_processReleased_0(this);
                            if jexc != 0 { break; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_32__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processReleasedStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jb(GD0SpecialAnimationConditionGDNodes_32__uget_currentRunnable(this) != NullRunnable__s_getInstance_0())) {
                        GD0SpecialAnimationConditionGDNodes_32__uset_currentRunnable(this, NullRunnable__s_getInstance_0());
                        if jexc != 0 { return 0; }
                        jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_32__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_32__uget_gameGlobals(this))));
                        if jexc != 0 { return 0; }
                    } else {
                    }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_32__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_32__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_32__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_32__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_32__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_32__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_32__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_33 extends ABRunnable
// jfield GD0SpecialAnimationConditionGDNodes_33 jouter globals logUtil commonStrings gdNodeStatsFactory gdUtil gameGlobals
// jouter GD0SpecialAnimationConditionGDNodes_33 GD0SpecialAnimationConditionGDNodes_32
GD0SpecialAnimationConditionGDNodes_33__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_33__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_33__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_33__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_33__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_33__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_33__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_33__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_33__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_33, jsize_GD0SpecialAnimationConditionGDNodes_33);
    GD0SpecialAnimationConditionGDNodes_33__uset_jouter(this, p_jouter);
    ABRunnable__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_33__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_33__m_run_0 :: proc(this: i64) -&gt; i64 {
                        for {
                            jm_push_2(GD0SpecialAnimationConditionGDNodes_33__uget_gdNodeStatsFactory(this), 0, </xsl:text><xsl:value-of select="$id29"/><xsl:text>);
                            if jexc != 0 { break; }
                            jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_33__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_33__uget_gameGlobals(this))));
                            if jexc != 0 { break; }
                            jm_push_2(GD0SpecialAnimationConditionGDNodes_33__uget_gdNodeStatsFactory(this), 1, </xsl:text><xsl:value-of select="$id29"/><xsl:text>);
                            if jexc != 0 { break; }
                            break;
                        }
                        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                            l_e: i64 = jexc;
                            jexc = 0;
                            jm_put_4(GD0SpecialAnimationConditionGDNodes_33__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_33__uget_commonStrings(this))), jr_str("Runnable")), this, jgetf_RUN(GD0SpecialAnimationConditionGDNodes_33__uget_commonStrings(this)), l_e);
                            if jexc != 0 { return 0; }
                        }
                        if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_34 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_34 jouter groupLayerManagerListener gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_34 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_34__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_34__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_34__uset_groupLayerManagerListener(this, GroupLayerManagerListener__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_34__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_34__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_34__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_34__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_34__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_34, jsize_GD0SpecialAnimationConditionGDNodes_34);
    GD0SpecialAnimationConditionGDNodes_34__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_34__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_34__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = jm_processC_0(this);
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_34__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_34__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_34__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_34__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_34__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_34__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_34__m_processC_0 :: proc(this: i64) -&gt; i64 {
                    l_size: i64 = jm_getGroupSize_1(GD0SpecialAnimationConditionGDNodes_34__uget_groupLayerManagerListener(this), jgetf_BulletGroupInterface(GD0SpecialAnimationConditionGDNodes_34__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if jt(jb(l_size &lt; 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_34__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_34__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_35 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_35 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_35 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_35__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_35__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_35__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_35__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_35__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_35__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_35__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_35, jsize_GD0SpecialAnimationConditionGDNodes_35);
    GD0SpecialAnimationConditionGDNodes_35__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_35__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_35__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_35__uget_logUtil(this), GD0SpecialAnimationConditionGDNodes_35__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(this), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_35__uget_commonStrings(this)));
                    if jexc != 0 { return 0; }
                    jr_aset(jgetf_inputProcessorArray(GD0SpecialAnimationConditionGDNodes_35__uget_globals(this)), Canvas__sget_LEFT(), GD0SpecialAnimationConditionGDNodes_36__new_1(this));
                    if jexc != 0 { return 0; }
                    l_size: i64 = jgetf_MAX(InputFactory__s_getInstance_0());
                    if jexc != 0 { return 0; }
                    if true {
                        l_index: i64 = 0;
                        jfirst_N127532 := true;
                        for {
                            if !jfirst_N127532 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N127532 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        if jt(jb(l_index != Canvas__sget_LEFT())) {
                            jr_aset(jgetf_unmappedInputProcessorArray(GD0SpecialAnimationConditionGDNodes_35__uget_globals(this)), l_index, GD0SpecialAnimationConditionGDNodes_37__new_1(this));
                            if jexc != 0 { break; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_35__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_35__uget_gameGlobals(this)), GDNode__new_1(</xsl:text><xsl:value-of select="$id31"/><xsl:text>));
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_35__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_35__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_35__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_35__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_35__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_35__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_35__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_35__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_36 extends GDRGameInputProcessor
// jfield GD0SpecialAnimationConditionGDNodes_36 jouter gdUtil gameGlobals globals hasPressed
// jouter GD0SpecialAnimationConditionGDNodes_36 GD0SpecialAnimationConditionGDNodes_35
GD0SpecialAnimationConditionGDNodes_36__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_36__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_36__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_36__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_36__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_36__uset_hasPressed(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_36__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_36, jsize_GD0SpecialAnimationConditionGDNodes_36);
    GD0SpecialAnimationConditionGDNodes_36__uset_jouter(this, p_jouter);
    GDRGameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_36__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_36__m_processEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
                            jm_processEvent_2(GD0SpecialAnimationConditionGDNodes_36__uget_releasedGameInputProcessor(this), l_allbinaryLayerManager, l_gameKeyEvent);
                            if jexc != 0 { return 0; }
                            jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_36__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_36__uget_gameGlobals(this))));
                            if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_36__m_processReleasedEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
                            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_36__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_36__uget_gameGlobals(this))));
                            if jexc != 0 { return 0; }
                            jm_processReleasedEvent_2(GD0SpecialAnimationConditionGDNodes_36__uget_releasedGameInputProcessor(this), l_allbinaryLayerManager, l_gameKeyEvent);
                            if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_37 extends GameInputProcessor
// jfield GD0SpecialAnimationConditionGDNodes_37 jouter gdUtil gameGlobals hasPressed
// jouter GD0SpecialAnimationConditionGDNodes_37 GD0SpecialAnimationConditionGDNodes_35
GD0SpecialAnimationConditionGDNodes_37__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_37__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_37__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_37__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_37__uset_hasPressed(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_37__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_37, jsize_GD0SpecialAnimationConditionGDNodes_37);
    GD0SpecialAnimationConditionGDNodes_37__uset_jouter(this, p_jouter);
    GameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_37__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_37__m_processEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_37__m_processReleasedEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_37__m_process_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_keyAsInteger: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_keyAsInteger: i64 = p_keyAsInteger;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_37__m_processReleased_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_keyAsInteger: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_keyAsInteger: i64 = p_keyAsInteger;
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_38 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_38 jouter gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_38 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_38__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_38__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_38__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_38__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_38__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_38__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_38__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_38__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_38, jsize_GD0SpecialAnimationConditionGDNodes_38);
    GD0SpecialAnimationConditionGDNodes_38__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_38__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_38__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_size: i64 = jm_size_0(jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_38__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    l_ShipGDGameLayer: i64 = 0;
                    l_Ship: i64 = 0;
                    if true {
                        l_index: i64 = 0;
                        jfirst_N129625 := true;
                        for {
                            if !jfirst_N129625 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N129625 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        l_ShipGDGameLayer = jm_get_1(jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_38__uget_globals(this)), l_index);
                        if jexc != 0 { break; }
                        l_Ship = jgetf_gdObject(l_ShipGDGameLayer);
                        if jt(jb(jm_getXP_0(l_ShipGDGameLayer) &gt; 50)) {
                            { return 1; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_38__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_38__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(1) {
                            jthrow(RuntimeException__new_0());
                        if jexc != 0 { break; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_38__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_38__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_38__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_38__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_38__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_38__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_39 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_39 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_39 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_39__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_39__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_39__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_39__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_39__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_39__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id33"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_39__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_39, jsize_GD0SpecialAnimationConditionGDNodes_39);
    GD0SpecialAnimationConditionGDNodes_39__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_39__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_39__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_39__uget_logUtil(this), GD0SpecialAnimationConditionGDNodes_39__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(this), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_39__uget_commonStrings(this)));
                    if jexc != 0 { return 0; }
                    jr_aset(jgetf_inputProcessorArray(GD0SpecialAnimationConditionGDNodes_39__uget_globals(this)), Canvas__sget_RIGHT(), GD0SpecialAnimationConditionGDNodes_40__new_1(this));
                    if jexc != 0 { return 0; }
                    l_size: i64 = jgetf_MAX(InputFactory__s_getInstance_0());
                    if jexc != 0 { return 0; }
                    if true {
                        l_index: i64 = 0;
                        jfirst_N131821 := true;
                        for {
                            if !jfirst_N131821 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N131821 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        if jt(jb(l_index != Canvas__sget_RIGHT())) {
                            jr_aset(jgetf_unmappedInputProcessorArray(GD0SpecialAnimationConditionGDNodes_39__uget_globals(this)), l_index, GD0SpecialAnimationConditionGDNodes_41__new_1(this));
                            if jexc != 0 { break; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_39__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_39__uget_gameGlobals(this)), GDNode__new_1(</xsl:text><xsl:value-of select="$id33"/><xsl:text>));
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_39__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_39__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_39__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_39__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_39__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_39__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_39__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_39__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_40 extends GDRGameInputProcessor
// jfield GD0SpecialAnimationConditionGDNodes_40 jouter gdUtil gameGlobals globals hasPressed
// jouter GD0SpecialAnimationConditionGDNodes_40 GD0SpecialAnimationConditionGDNodes_39
GD0SpecialAnimationConditionGDNodes_40__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_40__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_40__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_40__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_40__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_40__uset_hasPressed(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_40__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_40, jsize_GD0SpecialAnimationConditionGDNodes_40);
    GD0SpecialAnimationConditionGDNodes_40__uset_jouter(this, p_jouter);
    GDRGameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_40__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_40__m_processEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
                            jm_processEvent_2(GD0SpecialAnimationConditionGDNodes_40__uget_releasedGameInputProcessor(this), l_allbinaryLayerManager, l_gameKeyEvent);
                            if jexc != 0 { return 0; }
                            jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_40__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_40__uget_gameGlobals(this))));
                            if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_40__m_processReleasedEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
                            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_40__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_40__uget_gameGlobals(this))));
                            if jexc != 0 { return 0; }
                            jm_processReleasedEvent_2(GD0SpecialAnimationConditionGDNodes_40__uget_releasedGameInputProcessor(this), l_allbinaryLayerManager, l_gameKeyEvent);
                            if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_41 extends GameInputProcessor
// jfield GD0SpecialAnimationConditionGDNodes_41 jouter gdUtil gameGlobals hasPressed
// jouter GD0SpecialAnimationConditionGDNodes_41 GD0SpecialAnimationConditionGDNodes_39
GD0SpecialAnimationConditionGDNodes_41__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_41__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_41__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_41__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_41__uset_hasPressed(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_41__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_41, jsize_GD0SpecialAnimationConditionGDNodes_41);
    GD0SpecialAnimationConditionGDNodes_41__uset_jouter(this, p_jouter);
    GameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_41__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_41__m_processEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_41__m_processReleasedEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_41__m_process_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_keyAsInteger: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_keyAsInteger: i64 = p_keyAsInteger;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_41__m_processReleased_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_keyAsInteger: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_keyAsInteger: i64 = p_keyAsInteger;
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_42 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_42 jouter gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_42 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_42__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_42__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_42__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_42__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_42__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_42__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_42__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id34"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_42__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_42, jsize_GD0SpecialAnimationConditionGDNodes_42);
    GD0SpecialAnimationConditionGDNodes_42__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_42__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_42__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_size: i64 = jm_size_0(jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_42__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    l_ShipGDGameLayer: i64 = 0;
                    l_Ship: i64 = 0;
                    if true {
                        l_index: i64 = 0;
                        jfirst_N133914 := true;
                        for {
                            if !jfirst_N133914 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N133914 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        l_ShipGDGameLayer = jm_get_1(jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_42__uget_globals(this)), l_index);
                        if jexc != 0 { break; }
                        l_Ship = jgetf_gdObject(l_ShipGDGameLayer);
                        if jt(jb(jm_getXP_0(l_ShipGDGameLayer) &lt; ji(jm_SceneWindowWidth_0(GD0SpecialAnimationConditionGDNodes_42__uget_gdUtil(this)) - 50))) {
                            { return 1; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_42__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_42__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        if jt(1) {
                            jthrow(RuntimeException__new_0());
                        if jexc != 0 { break; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_42__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_42__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_42__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_42__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_42__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_42__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_43 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_43 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_43 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_43__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_43__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_43__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_43__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_43__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_43__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id35"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_43__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_43, jsize_GD0SpecialAnimationConditionGDNodes_43);
    GD0SpecialAnimationConditionGDNodes_43__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_43__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_43__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_43__uget_logUtil(this), GD0SpecialAnimationConditionGDNodes_43__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(this), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_43__uget_commonStrings(this)));
                    if jexc != 0 { return 0; }
                    jr_aset(jgetf_inputProcessorArray(GD0SpecialAnimationConditionGDNodes_43__uget_globals(this)), Canvas__sget_KEY_NUM0(), GD0SpecialAnimationConditionGDNodes_44__new_1(this));
                    if jexc != 0 { return 0; }
                    l_size: i64 = jgetf_MAX(InputFactory__s_getInstance_0());
                    if jexc != 0 { return 0; }
                    if true {
                        l_index: i64 = 0;
                        jfirst_N136134 := true;
                        for {
                            if !jfirst_N136134 {
                                l_index = ji(l_index + 1);
                            }
                            jfirst_N136134 = false;
                            if !jt(jb(l_index &lt; l_size)) { break; }
                        if jt(jb(l_index != Canvas__sget_KEY_NUM0())) {
                            jr_aset(jgetf_unmappedInputProcessorArray(GD0SpecialAnimationConditionGDNodes_43__uget_globals(this)), l_index, GD0SpecialAnimationConditionGDNodes_45__new_1(this));
                            if jexc != 0 { break; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    jr_aset(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_43__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_43__uget_gameGlobals(this)), GDNode__new_1(</xsl:text><xsl:value-of select="$id35"/><xsl:text>));
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_43__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_43__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_43__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_43__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_43__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_43__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_43__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_43__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_44 extends GDRGameInputProcessor
// jfield GD0SpecialAnimationConditionGDNodes_44 jouter gdUtil gameGlobals globals hasPressed
// jouter GD0SpecialAnimationConditionGDNodes_44 GD0SpecialAnimationConditionGDNodes_43
GD0SpecialAnimationConditionGDNodes_44__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_44__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_44__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_44__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_44__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_44__uset_hasPressed(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_44__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_44, jsize_GD0SpecialAnimationConditionGDNodes_44);
    GD0SpecialAnimationConditionGDNodes_44__uset_jouter(this, p_jouter);
    GDRGameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_44__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_44__m_processEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
                            jm_processEvent_2(GD0SpecialAnimationConditionGDNodes_44__uget_releasedGameInputProcessor(this), l_allbinaryLayerManager, l_gameKeyEvent);
                            if jexc != 0 { return 0; }
                            jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_44__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_44__uget_gameGlobals(this))));
                            if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_44__m_processReleasedEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
                            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_44__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_44__uget_gameGlobals(this))));
                            if jexc != 0 { return 0; }
                            jm_processReleasedEvent_2(GD0SpecialAnimationConditionGDNodes_44__uget_releasedGameInputProcessor(this), l_allbinaryLayerManager, l_gameKeyEvent);
                            if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_45 extends GameInputProcessor
// jfield GD0SpecialAnimationConditionGDNodes_45 jouter gdUtil gameGlobals hasPressed
// jouter GD0SpecialAnimationConditionGDNodes_45 GD0SpecialAnimationConditionGDNodes_43
GD0SpecialAnimationConditionGDNodes_45__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_45__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_45__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_45__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_45__uset_hasPressed(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_45__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_45, jsize_GD0SpecialAnimationConditionGDNodes_45);
    GD0SpecialAnimationConditionGDNodes_45__uset_jouter(this, p_jouter);
    GameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_45__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_45__m_processEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_45__m_processReleasedEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_45__m_process_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_keyAsInteger: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_keyAsInteger: i64 = p_keyAsInteger;
    return 0;
}
GD0SpecialAnimationConditionGDNodes_45__m_processReleased_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_keyAsInteger: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_keyAsInteger: i64 = p_keyAsInteger;
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_46 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_46 jouter groupLayerManagerListener gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_46 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_46__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_46__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_46__uset_groupLayerManagerListener(this, GroupLayerManagerListener__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_46__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_46__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_46__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_46__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id36"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_46__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_46, jsize_GD0SpecialAnimationConditionGDNodes_46);
    GD0SpecialAnimationConditionGDNodes_46__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_46__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_46__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = jm_processC_0(this);
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_46__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_46__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_46__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_46__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_46__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_46__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_46__m_processC_0 :: proc(this: i64) -&gt; i64 {
                    l_size: i64 = jm_getGroupSize_1(GD0SpecialAnimationConditionGDNodes_46__uget_groupLayerManagerListener(this), jgetf_BulletGroupInterface(GD0SpecialAnimationConditionGDNodes_46__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if jt(jb(l_size &lt; 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_46__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_46__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_47 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_47 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_47 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_47__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_47__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_47__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_47__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_47__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_47__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id37"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_47__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_47, jsize_GD0SpecialAnimationConditionGDNodes_47);
    GD0SpecialAnimationConditionGDNodes_47__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_47__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_47__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this));
                    l_EnemySize3: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if true {
                        l_EnemyIndex3: i64 = 0;
                        jfirst_N139697 := true;
                        for {
                            if !jfirst_N139697 {
                                l_EnemyIndex3 = ji(l_EnemyIndex3 + 1);
                            }
                            jfirst_N139697 = false;
                            if !jt(jb(l_EnemyIndex3 &lt; l_EnemySize3)) { break; }
                        l_gdGameLayerList: i64 = (jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this)), l_EnemyIndex3));
                        if jexc != 0 { break; }
                        l_index2: i64 = 0;
                        for jt(jb(l_index2 &lt; jm_size_0(l_gdGameLayerList2))) {
                            l_initialSize2: i64 = jm_size_0(l_gdGameLayerList2);
                            if jexc != 0 { break; }
                            l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index2);
                            if jexc != 0 { break; }
                            l_index: i64 = 0;
                            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                                if jexc != 0 { break; }
                                l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                                if jexc != 0 { break; }
                                if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                    if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                        jm_putF_3(GD0SpecialAnimationConditionGDNodes_47__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_47__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_47__uget_commonStrings(this)));
                                        if jexc != 0 { break; }
                                        { return l_result; }
                                    }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_47__uget_gameGlobals(this)), 0, l_gameLayer2);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_47__uget_gameGlobals(this)), 1, l_gameLayer);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_47__uget_gameGlobals(this)), 9, l_gameLayer2);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_47__uget_gameGlobals(this)), 25, l_gameLayer);
                                    if jexc != 0 { break; }
                                    l_result = 1;
                                }
                                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                    l_index = ji(l_index - 1);
                                }
                                l_index = ji(l_index + 1);
                            }
                            if jexc != 0 { break; }
                            if jt(jb(l_initialSize2 &gt; jm_size_0(l_gdGameLayerList2))) {
                                l_index2 = ji(l_index2 - 1);
                            }
                            l_index2 = ji(l_index2 + 1);
                        }
                        if jexc != 0 { break; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_47__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this));
                    l_EnemySize3: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if true {
                        l_EnemyIndex3: i64 = 0;
                        jfirst_N141004 := true;
                        for {
                            if !jfirst_N141004 {
                                l_EnemyIndex3 = ji(l_EnemyIndex3 + 1);
                            }
                            jfirst_N141004 = false;
                            if !jt(jb(l_EnemyIndex3 &lt; l_EnemySize3)) { break; }
                        l_gdGameLayerList: i64 = (jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this)), l_EnemyIndex3));
                        if jexc != 0 { break; }
                        l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index3);
                        if jexc != 0 { break; }
                        l_index: i64 = 0;
                        for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                            l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                            if jexc != 0 { break; }
                            l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                            if jexc != 0 { break; }
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_47__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_47__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_47__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_47__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_47__uget_gameGlobals(this)), 1, l_gameLayer);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_47__uget_gameGlobals(this)), 9, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_47__uget_gameGlobals(this)), 25, l_gameLayer);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                l_index = ji(l_index - 1);
                            }
                            l_index = ji(l_index + 1);
                        }
                        if jexc != 0 { break; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_47__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_47__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    l_result: i64 = 0;
                    for {
                        l_BulletGDGameLayerList: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this));
                        if jt(jb(jm_size_0(l_BulletGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BulletGDGameLayer: i64 = jm_get_1(l_BulletGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Bullet: i64 = jgetf_gdObject(l_BulletGDGameLayer);
                        l_sizeG25: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this)));
                        if jexc != 0 { break; }
                        if true {
                            l_indexG25: i64 = 0;
                            jfirst_N142475 := true;
                            for {
                                if !jfirst_N142475 {
                                    l_indexG25 = ji(l_indexG25 + 1);
                                }
                                jfirst_N142475 = false;
                                if !jt(jb(l_indexG25 &lt; l_sizeG25)) { break; }
                            l_EnemyGDGameLayerList25: i64 = jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_47__uget_globals(this)), l_indexG25);
                            if jexc != 0 { break; }
                            if jt(jb(jm_size_0(l_EnemyGDGameLayerList25) == 0)) {
                                { return 0; }
                            }
                            l_EnemyGDGameLayer25: i64 = jm_get_1(l_EnemyGDGameLayerList25, 0);
                            if jexc != 0 { break; }
                            l_Enemy25: i64 = jgetf_gdObject(l_EnemyGDGameLayer25);
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_EnemyGDGameLayer25), l_EnemyGDGameLayer25, l_BulletGDGameLayer)) {
                                if jt(jm_isDestroyed_0(l_EnemyGDGameLayer25)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_47__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_47__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(this), jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_47__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(l_gameLayerArray, 9, l_BulletGDGameLayer);
                                if jexc != 0 { break; }
                                jr_aset(l_gameLayerArray, 25, l_EnemyGDGameLayer25);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            }
                        }
                        if jexc != 0 { break; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_47__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_47__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_47__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_47__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_47__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_47__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_48 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_48 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_48 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_48__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_48__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_48__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_48__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_48__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_48__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id38"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_48__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_48, jsize_GD0SpecialAnimationConditionGDNodes_48);
    GD0SpecialAnimationConditionGDNodes_48__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_48__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_48__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_48__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_48__uget_globals(this));
                    l_index2: i64 = 0;
                    for jt(jb(l_index2 &lt; jm_size_0(l_gdGameLayerList2))) {
                        l_initialSize2: i64 = jm_size_0(l_gdGameLayerList2);
                        if jexc != 0 { break; }
                        l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index2);
                        if jexc != 0 { break; }
                        l_index: i64 = 0;
                        for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                            l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                            if jexc != 0 { break; }
                            l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                            if jexc != 0 { break; }
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_48__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_48__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_48__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_48__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_48__uget_gameGlobals(this)), 1, l_gameLayer);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_48__uget_gameGlobals(this)), 9, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_48__uget_gameGlobals(this)), 41, l_gameLayer);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                l_index = ji(l_index - 1);
                            }
                            l_index = ji(l_index + 1);
                        }
                        if jexc != 0 { break; }
                        if jt(jb(l_initialSize2 &gt; jm_size_0(l_gdGameLayerList2))) {
                            l_index2 = ji(l_index2 - 1);
                        }
                        l_index2 = ji(l_index2 + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_48__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_48__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_48__uget_globals(this));
                    l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index3);
                    if jexc != 0 { return 0; }
                    l_index: i64 = 0;
                    for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                        l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                        if jexc != 0 { break; }
                        l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                        if jexc != 0 { break; }
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                            if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_48__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_48__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_48__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_48__uget_gameGlobals(this)), 0, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_48__uget_gameGlobals(this)), 1, l_gameLayer);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_48__uget_gameGlobals(this)), 9, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_48__uget_gameGlobals(this)), 41, l_gameLayer);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                            l_index = ji(l_index - 1);
                        }
                        l_index = ji(l_index + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_48__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_48__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    l_result: i64 = 0;
                    for {
                        l_BulletGDGameLayerList: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_48__uget_globals(this));
                        if jt(jb(jm_size_0(l_BulletGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BulletGDGameLayer: i64 = jm_get_1(l_BulletGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Bullet: i64 = jgetf_gdObject(l_BulletGDGameLayer);
                        l_BombGDGameLayerList: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_48__uget_globals(this));
                        if jt(jb(jm_size_0(l_BombGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BombGDGameLayer25: i64 = jm_get_1(l_BombGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Bomb25: i64 = jgetf_gdObject(l_BombGDGameLayer25);
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_BombGDGameLayer25), l_BombGDGameLayer25, l_BulletGDGameLayer)) {
                            if jt(jm_isDestroyed_0(l_BombGDGameLayer25)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_48__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_48__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(this), jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_48__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(l_gameLayerArray, 9, l_BulletGDGameLayer);
                            if jexc != 0 { break; }
                            jr_aset(l_gameLayerArray, 41, l_BombGDGameLayer25);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_48__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_48__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_48__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_48__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_48__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_48__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_49 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_49 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_49 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_49__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_49__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_49__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_49__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_49__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_49__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id39"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_49__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_49, jsize_GD0SpecialAnimationConditionGDNodes_49);
    GD0SpecialAnimationConditionGDNodes_49__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_49__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_49__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_49__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_49__uget_globals(this));
                    l_index2: i64 = 0;
                    for jt(jb(l_index2 &lt; jm_size_0(l_gdGameLayerList2))) {
                        l_initialSize2: i64 = jm_size_0(l_gdGameLayerList2);
                        if jexc != 0 { break; }
                        l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index2);
                        if jexc != 0 { break; }
                        l_index: i64 = 0;
                        for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                            l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                            if jexc != 0 { break; }
                            l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                            if jexc != 0 { break; }
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_49__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_49__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_49__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_49__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_49__uget_gameGlobals(this)), 1, l_gameLayer);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_49__uget_gameGlobals(this)), 9, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_49__uget_gameGlobals(this)), 44, l_gameLayer);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                l_index = ji(l_index - 1);
                            }
                            l_index = ji(l_index + 1);
                        }
                        if jexc != 0 { break; }
                        if jt(jb(l_initialSize2 &gt; jm_size_0(l_gdGameLayerList2))) {
                            l_index2 = ji(l_index2 - 1);
                        }
                        l_index2 = ji(l_index2 + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_49__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_49__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_49__uget_globals(this));
                    l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index3);
                    if jexc != 0 { return 0; }
                    l_index: i64 = 0;
                    for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                        l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                        if jexc != 0 { break; }
                        l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                        if jexc != 0 { break; }
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                            if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_49__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_49__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_49__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_49__uget_gameGlobals(this)), 0, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_49__uget_gameGlobals(this)), 1, l_gameLayer);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_49__uget_gameGlobals(this)), 9, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_49__uget_gameGlobals(this)), 44, l_gameLayer);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                            l_index = ji(l_index - 1);
                        }
                        l_index = ji(l_index + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_49__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_49__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    l_result: i64 = 0;
                    for {
                        l_BulletGDGameLayerList: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_49__uget_globals(this));
                        if jt(jb(jm_size_0(l_BulletGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BulletGDGameLayer: i64 = jm_get_1(l_BulletGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Bullet: i64 = jgetf_gdObject(l_BulletGDGameLayer);
                        l_BaseGDGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_49__uget_globals(this));
                        if jt(jb(jm_size_0(l_BaseGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BaseGDGameLayer25: i64 = jm_get_1(l_BaseGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Base25: i64 = jgetf_gdObject(l_BaseGDGameLayer25);
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_BaseGDGameLayer25), l_BaseGDGameLayer25, l_BulletGDGameLayer)) {
                            if jt(jm_isDestroyed_0(l_BaseGDGameLayer25)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_49__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_49__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(this), jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_49__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(l_gameLayerArray, 9, l_BulletGDGameLayer);
                            if jexc != 0 { break; }
                            jr_aset(l_gameLayerArray, 44, l_BaseGDGameLayer25);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_49__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_49__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_49__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_49__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_49__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_49__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_50 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_50 jouter gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_50 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_50__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_50__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_50__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_50__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_50__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_50__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_50__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id40"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_50__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_50, jsize_GD0SpecialAnimationConditionGDNodes_50);
    GD0SpecialAnimationConditionGDNodes_50__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_50__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_50__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_50__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_50__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_BulletGDGameLayer: i64 = jr_aget(l_gameLayerArray, 9);
                        if jexc != 0 { break; }
                        l_Bullet: i64 = jgetf_gdObject(l_BulletGDGameLayer);
                        if jt(jb(jm_getYP_0(l_BulletGDGameLayer) &lt; ji(0 - jm_Height_1(l_Bullet, 0)))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_50__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_50__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_50__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_50__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_50__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_50__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_51 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_51 jouter gdUtil gameGlobals gdExtensionGDNodes globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_51 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_51__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_51__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_51__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_51__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_51__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_51__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_51__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_51__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_51, jsize_GD0SpecialAnimationConditionGDNodes_51);
    GD0SpecialAnimationConditionGDNodes_51__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_51__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_51__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_51__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_51__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        l_BombGDGameLayer: i64 = jr_aget(l_gameLayerArray, 16);
                        if jexc != 0 { break; }
                        l_Bomb: i64 = jgetf_gdObject(l_BombGDGameLayer);
                        if jt(jb(jm_getYP_0(l_BombGDGameLayer) &gt; jm_SceneWindowHeight_0(GD0SpecialAnimationConditionGDNodes_51__uget_gdUtil(this)))) {
                            { return 1; }
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_51__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_51__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_51__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_51__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_51__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_51__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_52 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_52 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_52 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_52__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_52__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_52__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_52__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_52__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_52__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id42"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_52__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_52, jsize_GD0SpecialAnimationConditionGDNodes_52);
    GD0SpecialAnimationConditionGDNodes_52__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_52__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_52__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_52__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_52__uget_globals(this));
                    l_index2: i64 = 0;
                    for jt(jb(l_index2 &lt; jm_size_0(l_gdGameLayerList2))) {
                        l_initialSize2: i64 = jm_size_0(l_gdGameLayerList2);
                        if jexc != 0 { break; }
                        l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index2);
                        if jexc != 0 { break; }
                        l_index: i64 = 0;
                        for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                            l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                            if jexc != 0 { break; }
                            l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                            if jexc != 0 { break; }
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_52__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_52__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_52__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_52__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_52__uget_gameGlobals(this)), 1, l_gameLayer);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_52__uget_gameGlobals(this)), 16, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_52__uget_gameGlobals(this)), 44, l_gameLayer);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                l_index = ji(l_index - 1);
                            }
                            l_index = ji(l_index + 1);
                        }
                        if jexc != 0 { break; }
                        if jt(jb(l_initialSize2 &gt; jm_size_0(l_gdGameLayerList2))) {
                            l_index2 = ji(l_index2 - 1);
                        }
                        l_index2 = ji(l_index2 + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_52__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_52__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_52__uget_globals(this));
                    l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index3);
                    if jexc != 0 { return 0; }
                    l_index: i64 = 0;
                    for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                        l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                        if jexc != 0 { break; }
                        l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                        if jexc != 0 { break; }
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                            if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_52__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_52__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_52__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_52__uget_gameGlobals(this)), 0, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_52__uget_gameGlobals(this)), 1, l_gameLayer);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_52__uget_gameGlobals(this)), 16, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_52__uget_gameGlobals(this)), 44, l_gameLayer);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                            l_index = ji(l_index - 1);
                        }
                        l_index = ji(l_index + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_52__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_52__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    l_result: i64 = 0;
                    for {
                        l_BombGDGameLayerList: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_52__uget_globals(this));
                        if jt(jb(jm_size_0(l_BombGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BombGDGameLayer: i64 = jm_get_1(l_BombGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Bomb: i64 = jgetf_gdObject(l_BombGDGameLayer);
                        l_BaseGDGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD0SpecialAnimationConditionGDNodes_52__uget_globals(this));
                        if jt(jb(jm_size_0(l_BaseGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BaseGDGameLayer25: i64 = jm_get_1(l_BaseGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Base25: i64 = jgetf_gdObject(l_BaseGDGameLayer25);
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_BaseGDGameLayer25), l_BaseGDGameLayer25, l_BombGDGameLayer)) {
                            if jt(jm_isDestroyed_0(l_BaseGDGameLayer25)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_52__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_52__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(this), jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_52__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(l_gameLayerArray, 16, l_BombGDGameLayer);
                            if jexc != 0 { break; }
                            jr_aset(l_gameLayerArray, 44, l_BaseGDGameLayer25);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_52__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_52__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_52__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_52__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_52__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_52__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_53 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_53 jouter gameTickTimeDelayHelper gdUtil gameGlobals globals resources EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_53 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_53__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_53__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_53__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_53__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_53__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_53__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_53__uset_resources(this, GD0SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_53__uset_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id73"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_53__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=Timer parameters=,15,UFOTimer,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_53__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_53, jsize_GD0SpecialAnimationConditionGDNodes_53);
    GD0SpecialAnimationConditionGDNodes_53__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_53__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_53__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    jsetf_delay(jgetf_UFOTimerTimeDelayHelper(GD0SpecialAnimationConditionGDNodes_53__uget_globals(this)), (ji(1000 * 15)));
                    if jt(jm_isTime_1(jgetf_UFOTimerTimeDelayHelper(GD0SpecialAnimationConditionGDNodes_53__uget_globals(this)), jgetf_startTime(GD0SpecialAnimationConditionGDNodes_53__uget_gameTickTimeDelayHelper(this)))) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_53__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_53__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_53__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_53__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_53__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_53__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_53__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_53__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_54 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_54 jouter groupLayerManagerListener gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_54 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_54__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_54__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_54__uset_groupLayerManagerListener(this, GroupLayerManagerListener__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_54__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_54__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_54__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_54__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_54__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_54, jsize_GD0SpecialAnimationConditionGDNodes_54);
    GD0SpecialAnimationConditionGDNodes_54__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_54__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_54__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = jm_processC_0(this);
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_54__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_54__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_54__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_54__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_54__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_54__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_54__m_processC_0 :: proc(this: i64) -&gt; i64 {
                    l_size: i64 = jm_getGroupSize_1(GD0SpecialAnimationConditionGDNodes_54__uget_groupLayerManagerListener(this), jgetf_UFOGroupInterface(GD0SpecialAnimationConditionGDNodes_54__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if jt(jb(l_size &lt; 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_54__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_54__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_55 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_55 jouter CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_55 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_55__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_55__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_55__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id45"/><xsl:text> type=SoundStopped parameters=,5,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_55__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_55, jsize_GD0SpecialAnimationConditionGDNodes_55);
    GD0SpecialAnimationConditionGDNodes_55__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_55__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_55__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_55__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_55__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_55__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_55__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_55__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_55__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_55__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_55__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_56 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_56 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_56 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_56__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_56__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_56__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_56__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_56__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_56__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_56__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_56, jsize_GD0SpecialAnimationConditionGDNodes_56);
    GD0SpecialAnimationConditionGDNodes_56__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_56__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_56__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_UFOGDGameLayerList(GD0SpecialAnimationConditionGDNodes_56__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_56__uget_globals(this));
                    l_index2: i64 = 0;
                    for jt(jb(l_index2 &lt; jm_size_0(l_gdGameLayerList2))) {
                        l_initialSize2: i64 = jm_size_0(l_gdGameLayerList2);
                        if jexc != 0 { break; }
                        l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index2);
                        if jexc != 0 { break; }
                        l_index: i64 = 0;
                        for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                            l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                            if jexc != 0 { break; }
                            l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                            if jexc != 0 { break; }
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_56__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_56__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_56__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_56__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_56__uget_gameGlobals(this)), 1, l_gameLayer);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_56__uget_gameGlobals(this)), 15, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_56__uget_gameGlobals(this)), 34, l_gameLayer);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                l_index = ji(l_index - 1);
                            }
                            l_index = ji(l_index + 1);
                        }
                        if jexc != 0 { break; }
                        if jt(jb(l_initialSize2 &gt; jm_size_0(l_gdGameLayerList2))) {
                            l_index2 = ji(l_index2 - 1);
                        }
                        l_index2 = ji(l_index2 + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_56__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_UFOGDGameLayerList(GD0SpecialAnimationConditionGDNodes_56__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_56__uget_globals(this));
                    l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index3);
                    if jexc != 0 { return 0; }
                    l_index: i64 = 0;
                    for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                        l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                        if jexc != 0 { break; }
                        l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                        if jexc != 0 { break; }
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                            if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_56__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_56__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_56__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_56__uget_gameGlobals(this)), 0, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_56__uget_gameGlobals(this)), 1, l_gameLayer);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_56__uget_gameGlobals(this)), 15, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_56__uget_gameGlobals(this)), 34, l_gameLayer);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                            l_index = ji(l_index - 1);
                        }
                        l_index = ji(l_index + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_56__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_56__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    l_result: i64 = 0;
                    for {
                        l_BulletGDGameLayerList: i64 = jgetf_BulletGDGameLayerList(GD0SpecialAnimationConditionGDNodes_56__uget_globals(this));
                        if jt(jb(jm_size_0(l_BulletGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BulletGDGameLayer25: i64 = jm_get_1(l_BulletGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Bullet25: i64 = jgetf_gdObject(l_BulletGDGameLayer25);
                        l_UFOGDGameLayerList: i64 = jgetf_UFOGDGameLayerList(GD0SpecialAnimationConditionGDNodes_56__uget_globals(this));
                        if jt(jb(jm_size_0(l_UFOGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_UFOGDGameLayer: i64 = jm_get_1(l_UFOGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_UFO: i64 = jgetf_gdObject(l_UFOGDGameLayer);
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_BulletGDGameLayer25), l_BulletGDGameLayer25, l_UFOGDGameLayer)) {
                            if jt(jm_isDestroyed_0(l_BulletGDGameLayer25)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_56__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_56__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(this), jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_56__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(l_gameLayerArray, 15, l_UFOGDGameLayer);
                            if jexc != 0 { break; }
                            jr_aset(l_gameLayerArray, 34, l_BulletGDGameLayer25);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_56__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_56__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_56__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_56__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_56__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_56__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_57 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_57 jouter groupLayerManagerListener gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_57 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_57__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_57__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_57__uset_groupLayerManagerListener(this, GroupLayerManagerListener__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_57__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_57__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_57__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_57__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=NbObjet parameters=Enemy,=,0,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_57__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_57, jsize_GD0SpecialAnimationConditionGDNodes_57);
    GD0SpecialAnimationConditionGDNodes_57__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_57__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_57__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = jm_processC_0(this);
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_57__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_57__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_57__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_57__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_57__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_57__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_57__m_processC_0 :: proc(this: i64) -&gt; i64 {
                    l_size: i64 = jm_getGroupSize_1(GD0SpecialAnimationConditionGDNodes_57__uget_groupLayerManagerListener(this), jgetf_EnemyGroupInterface(GD0SpecialAnimationConditionGDNodes_57__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if jt(jb(l_size == 0)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_57__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_57__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_58 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_58 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_58 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_58__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_58__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_58__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_58__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_58__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_58__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id48"/><xsl:text> type=BuiltinCommonInstructions::Or parameters="));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_58__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_58, jsize_GD0SpecialAnimationConditionGDNodes_58);
    GD0SpecialAnimationConditionGDNodes_58__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_58__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_58__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))))) {
                        l_result = 1;
                    }
                    if jt(l_result) {
                        jm_processSub_0(this);
                        if jexc != 0 { return 0; }
                        { return l_result; }
                    }
                    if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))))) {
                        l_result = 1;
                    }
                    if jt(l_result) {
                        jm_processSub_0(this);
                        if jexc != 0 { return 0; }
                        { return l_result; }
                    }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_58__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                        jm_processMotionSub_2(this, l_motionGestureEvent, l_lastMotionGestureInput);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                        jm_processMotionSub_2(this, l_motionGestureEvent, l_lastMotionGestureInput);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_58__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))), l_gameLayerArray)) {
                        jm_processArraySub_1(this, l_gameLayerArray);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))), l_gameLayerArray)) {
                        jm_processArraySub_1(this, l_gameLayerArray);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_58__m_processSub_0 :: proc(this: i64) -&gt; i64 {
                    jm_process_0(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_58__m_processMotionSub_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_58__m_processArraySub_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    jm_processGD_1(jr_aget(jgetf_nodeArray(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0SpecialAnimationConditionGDNodes_58__uget_gameGlobals(this))), l_gameLayerArray);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_58__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_58__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_59 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_59 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_59 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_59__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_59__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_59__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_59__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_59__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_59__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_59__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_59, jsize_GD0SpecialAnimationConditionGDNodes_59);
    GD0SpecialAnimationConditionGDNodes_59__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_59__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_59__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this));
                    l_EnemySize3: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if true {
                        l_EnemyIndex3: i64 = 0;
                        jfirst_N170626 := true;
                        for {
                            if !jfirst_N170626 {
                                l_EnemyIndex3 = ji(l_EnemyIndex3 + 1);
                            }
                            jfirst_N170626 = false;
                            if !jt(jb(l_EnemyIndex3 &lt; l_EnemySize3)) { break; }
                        l_gdGameLayerList: i64 = (jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this)), l_EnemyIndex3));
                        if jexc != 0 { break; }
                        l_index2: i64 = 0;
                        for jt(jb(l_index2 &lt; jm_size_0(l_gdGameLayerList2))) {
                            l_initialSize2: i64 = jm_size_0(l_gdGameLayerList2);
                            if jexc != 0 { break; }
                            l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index2);
                            if jexc != 0 { break; }
                            l_index: i64 = 0;
                            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                                if jexc != 0 { break; }
                                l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                                if jexc != 0 { break; }
                                if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                    if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                        jm_putF_3(GD0SpecialAnimationConditionGDNodes_59__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_59__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_59__uget_commonStrings(this)));
                                        if jexc != 0 { break; }
                                        { return l_result; }
                                    }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_59__uget_gameGlobals(this)), 0, l_gameLayer2);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_59__uget_gameGlobals(this)), 1, l_gameLayer);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_59__uget_gameGlobals(this)), 7, l_gameLayer2);
                                    if jexc != 0 { break; }
                                    jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_59__uget_gameGlobals(this)), 25, l_gameLayer);
                                    if jexc != 0 { break; }
                                    l_result = 1;
                                }
                                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                    l_index = ji(l_index - 1);
                                }
                                l_index = ji(l_index + 1);
                            }
                            if jexc != 0 { break; }
                            if jt(jb(l_initialSize2 &gt; jm_size_0(l_gdGameLayerList2))) {
                                l_index2 = ji(l_index2 - 1);
                            }
                            l_index2 = ji(l_index2 + 1);
                        }
                        if jexc != 0 { break; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_59__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this));
                    l_EnemySize3: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this)));
                    if jexc != 0 { return 0; }
                    if true {
                        l_EnemyIndex3: i64 = 0;
                        jfirst_N171933 := true;
                        for {
                            if !jfirst_N171933 {
                                l_EnemyIndex3 = ji(l_EnemyIndex3 + 1);
                            }
                            jfirst_N171933 = false;
                            if !jt(jb(l_EnemyIndex3 &lt; l_EnemySize3)) { break; }
                        l_gdGameLayerList: i64 = (jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this)), l_EnemyIndex3));
                        if jexc != 0 { break; }
                        l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index3);
                        if jexc != 0 { break; }
                        l_index: i64 = 0;
                        for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                            l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                            if jexc != 0 { break; }
                            l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                            if jexc != 0 { break; }
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_59__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_59__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_59__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_59__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_59__uget_gameGlobals(this)), 1, l_gameLayer);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_59__uget_gameGlobals(this)), 7, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_59__uget_gameGlobals(this)), 25, l_gameLayer);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                l_index = ji(l_index - 1);
                            }
                            l_index = ji(l_index + 1);
                        }
                        if jexc != 0 { break; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_59__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_59__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    l_result: i64 = 0;
                    for {
                        l_ShipGDGameLayerList: i64 = jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this));
                        if jt(jb(jm_size_0(l_ShipGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_ShipGDGameLayer: i64 = jm_get_1(l_ShipGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Ship: i64 = jgetf_gdObject(l_ShipGDGameLayer);
                        l_sizeG25: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this)));
                        if jexc != 0 { break; }
                        if true {
                            l_indexG25: i64 = 0;
                            jfirst_N173404 := true;
                            for {
                                if !jfirst_N173404 {
                                    l_indexG25 = ji(l_indexG25 + 1);
                                }
                                jfirst_N173404 = false;
                                if !jt(jb(l_indexG25 &lt; l_sizeG25)) { break; }
                            l_EnemyGDGameLayerList25: i64 = jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD0SpecialAnimationConditionGDNodes_59__uget_globals(this)), l_indexG25);
                            if jexc != 0 { break; }
                            if jt(jb(jm_size_0(l_EnemyGDGameLayerList25) == 0)) {
                                { return 0; }
                            }
                            l_EnemyGDGameLayer25: i64 = jm_get_1(l_EnemyGDGameLayerList25, 0);
                            if jexc != 0 { break; }
                            l_Enemy25: i64 = jgetf_gdObject(l_EnemyGDGameLayer25);
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_EnemyGDGameLayer25), l_EnemyGDGameLayer25, l_ShipGDGameLayer)) {
                                if jt(jm_isDestroyed_0(l_EnemyGDGameLayer25)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_59__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_59__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(this), jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_59__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(l_gameLayerArray, 7, l_ShipGDGameLayer);
                                if jexc != 0 { break; }
                                jr_aset(l_gameLayerArray, 25, l_EnemyGDGameLayer25);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            }
                        }
                        if jexc != 0 { break; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_59__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_59__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_59__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_59__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_59__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_59__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD0SpecialAnimationConditionGDNodes_60 extends GDNode
// jfield GD0SpecialAnimationConditionGDNodes_60 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
// jouter GD0SpecialAnimationConditionGDNodes_60 GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes_60__clinit :: proc() -&gt; i64 { return 0; }
GD0SpecialAnimationConditionGDNodes_60__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationConditionGDNodes_60__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_60__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_60__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_60__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_60__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD0SpecialAnimationConditionGDNodes_60, jsize_GD0SpecialAnimationConditionGDNodes_60);
    GD0SpecialAnimationConditionGDNodes_60__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD0SpecialAnimationConditionGDNodes_60__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD0SpecialAnimationConditionGDNodes_60__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_60__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_60__uget_globals(this));
                    l_index2: i64 = 0;
                    for jt(jb(l_index2 &lt; jm_size_0(l_gdGameLayerList2))) {
                        l_initialSize2: i64 = jm_size_0(l_gdGameLayerList2);
                        if jexc != 0 { break; }
                        l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index2);
                        if jexc != 0 { break; }
                        l_index: i64 = 0;
                        for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                            l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                            if jexc != 0 { break; }
                            l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                            if jexc != 0 { break; }
                            if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                                if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                    jm_putF_3(GD0SpecialAnimationConditionGDNodes_60__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_60__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_60__uget_commonStrings(this)));
                                    if jexc != 0 { break; }
                                    { return l_result; }
                                }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_60__uget_gameGlobals(this)), 0, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_60__uget_gameGlobals(this)), 1, l_gameLayer);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_60__uget_gameGlobals(this)), 7, l_gameLayer2);
                                if jexc != 0 { break; }
                                jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_60__uget_gameGlobals(this)), 41, l_gameLayer);
                                if jexc != 0 { break; }
                                l_result = 1;
                            }
                            if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                                l_index = ji(l_index - 1);
                            }
                            l_index = ji(l_index + 1);
                        }
                        if jexc != 0 { break; }
                        if jt(jb(l_initialSize2 &gt; jm_size_0(l_gdGameLayerList2))) {
                            l_index2 = ji(l_index2 - 1);
                        }
                        l_index2 = ji(l_index2 + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_60__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    l_result: i64 = 0;
                    l_gdGameLayerList2: i64 = jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_60__uget_globals(this));
                    l_gdGameLayerList: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_60__uget_globals(this));
                    l_gameLayer2: i64 = jm_get_1(l_gdGameLayerList2, l_index3);
                    if jexc != 0 { return 0; }
                    l_index: i64 = 0;
                    for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                        l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                        if jexc != 0 { break; }
                        l_gameLayer: i64 = jm_get_1(l_gdGameLayerList, l_index);
                        if jexc != 0 { break; }
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_gameLayer2), l_gameLayer2, l_gameLayer)) {
                            if jt(jm_isDestroyed_0(l_gameLayer2)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_60__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_60__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(this), jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_60__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_60__uget_gameGlobals(this)), 0, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_60__uget_gameGlobals(this)), 1, l_gameLayer);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_60__uget_gameGlobals(this)), 7, l_gameLayer2);
                            if jexc != 0 { break; }
                            jr_aset(jgetf_tempGameLayerArray(GD0SpecialAnimationConditionGDNodes_60__uget_gameGlobals(this)), 41, l_gameLayer);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                            l_index = ji(l_index - 1);
                        }
                        l_index = ji(l_index + 1);
                    }
                    if jexc != 0 { return 0; }
                    GDNode__m_processStatsE_0(this);
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_60__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_60__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    l_result: i64 = 0;
                    for {
                        l_ShipGDGameLayerList: i64 = jgetf_ShipGDGameLayerList(GD0SpecialAnimationConditionGDNodes_60__uget_globals(this));
                        if jt(jb(jm_size_0(l_ShipGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_ShipGDGameLayer: i64 = jm_get_1(l_ShipGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Ship: i64 = jgetf_gdObject(l_ShipGDGameLayer);
                        l_BombGDGameLayerList: i64 = jgetf_BombGDGameLayerList(GD0SpecialAnimationConditionGDNodes_60__uget_globals(this));
                        if jt(jb(jm_size_0(l_BombGDGameLayerList) == 0)) {
                            { return 0; }
                        }
                        l_BombGDGameLayer25: i64 = jm_get_1(l_BombGDGameLayerList, 0);
                        if jexc != 0 { break; }
                        l_Bomb25: i64 = jgetf_gdObject(l_BombGDGameLayer25);
                        if jt(jm_isCollision_2(jm_getCollidableInferface_0(l_BombGDGameLayer25), l_BombGDGameLayer25, l_ShipGDGameLayer)) {
                            if jt(jm_isDestroyed_0(l_BombGDGameLayer25)) {
                                jm_putF_3(GD0SpecialAnimationConditionGDNodes_60__uget_logUtil(this), jr_concat(GD0SpecialAnimationConditionGDNodes_60__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(this), jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_60__uget_commonStrings(this)));
                                if jexc != 0 { break; }
                                { return l_result; }
                            }
                            jr_aset(l_gameLayerArray, 7, l_ShipGDGameLayer);
                            if jexc != 0 { break; }
                            jr_aset(l_gameLayerArray, 41, l_BombGDGameLayer25);
                            if jexc != 0 { break; }
                            l_result = 1;
                        }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD0SpecialAnimationConditionGDNodes_60__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD0SpecialAnimationConditionGDNodes_60__uget_commonStrings(this))), GD0SpecialAnimationConditionGDNodes_60__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(this)), this, jgetf_PROCESS(GD0SpecialAnimationConditionGDNodes_60__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return l_result; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_60__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationConditionGDNodes_60__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.input.GDRGameInputProcessor
// jimport org.allbinary.game.score.HighScore
// jimport org.allbinary.game.score.HighScores
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDCustomGameLayer
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDNodes
// jimport org.allbinary.game.layout.GDNodeUtil
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.BaseGDNodeStats
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.screen.DisplayPointScalar
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.layer.AllBinaryLayerManager
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.input.motion.button.TouchScreenFactory
// jimport org.allbinary.math.LayerDistanceUtil
// jimport org.allbinary.math.RectangleCollisionUtil
// jimport org.allbinary.thread.NullRunnable
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.physics.velocity.VelocityProperties
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.logic.system.os.GenericOperatingSystem
// jimport org.allbinary.logic.system.os.OperatingSystemFactory
// jimport org.allbinary.thread.ABRunnable
// jimport org.allbinary.game.layout.GDUtil

// jclass GD1SpecialAnimationConditionGDNodes extends SpecialAnimation
// jfield GD1SpecialAnimationConditionGDNodes nullUtil arrayUtil stringUtil EMPTY_STRING touchScreenFactory touchMotionGestureFactory rectangleCollisionUtil smallIntegerSingletonFactory groupLayerManagerListener gameGlobalsFactory gdNodes objectStrings gdNodeStatsFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
GD1SpecialAnimationConditionGDNodes__sinit: i64 = 0;
GD1SpecialAnimationConditionGDNodes__sv_instance: i64 = 0;
GD1SpecialAnimationConditionGDNodes__sget_instance :: proc() -&gt; i64 { GD1SpecialAnimationConditionGDNodes__clinit(); return GD1SpecialAnimationConditionGDNodes__sv_instance; }
GD1SpecialAnimationConditionGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1SpecialAnimationConditionGDNodes__clinit(); GD1SpecialAnimationConditionGDNodes__sv_instance = v; return v; }
GD1SpecialAnimationConditionGDNodes__clinit :: proc() -&gt; i64 {
    if GD1SpecialAnimationConditionGDNodes__sinit != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD1SpecialAnimationConditionGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1SpecialAnimationConditionGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationConditionGDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_EMPTY_STRING(this, jgetf_EMPTY_STRING(GD1SpecialAnimationConditionGDNodes__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_touchScreenFactory(this, TouchScreenFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_groupLayerManagerListener(this, GroupLayerManagerListener__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gdNodes(this, jm_getOrCreateInstance_1(GDNodeUtil__s_getInstance_0(), 1));
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_objectStrings(this, GDObjectStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_gdObjectsFactory(this, GD1GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_imageResources(this, GD1SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes__uset_resources(this, GD1SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationConditionGDNodes__clinit();
        if jt(jb(GD1SpecialAnimationConditionGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1SpecialAnimationConditionGDNodes__sset_instance(GD1SpecialAnimationConditionGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1SpecialAnimationConditionGDNodes__sget_instance(); }
    return 0;
}
GD1SpecialAnimationConditionGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD1SpecialAnimationConditionGDNodes__initFields(this);
        for {
            jm_putF_3(GD1SpecialAnimationConditionGDNodes__uget_logUtil(this), jgetf_START(GD1SpecialAnimationConditionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationConditionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD1LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>: i64 = GD1SpecialAnimationConditionGDNodes_1__new_2(this, </xsl:text><xsl:value-of select="$id0"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>: i64 = GD1SpecialAnimationConditionGDNodes_2__new_2(this, </xsl:text><xsl:value-of select="$id1"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>);
            if jexc != 0 { break; }
            l_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>: i64 = GD1SpecialAnimationConditionGDNodes_3__new_2(this, </xsl:text><xsl:value-of select="$id2"/><xsl:text>);
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD1SpecialAnimationConditionGDNodes__uget_gameGlobals(this)), l_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>);
            if jexc != 0 { break; }
            jm_putF_3(GD1SpecialAnimationConditionGDNodes__uget_logUtil(this), jgetf_END(GD1SpecialAnimationConditionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationConditionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD1SpecialAnimationConditionGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD1SpecialAnimationConditionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationConditionGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes__new_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationConditionGDNodes__clinit();
    this := jnew(jcid_GD1SpecialAnimationConditionGDNodes, jsize_GD1SpecialAnimationConditionGDNodes);
    GD1SpecialAnimationConditionGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

// jclass GD1SpecialAnimationConditionGDNodes_1 extends GDNode
// jfield GD1SpecialAnimationConditionGDNodes_1 jouter gameGlobalsFactory CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
// jouter GD1SpecialAnimationConditionGDNodes_1 GD1SpecialAnimationConditionGDNodes
GD1SpecialAnimationConditionGDNodes_1__clinit :: proc() -&gt; i64 { return 0; }
GD1SpecialAnimationConditionGDNodes_1__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationConditionGDNodes_1__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_1__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_1__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD1SpecialAnimationConditionGDNodes_1, jsize_GD1SpecialAnimationConditionGDNodes_1);
    GD1SpecialAnimationConditionGDNodes_1__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD1SpecialAnimationConditionGDNodes_1__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    if jt(jgetf_newCanvas(GD1SpecialAnimationConditionGDNodes_1__uget_gameGlobalsFactory(this))) {
                        jm_putF_3(GD1SpecialAnimationConditionGDNodes_1__uget_logUtil(this), GD1SpecialAnimationConditionGDNodes_1__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(this), this, jgetf_PROCESS(GD1SpecialAnimationConditionGDNodes_1__uget_commonStrings(this)));
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_1__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_1__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD1SpecialAnimationConditionGDNodes_1__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD1SpecialAnimationConditionGDNodes_1__uget_commonStrings(this))), GD1SpecialAnimationConditionGDNodes_1__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(this)), this, jgetf_PROCESS(GD1SpecialAnimationConditionGDNodes_1__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_1__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_1__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD1SpecialAnimationConditionGDNodes_2 extends GDNode
// jfield GD1SpecialAnimationConditionGDNodes_2 jouter touchMotionGestureFactory gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> released
// jouter GD1SpecialAnimationConditionGDNodes_2 GD1SpecialAnimationConditionGDNodes
GD1SpecialAnimationConditionGDNodes_2__clinit :: proc() -&gt; i64 { return 0; }
GD1SpecialAnimationConditionGDNodes_2__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationConditionGDNodes_2__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_2__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_2__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_2__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_2__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,"));
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_2__uset_released(this, 1);
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_2__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD1SpecialAnimationConditionGDNodes_2, jsize_GD1SpecialAnimationConditionGDNodes_2);
    GD1SpecialAnimationConditionGDNodes_2__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD1SpecialAnimationConditionGDNodes_2__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    jm_process_0(jr_aget(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes_2__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD1SpecialAnimationConditionGDNodes_2__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_2__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    if jt(jb(jm_getMotionGesture_0(l_motionGestureEvent) == jgetf_RELEASED(GD1SpecialAnimationConditionGDNodes_2__uget_touchMotionGestureFactory(this)))) {
                        GD1SpecialAnimationConditionGDNodes_2__uset_released(this, 1);
                        { return 0; }
                    }
                    if jt(jb(jm_getMotionGesture_0(l_motionGestureEvent) == jgetf_PRESSED(GD1SpecialAnimationConditionGDNodes_2__uget_touchMotionGestureFactory(this)))) {
                        GD1SpecialAnimationConditionGDNodes_2__uset_released(this, 0);
                    }
                    if jt(GD1SpecialAnimationConditionGDNodes_2__uget_released(this)) {
                        { return 0; }
                    }
                    jm_processMotion_2(jr_aget(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes_2__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD1SpecialAnimationConditionGDNodes_2__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_2__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
                    jm_processReleasedStats_0(this);
                    if jexc != 0 { return 0; }
                    jm_processReleased_0(jr_aget(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes_2__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD1SpecialAnimationConditionGDNodes_2__uget_gameGlobals(this))));
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_2__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD1SpecialAnimationConditionGDNodes_2__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD1SpecialAnimationConditionGDNodes_2__uget_commonStrings(this))), GD1SpecialAnimationConditionGDNodes_2__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(this)), this, jgetf_PROCESS(GD1SpecialAnimationConditionGDNodes_2__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_2__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_2__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD1SpecialAnimationConditionGDNodes_3 extends GDNode
// jfield GD1SpecialAnimationConditionGDNodes_3 jouter gdUtil gameGlobals globals CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
// jouter GD1SpecialAnimationConditionGDNodes_3 GD1SpecialAnimationConditionGDNodes
GD1SpecialAnimationConditionGDNodes_3__clinit :: proc() -&gt; i64 { return 0; }
GD1SpecialAnimationConditionGDNodes_3__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationConditionGDNodes_3__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_3__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_3__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_3__uset_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(this, jr_str("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,"));
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_3__new_2 :: proc(p_jouter: i64, a1: i64) -&gt; i64 {
    this := jnew(jcid_GD1SpecialAnimationConditionGDNodes_3, jsize_GD1SpecialAnimationConditionGDNodes_3);
    GD1SpecialAnimationConditionGDNodes_3__uset_jouter(this, p_jouter);
    GDNode__init_1(this, a1);
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_3__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD1SpecialAnimationConditionGDNodes_3__m_process_0 :: proc(this: i64) -&gt; i64 {
                    GDNode__m_processStats_0(this);
                    if jexc != 0 { return 0; }
                    jm_putF_3(GD1SpecialAnimationConditionGDNodes_3__uget_logUtil(this), GD1SpecialAnimationConditionGDNodes_3__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(this), this, jgetf_PROCESS(GD1SpecialAnimationConditionGDNodes_3__uget_commonStrings(this)));
                    if jexc != 0 { return 0; }
                    jr_aset(jgetf_anyKeyProcessorArray(GD1SpecialAnimationConditionGDNodes_3__uget_globals(this)), 0, GD1SpecialAnimationConditionGDNodes_4__new_1(this));
                    if jexc != 0 { return 0; }
                    jr_aset(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes_3__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD1SpecialAnimationConditionGDNodes_3__uget_gameGlobals(this)), GDNode__new_1(</xsl:text><xsl:value-of select="$id2"/><xsl:text>));
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_3__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
                    GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
                    if jexc != 0 { return 0; }
                    { jreturn: i64 = jm_process_0(this); if jexc != 0 { return 0; }; return jreturn; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_3__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
                    GDNode__m_processGDStats_1(this, l_gameLayerArray);
                    if jexc != 0 { return 0; }
                    for {
                        { jreturn: i64 = jm_process_0(this); if jexc != 0 { break; }; return jreturn; }
                        break;
                    }
                    if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
                        l_e: i64 = jexc;
                        jexc = 0;
                        jm_put_4(GD1SpecialAnimationConditionGDNodes_3__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD1SpecialAnimationConditionGDNodes_3__uget_commonStrings(this))), GD1SpecialAnimationConditionGDNodes_3__uget_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(this)), this, jgetf_PROCESS(GD1SpecialAnimationConditionGDNodes_3__uget_commonStrings(this)), l_e);
                        if jexc != 0 { return 0; }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_3__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
                    jm_processGDObject_3(this, l_gdObject, l_x, l_y);
                    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_3__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
                    jthrow(RuntimeException__new_0());
                    if jexc != 0 { return 0; }
    return 0;
}

// jclass GD1SpecialAnimationConditionGDNodes_4 extends GDRGameInputProcessor
// jfield GD1SpecialAnimationConditionGDNodes_4 jouter gdUtil gameGlobals globals
// jouter GD1SpecialAnimationConditionGDNodes_4 GD1SpecialAnimationConditionGDNodes_3
GD1SpecialAnimationConditionGDNodes_4__clinit :: proc() -&gt; i64 { return 0; }
GD1SpecialAnimationConditionGDNodes_4__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationConditionGDNodes_4__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_4__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_4__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_4__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GD1SpecialAnimationConditionGDNodes_4, jsize_GD1SpecialAnimationConditionGDNodes_4);
    GD1SpecialAnimationConditionGDNodes_4__uset_jouter(this, p_jouter);
    GDRGameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    GD1SpecialAnimationConditionGDNodes_4__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GD1SpecialAnimationConditionGDNodes_4__m_process_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_keyAsInteger: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_keyAsInteger: i64 = p_keyAsInteger;
                            jm_process_2(GD1SpecialAnimationConditionGDNodes_4__uget_releasedGameInputProcessor(this), l_allbinaryLayerManager, l_keyAsInteger);
                            if jexc != 0 { return 0; }
                            jm_process_0(jr_aget(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes_4__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD1SpecialAnimationConditionGDNodes_4__uget_gameGlobals(this))));
                            if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationConditionGDNodes_4__m_processReleased_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_keyAsInteger: i64) -&gt; i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_keyAsInteger: i64 = p_keyAsInteger;
                            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD1SpecialAnimationConditionGDNodes_4__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD1SpecialAnimationConditionGDNodes_4__uget_gameGlobals(this))));
                            if jexc != 0 { return 0; }
                            jm_processReleased_2(GD1SpecialAnimationConditionGDNodes_4__uget_releasedGameInputProcessor(this), l_allbinaryLayerManager, l_keyAsInteger);
                            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
