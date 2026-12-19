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
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[4]),2)) - 65536"/>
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
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

// jclass GD0SpecialAnimationOtherEventGDNodes extends SpecialAnimation
// jfield GD0SpecialAnimationOtherEventGDNodes stringUtil nullUtil arrayUtil gameTickDisplayInfoSingleton smallIntegerSingletonFactory objectStrings gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
GD0SpecialAnimationOtherEventGDNodes__sinit: i64 = 0;
GD0SpecialAnimationOtherEventGDNodes__sv_instance: i64 = 0;
GD0SpecialAnimationOtherEventGDNodes__sget_instance :: proc() -&gt; i64 { GD0SpecialAnimationOtherEventGDNodes__clinit(); return GD0SpecialAnimationOtherEventGDNodes__sv_instance; }
GD0SpecialAnimationOtherEventGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0SpecialAnimationOtherEventGDNodes__clinit(); GD0SpecialAnimationOtherEventGDNodes__sv_instance = v; return v; }
GD0SpecialAnimationOtherEventGDNodes__clinit :: proc() -&gt; i64 {
    if GD0SpecialAnimationOtherEventGDNodes__sinit != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD0SpecialAnimationOtherEventGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0SpecialAnimationOtherEventGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationOtherEventGDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_objectStrings(this, GDObjectStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_gdObjectsFactory(this, GD0GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_imageResources(this, GD0SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationOtherEventGDNodes__uset_resources(this, GD0SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationOtherEventGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationOtherEventGDNodes__clinit();
        if jt(jb(GD0SpecialAnimationOtherEventGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0SpecialAnimationOtherEventGDNodes__sset_instance(GD0SpecialAnimationOtherEventGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0SpecialAnimationOtherEventGDNodes__sget_instance(); }
    return 0;
}
GD0SpecialAnimationOtherEventGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD0SpecialAnimationOtherEventGDNodes__initFields(this);
        for {
            jm_putF_3(GD0SpecialAnimationOtherEventGDNodes__uget_logUtil(this), jgetf_START(GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD0LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jd(1.0);
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id3"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id4"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id5"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id6"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id7"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id8"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id9"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id10"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id11"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id12"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id13"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id14"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id15"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id16"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id17"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id18"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id19"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id20"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id21"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id22"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id23"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id24"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id25"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id26"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id27"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id28"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id29"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id30"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id31"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id32"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id33"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id34"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id35"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id36"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id37"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id38"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id39"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id40"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id41"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id42"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id43"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id44"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id45"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id46"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id47"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id48"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id49"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id50"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id51"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id52"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id53"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id54"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id55"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id56"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id57"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id58"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id59"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id60"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id61"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id62"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id63"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id64"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id65"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id66"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id67"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id68"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id69"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id70"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id71"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id72"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id73"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id74"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id75"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD0BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id76"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD0BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            jm_putF_3(GD0SpecialAnimationOtherEventGDNodes__uget_logUtil(this), jgetf_END(GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD0SpecialAnimationOtherEventGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationOtherEventGDNodes__new_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationOtherEventGDNodes__clinit();
    this := jnew(jcid_GD0SpecialAnimationOtherEventGDNodes, jsize_GD0SpecialAnimationOtherEventGDNodes);
    GD0SpecialAnimationOtherEventGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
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
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes
// jimport org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

// jclass GD1SpecialAnimationOtherEventGDNodes extends SpecialAnimation
// jfield GD1SpecialAnimationOtherEventGDNodes stringUtil nullUtil arrayUtil gameTickDisplayInfoSingleton smallIntegerSingletonFactory objectStrings gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
GD1SpecialAnimationOtherEventGDNodes__sinit: i64 = 0;
GD1SpecialAnimationOtherEventGDNodes__sv_instance: i64 = 0;
GD1SpecialAnimationOtherEventGDNodes__sget_instance :: proc() -&gt; i64 { GD1SpecialAnimationOtherEventGDNodes__clinit(); return GD1SpecialAnimationOtherEventGDNodes__sv_instance; }
GD1SpecialAnimationOtherEventGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1SpecialAnimationOtherEventGDNodes__clinit(); GD1SpecialAnimationOtherEventGDNodes__sv_instance = v; return v; }
GD1SpecialAnimationOtherEventGDNodes__clinit :: proc() -&gt; i64 {
    if GD1SpecialAnimationOtherEventGDNodes__sinit != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD1SpecialAnimationOtherEventGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1SpecialAnimationOtherEventGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationOtherEventGDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_objectStrings(this, GDObjectStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_gdObjectsFactory(this, GD1GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_imageResources(this, GD1SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationOtherEventGDNodes__uset_resources(this, GD1SpecialAnimationGDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationOtherEventGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationOtherEventGDNodes__clinit();
        if jt(jb(GD1SpecialAnimationOtherEventGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1SpecialAnimationOtherEventGDNodes__sset_instance(GD1SpecialAnimationOtherEventGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1SpecialAnimationOtherEventGDNodes__sget_instance(); }
    return 0;
}
GD1SpecialAnimationOtherEventGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD1SpecialAnimationOtherEventGDNodes__initFields(this);
        for {
            jm_putF_3(GD1SpecialAnimationOtherEventGDNodes__uget_logUtil(this), jgetf_START(GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD1LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD1BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id77"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>(GD1BuiltIn1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id78"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>(GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>(GD1BuiltIn0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            jm_putF_3(GD1SpecialAnimationOtherEventGDNodes__uget_logUtil(this), jgetf_END(GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD1SpecialAnimationOtherEventGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationOtherEventGDNodes__new_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationOtherEventGDNodes__clinit();
    this := jnew(jcid_GD1SpecialAnimationOtherEventGDNodes, jsize_GD1SpecialAnimationOtherEventGDNodes);
    GD1SpecialAnimationOtherEventGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
