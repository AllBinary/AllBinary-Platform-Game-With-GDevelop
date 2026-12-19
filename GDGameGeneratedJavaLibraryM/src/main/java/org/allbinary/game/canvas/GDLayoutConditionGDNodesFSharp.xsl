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
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,Enemy,
 *)

[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable EMPTY_STRING : string
    [&lt;DefaultValue(false)&gt;] val mutable touchScreenFactory : TouchScreenFactory
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable groupLayerManagerListener : GroupLayerManagerListener
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdNodes : GDNodes
    [&lt;DefaultValue(false)&gt;] val mutable objectStrings : GDObjectStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD0GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD0SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD0SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD0SpecialAnimationConditionGDNodes.jclinit(); GD0SpecialAnimationConditionGDNodes.jcell_instance) and set (jvalue: obj) = (GD0SpecialAnimationConditionGDNodes.jclinit(); GD0SpecialAnimationConditionGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD0SpecialAnimationConditionGDNodes.jclinitDone then
            GD0SpecialAnimationConditionGDNodes.jclinitDone &lt;- true
            GD0SpecialAnimationConditionGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD0SpecialAnimationConditionGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD0SpecialAnimationConditionGDNodes() : unit =
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.EMPTY_STRING &lt;- this.stringUtil.EMPTY_STRING
        this.touchScreenFactory &lt;- TouchScreenFactory.getInstance()
        this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
        this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.groupLayerManagerListener &lt;- GroupLayerManagerListener.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.gdNodes &lt;- GDNodeUtil.getInstance().getOrCreateInstance(0)
        this.objectStrings &lt;- GDObjectStrings.getInstance()
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD0GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD0SpecialAnimationImageResources.getInstance()
        this.resources &lt;- GD0SpecialAnimationGDResources.getInstance()
        ()
    
    static member getInstance() : GD0SpecialAnimationConditionGDNodes =
        if (JR.same(GD0SpecialAnimationConditionGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD0SpecialAnimationConditionGDNodes.instance &lt;- (new GD0SpecialAnimationConditionGDNodes())
        (box (GD0SpecialAnimationConditionGDNodes.instance) :?&gt; GD0SpecialAnimationConditionGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD0SpecialAnimationConditionGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable scale : float32 = GD0LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = 1.0f
            let mutable NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon1(this, </xsl:text><xsl:value-of select="$id0"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon2(this, </xsl:text><xsl:value-of select="$id1"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon3(this, </xsl:text><xsl:value-of select="$id2"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon4(this, </xsl:text><xsl:value-of select="$id3"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id3"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon5(this, </xsl:text><xsl:value-of select="$id4"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id4"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon6(this, </xsl:text><xsl:value-of select="$id5"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id5"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon7(this, </xsl:text><xsl:value-of select="$id6"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id6"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon8(this, </xsl:text><xsl:value-of select="$id7"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id7"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon9(this, </xsl:text><xsl:value-of select="$id8"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id8"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon10(this, </xsl:text><xsl:value-of select="$id9"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id9"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon11(this, </xsl:text><xsl:value-of select="$id10"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id10"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon12(this, </xsl:text><xsl:value-of select="$id11"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id11"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon13(this, </xsl:text><xsl:value-of select="$id12"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id12"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon14(this, </xsl:text><xsl:value-of select="$id13"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id13"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon15(this, </xsl:text><xsl:value-of select="$id14"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id14"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon16(this, </xsl:text><xsl:value-of select="$id15"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id15"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon17(this, </xsl:text><xsl:value-of select="$id16"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id16"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon18(this, </xsl:text><xsl:value-of select="$id17"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id17"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon19(this, </xsl:text><xsl:value-of select="$id18"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id18"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon20(this, </xsl:text><xsl:value-of select="$id19"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id19"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon21(this, </xsl:text><xsl:value-of select="$id20"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id20"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon22(this, </xsl:text><xsl:value-of select="$id21"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id21"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon23(this, </xsl:text><xsl:value-of select="$id22"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id22"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon24(this, </xsl:text><xsl:value-of select="$id23"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id23"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon25(this, </xsl:text><xsl:value-of select="$id24"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id24"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon26(this, </xsl:text><xsl:value-of select="$id25"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id25"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
            ignore (this.gdNodes.runnableList.add(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>]))
            let mutable NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon28(this, </xsl:text><xsl:value-of select="$id26"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id26"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon29(this, </xsl:text><xsl:value-of select="$id27"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id27"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
            ignore (this.gdNodes.runnableList.add(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>]))
            let mutable NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon31(this, </xsl:text><xsl:value-of select="$id28"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id28"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon32(this, </xsl:text><xsl:value-of select="$id29"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id29"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
            ignore (this.gdNodes.runnableList.add(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>]))
            let mutable NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon34(this, </xsl:text><xsl:value-of select="$id30"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id30"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon35(this, </xsl:text><xsl:value-of select="$id31"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id31"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon38(this, </xsl:text><xsl:value-of select="$id32"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id32"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon39(this, </xsl:text><xsl:value-of select="$id33"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id33"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon42(this, </xsl:text><xsl:value-of select="$id34"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id34"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon43(this, </xsl:text><xsl:value-of select="$id35"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id35"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon46(this, </xsl:text><xsl:value-of select="$id36"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id36"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon47(this, </xsl:text><xsl:value-of select="$id37"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id37"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon48(this, </xsl:text><xsl:value-of select="$id38"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id38"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon49(this, </xsl:text><xsl:value-of select="$id39"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id39"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon50(this, </xsl:text><xsl:value-of select="$id40"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id40"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon51(this, </xsl:text><xsl:value-of select="$id41"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id41"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon52(this, </xsl:text><xsl:value-of select="$id42"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id42"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon53(this, </xsl:text><xsl:value-of select="$id43"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id43"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon54(this, </xsl:text><xsl:value-of select="$id44"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id44"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon55(this, </xsl:text><xsl:value-of select="$id45"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id45"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon56(this, </xsl:text><xsl:value-of select="$id46"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id46"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon57(this, </xsl:text><xsl:value-of select="$id47"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id47"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon58(this, </xsl:text><xsl:value-of select="$id48"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id48"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon59(this, </xsl:text><xsl:value-of select="$id49"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id49"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> : GDNode = (new GD0SpecialAnimationConditionGDNodes_jAnon60(this, </xsl:text><xsl:value-of select="$id50"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id50"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon1 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.gameGlobalsFactory.newCanvas then
            this.logUtil.putF(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, this, this.commonStrings.PROCESS)
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon2 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.invader1Count &lt; 9 then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            if this.globals.invader1Count &lt; 9 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon3 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.invader1Count &lt; 9 then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            if this.globals.invader1Count &lt; 9 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon4 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,"
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = false
        if this.gameGlobals.controlsTimeoutTime = (-1L) then
            result &lt;- true
        else
            ()
        base.processStatsE()
        result
    override this.processIndex(index: int) : bool =
        base.processIndexStats(index)
        this.process_()
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon5 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = false
        if this.gameGlobals.controlsTimeoutTime &lt; (this.gameTickTimeDelayHelper.startTime - int64 (3000L)) then
            result &lt;- true
        else
            ()
        base.processStatsE()
        result
    override this.processIndex(index: int) : bool =
        base.processIndexStats(index)
        this.process_()
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon6 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD0SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> : string
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.resources &lt;- GD0SpecialAnimationGDResources.getInstance()
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> &lt;- "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id51"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable="
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        this.globals.InvaderTimerTimeDelayHelper.delay &lt;- int (((1000 * this.gdUtil.Variable(this.globals.delayNominator)) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator)))
        if this.globals.InvaderTimerTimeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime) then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon7 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].process_()) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].process_()) then
            result &lt;- false
        if result then
            this.processSub()
        result
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) then
            result &lt;- false
        if result then
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
        result
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        base.processGDStats(gameLayerArray)
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].processGD(gameLayerArray)) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].processGD(gameLayerArray)) then
            result &lt;- false
        if result then
            this.processArraySub(gameLayerArray)
        result
    override this.processSub() : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processCreate())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].process_())
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd()
        ()
    override this.processMotionSub(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processCreate())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd()
        ()
    override this.processArraySub(gameLayerArray: GDGameLayer[]) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray))
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].processGD(gameLayerArray))
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd()
        ()
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon8 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX) then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable Invader1GDGameLayer : GDGameLayer = gameLayerArray.[4]
            let mutable Invader1 : Invader1 = (box (Invader1GDGameLayer.gdObject) :?&gt; Invader1)
            if this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX) then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon9 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency) then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable Invader1GDGameLayer : GDGameLayer = gameLayerArray.[4]
            let mutable Invader1 : Invader1 = (box (Invader1GDGameLayer.gdObject) :?&gt; Invader1)
            if this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency) then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon10 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].process_()) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].process_()) then
            result &lt;- false
        if result then
            this.processSub()
        result
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) then
            result &lt;- false
        if result then
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
        result
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        base.processGDStats(gameLayerArray)
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].processGD(gameLayerArray)) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].processGD(gameLayerArray)) then
            result &lt;- false
        if result then
            this.processArraySub(gameLayerArray)
        result
    override this.processSub() : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processCreate())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].process_())
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd()
        ()
    override this.processMotionSub(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processCreate())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd()
        ()
    override this.processArraySub(gameLayerArray: GDGameLayer[]) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray))
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].processGD(gameLayerArray))
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd()
        ()
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon11 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id10"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX) then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable Invader2GDGameLayer : GDGameLayer = gameLayerArray.[5]
            let mutable Invader2 : Invader2 = (box (Invader2GDGameLayer.gdObject) :?&gt; Invader2)
            if this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX) then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon12 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id11"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency) then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable Invader2GDGameLayer : GDGameLayer = gameLayerArray.[5]
            let mutable Invader2 : Invader2 = (box (Invader2GDGameLayer.gdObject) :?&gt; Invader2)
            if this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency) then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon13 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].process_()) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].process_()) then
            result &lt;- false
        if result then
            this.processSub()
        result
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) then
            result &lt;- false
        if result then
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
        result
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        base.processGDStats(gameLayerArray)
        let mutable result : bool = true
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].processGD(gameLayerArray)) then
            result &lt;- false
        if not (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].processGD(gameLayerArray)) then
            result &lt;- false
        if result then
            this.processArraySub(gameLayerArray)
        result
    override this.processSub() : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processCreate())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].process_())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].process_())
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd()
        ()
    override this.processMotionSub(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processCreate())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd()
        ()
    override this.processArraySub(gameLayerArray: GDGameLayer[]) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray))
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].processGD(gameLayerArray))
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].processGD(gameLayerArray))
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd()
        ()
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon14 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX) then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable Invader3GDGameLayer : GDGameLayer = gameLayerArray.[6]
            let mutable Invader3 : Invader3 = (box (Invader3GDGameLayer.gdObject) :?&gt; Invader3)
            if this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX) then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon15 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency) then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable Invader3GDGameLayer : GDGameLayer = gameLayerArray.[6]
            let mutable Invader3 : Invader3 = (box (Invader3GDGameLayer.gdObject) :?&gt; Invader3)
            if this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency) then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon16 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id15"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,"
            ()
    override this.process_() : bool =
        base.processStats()
        base.processStatsE()
        false
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable EnemyGDGameLayer : GDGameLayer = gameLayerArray.[0]
            let mutable Enemy : Enemy = (box (EnemyGDGameLayer.gdObject) :?&gt; Enemy)
            if EnemyGDGameLayer.getXP() &lt; 60 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon17 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id16"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if float (float (this.globals.delayNominator)) &gt; 0.1 then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable EnemyGDGameLayer : GDGameLayer = gameLayerArray.[0]
            let mutable Enemy : Enemy = (box (EnemyGDGameLayer.gdObject) :?&gt; Enemy)
            if float (float (this.globals.delayNominator)) &gt; 0.1 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon18 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"
            ()
    override this.process_() : bool =
        base.processStats()
        base.processStatsE()
        false
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable EnemyGDGameLayer : GDGameLayer = gameLayerArray.[0]
            let mutable Enemy : Enemy = (box (EnemyGDGameLayer.gdObject) :?&gt; Enemy)
            if EnemyGDGameLayer.getXP() &gt; this.gdUtil.SceneWindowWidth() then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon19 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable EnemySize2 : int = this.globals.EnemyGDGameLayerListOfList.size()
        let mutable EnemyIndex2 : int = 0
        while jflow = 0 &amp;&amp; (EnemyIndex2 &lt; EnemySize2) do
            let mutable gdGameLayerList2 : BasicArrayList = ((box (this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex2)) :?&gt; BasicArrayList))
            let mutable gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
            let mutable index2 : int = 0
            while jflow = 0 &amp;&amp; (index2 &lt; gdGameLayerList2.size()) do
                let mutable initialSize2 : int = gdGameLayerList2.size()
                let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index2)) :?&gt; GDGameLayer)
                let mutable index : int = 0
                while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                    let mutable initialSize : int = gdGameLayerList.size()
                    let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                    if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                        if gameLayer2.isDestroyed() then
                            this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                            jret &lt;- result
                            jflow &lt;- 1
                        if jflow = 0 then
                            this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                            this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                            this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                            this.gameGlobals.tempGameLayerArray.[44] &lt;- gameLayer
                            result &lt;- true
                    if jflow = 0 then
                        if initialSize &gt; gdGameLayerList.size() then
                            index &lt;- index - 1
                        index &lt;- index + 1
                    if jflow = 200003 then jflow &lt;- 0
                if jflow = 100003 then jflow &lt;- 0
                if jflow = 0 then
                    if initialSize2 &gt; gdGameLayerList2.size() then
                        index2 &lt;- index2 - 1
                    index2 &lt;- index2 + 1
                if jflow = 200002 then jflow &lt;- 0
            if jflow = 100002 then jflow &lt;- 0
            if jflow = 200001 then jflow &lt;- 0
            if jflow = 0 then EnemyIndex2 &lt;- EnemyIndex2 + 1
        if jflow = 100001 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processIndex(index3: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable EnemySize2 : int = this.globals.EnemyGDGameLayerListOfList.size()
        let mutable EnemyIndex2 : int = 0
        while jflow = 0 &amp;&amp; (EnemyIndex2 &lt; EnemySize2) do
            let mutable gdGameLayerList2 : BasicArrayList = ((box (this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex2)) :?&gt; BasicArrayList))
            let mutable gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
            let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index3)) :?&gt; GDGameLayer)
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                let mutable initialSize : int = gdGameLayerList.size()
                let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                    if gameLayer2.isDestroyed() then
                        this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                        jret &lt;- result
                        jflow &lt;- 1
                    if jflow = 0 then
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[44] &lt;- gameLayer
                        result &lt;- true
                if jflow = 0 then
                    if initialSize &gt; gdGameLayerList.size() then
                        index &lt;- index - 1
                    index &lt;- index + 1
                if jflow = 200005 then jflow &lt;- 0
            if jflow = 100005 then jflow &lt;- 0
            if jflow = 200004 then jflow &lt;- 0
            if jflow = 0 then EnemyIndex2 &lt;- EnemyIndex2 + 1
        if jflow = 100004 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable result : bool = false
        try
            let mutable BaseGDGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
            if BaseGDGameLayerList.size() = 0 then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                let mutable BaseGDGameLayer25 : GDGameLayer = (box (BaseGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                let mutable Base25 : Base = (box (BaseGDGameLayer25.gdObject) :?&gt; Base)
                let mutable sizeG : int = this.globals.EnemyGDGameLayerListOfList.size()
                let mutable indexG : int = 0
                while jflow = 0 &amp;&amp; (indexG &lt; sizeG) do
                    let mutable EnemyGDGameLayerList : BasicArrayList = (box (this.globals.EnemyGDGameLayerListOfList.get(indexG)) :?&gt; BasicArrayList)
                    if EnemyGDGameLayerList.size() = 0 then
                        jret &lt;- false
                        jflow &lt;- 1
                    if jflow = 0 then
                        let mutable EnemyGDGameLayer : GDGameLayer = (box (EnemyGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                        let mutable Enemy : Enemy = (box (EnemyGDGameLayer.gdObject) :?&gt; Enemy)
                        if BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, EnemyGDGameLayer) then
                            if BaseGDGameLayer25.isDestroyed() then
                                this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + JR.nn(" GD Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                                jret &lt;- result
                                jflow &lt;- 1
                            if jflow = 0 then
                                gameLayerArray.[0] &lt;- EnemyGDGameLayer
                                gameLayerArray.[44] &lt;- BaseGDGameLayer25
                                result &lt;- true
                    if jflow = 200006 then jflow &lt;- 0
                    if jflow = 0 then indexG &lt;- indexG + 1
                if jflow = 100006 then jflow &lt;- 0
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon20 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.enemyCount &lt; 3 then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            if this.globals.enemyCount &lt; 3 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon21 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id20"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.enemyCount &lt; 7 then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            if this.globals.enemyCount &lt; 7 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon22 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id21"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.enemyCount &lt; 12 then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            if this.globals.enemyCount &lt; 12 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon23 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id22"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.enemyCount &lt; 18 then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            if this.globals.enemyCount &lt; 18 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon24 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: "
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.globals.enemyCount &lt; 23 then
            base.processStatsE()
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            if this.globals.enemyCount &lt; 23 then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon25 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> : string
    [&lt;DefaultValue(false)&gt;] val mutable released : bool
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=SourisBouton parameters=,Left,"
            this.released &lt;- true
            ()
    override this.process_() : bool =
        base.processStats()
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].process_())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].process_())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].process_())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].process_())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].process_())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].process_())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].process_())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].process_())
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processMotionStats(motionGestureEvent)
        if (JR.same(motionGestureEvent.getMotionGesture(), this.touchMotionGestureFactory.RELEASED)) then
            this.released &lt;- true
            jret &lt;- false
            jflow &lt;- 1
        if jflow = 0 then
            if (JR.same(motionGestureEvent.getMotionGesture(), this.touchMotionGestureFactory.PRESSED)) then
                this.released &lt;- false
            if this.released then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                jret &lt;- true
                jflow &lt;- 1
        jret
    override this.processReleased() : bool =
        this.processReleasedStats()
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].processReleased())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].processReleased())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].processReleased())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].processReleased())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].processReleased())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].processReleased())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].processReleased())
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].processReleased())
        true
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon26 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> : string
    [&lt;DefaultValue(false)&gt;] val mutable runnable : Runnable
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
            this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,"
            this.runnable &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon27(this))
            ()
    override this.process_() : bool =
        base.processStats()
        this.currentRunnable &lt;- this.runnable
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processMotionStats(motionGestureEvent)
        let mutable size : int = this.globals.LeftGDGameLayerList.size()
        let mutable gameLayer : GDGameLayer = null
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            gameLayer &lt;- (box (this.globals.LeftGDGameLayerList.get(index)) :?&gt; GDGameLayer)
            let mutable point : GPoint = motionGestureEvent.getCurrentPoint()
            if this.rectangleCollisionUtil.isInside(gameLayer.getXP(), (gameLayer.getYP() - 2), gameLayer.getX2(), (gameLayer.getY2() + 2), point.getX(), point.getY()) then
                if (JR.same(lastMotionGestureInput, this.touchMotionGestureFactory.PRESSED)) then
                    jret &lt;- this.process_()
                    jflow &lt;- 1
                elif (JR.same(lastMotionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                    ignore (this.processReleased())
            else
                ignore (this.processReleased())
            if jflow = 200007 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100007 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processReleased() : bool =
        base.processReleasedStats()
        if not (JR.same(this.currentRunnable, NullRunnable.getInstance())) then
            this.currentRunnable &lt;- NullRunnable.getInstance()
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>].processReleased())
        else
            ()
        true
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon27 =
    inherit ABRunnable
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon26
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon26) as this =
        { inherit ABRunnable() }
        then
            this.jouter &lt;- jouter
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.logUtil &lt;- LogUtil.getInstance()
            this.commonStrings &lt;- CommonStrings.getInstance()
            this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            ()
    override this.run() : unit =
        try
            this.gdNodeStatsFactory.push(0, </xsl:text><xsl:value-of select="$id25"/><xsl:text>)
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>].process_())
            this.gdNodeStatsFactory.push(1, </xsl:text><xsl:value-of select="$id25"/><xsl:text>)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("Runnable")), this, this.commonStrings.RUN, e)
            | _ -&gt; reraise ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon28 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable size : int = this.globals.ShipGDGameLayerList.size()
        let mutable ShipGDGameLayer : GDGameLayer = null
        let mutable Ship : GDObject = null
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            ShipGDGameLayer &lt;- (box (this.globals.ShipGDGameLayerList.get(index)) :?&gt; GDGameLayer)
            Ship &lt;- ShipGDGameLayer.gdObject
            if ShipGDGameLayer.getXP() &gt; 50 then
                jret &lt;- true
                jflow &lt;- 1
            if jflow = 200008 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100008 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        base.processGDStats(gameLayerArray)
        try
            if true then
                raise ((new JRuntimeException()))
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        false
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon29 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> : string
    [&lt;DefaultValue(false)&gt;] val mutable runnable : Runnable
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
            this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,"
            this.runnable &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon30(this))
            ()
    override this.process_() : bool =
        base.processStats()
        this.currentRunnable &lt;- this.runnable
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processMotionStats(motionGestureEvent)
        let mutable size : int = this.globals.RightGDGameLayerList.size()
        let mutable gameLayer : GDGameLayer = null
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            gameLayer &lt;- (box (this.globals.RightGDGameLayerList.get(index)) :?&gt; GDGameLayer)
            let mutable point : GPoint = motionGestureEvent.getCurrentPoint()
            if this.rectangleCollisionUtil.isInside(gameLayer.getXP(), (gameLayer.getYP() - 2), gameLayer.getX2(), (gameLayer.getY2() + 2), point.getX(), point.getY()) then
                if (JR.same(lastMotionGestureInput, this.touchMotionGestureFactory.PRESSED)) then
                    jret &lt;- this.process_()
                    jflow &lt;- 1
                elif (JR.same(lastMotionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                    ignore (this.processReleased())
            else
                ignore (this.processReleased())
            if jflow = 200009 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100009 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processReleased() : bool =
        base.processReleasedStats()
        if not (JR.same(this.currentRunnable, NullRunnable.getInstance())) then
            this.currentRunnable &lt;- NullRunnable.getInstance()
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>].processReleased())
        else
            ()
        true
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon30 =
    inherit ABRunnable
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon29
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon29) as this =
        { inherit ABRunnable() }
        then
            this.jouter &lt;- jouter
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.logUtil &lt;- LogUtil.getInstance()
            this.commonStrings &lt;- CommonStrings.getInstance()
            this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            ()
    override this.run() : unit =
        try
            this.gdNodeStatsFactory.push(0, </xsl:text><xsl:value-of select="$id27"/><xsl:text>)
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>].process_())
            this.gdNodeStatsFactory.push(1, </xsl:text><xsl:value-of select="$id27"/><xsl:text>)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("Runnable")), this, this.commonStrings.RUN, e)
            | _ -&gt; reraise ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon31 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable size : int = this.globals.ShipGDGameLayerList.size()
        let mutable ShipGDGameLayer : GDGameLayer = null
        let mutable Ship : GDObject = null
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            ShipGDGameLayer &lt;- (box (this.globals.ShipGDGameLayerList.get(index)) :?&gt; GDGameLayer)
            Ship &lt;- ShipGDGameLayer.gdObject
            if ShipGDGameLayer.getXP() &lt; this.gdUtil.SceneWindowWidth() then
                jret &lt;- true
                jflow &lt;- 1
            if jflow = 200010 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100010 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        base.processGDStats(gameLayerArray)
        try
            if true then
                raise ((new JRuntimeException()))
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        false
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon32 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> : string
    [&lt;DefaultValue(false)&gt;] val mutable runnable : Runnable
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
            this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,"
            this.runnable &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon33(this))
            ()
    override this.process_() : bool =
        base.processStats()
        this.currentRunnable &lt;- this.runnable
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processMotionStats(motionGestureEvent)
        let mutable size : int = this.globals.FireGDGameLayerList.size()
        let mutable gameLayer : GDGameLayer = null
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            gameLayer &lt;- (box (this.globals.FireGDGameLayerList.get(index)) :?&gt; GDGameLayer)
            let mutable point : GPoint = motionGestureEvent.getCurrentPoint()
            if this.rectangleCollisionUtil.isInside(gameLayer.getXP(), (gameLayer.getYP() - 2), gameLayer.getX2(), (gameLayer.getY2() + 2), point.getX(), point.getY()) then
                if (JR.same(lastMotionGestureInput, this.touchMotionGestureFactory.PRESSED)) then
                    jret &lt;- this.process_()
                    jflow &lt;- 1
                elif (JR.same(lastMotionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                    ignore (this.processReleased())
            else
                ignore (this.processReleased())
            if jflow = 200011 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100011 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processReleased() : bool =
        base.processReleasedStats()
        if not (JR.same(this.currentRunnable, NullRunnable.getInstance())) then
            this.currentRunnable &lt;- NullRunnable.getInstance()
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>].processReleased())
        else
            ()
        true
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon33 =
    inherit ABRunnable
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon32
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon32) as this =
        { inherit ABRunnable() }
        then
            this.jouter &lt;- jouter
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.logUtil &lt;- LogUtil.getInstance()
            this.commonStrings &lt;- CommonStrings.getInstance()
            this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            ()
    override this.run() : unit =
        try
            this.gdNodeStatsFactory.push(0, </xsl:text><xsl:value-of select="$id29"/><xsl:text>)
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>].process_())
            this.gdNodeStatsFactory.push(1, </xsl:text><xsl:value-of select="$id29"/><xsl:text>)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("Runnable")), this, this.commonStrings.RUN, e)
            | _ -&gt; reraise ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon34 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable groupLayerManagerListener : GroupLayerManagerListener
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.groupLayerManagerListener &lt;- GroupLayerManagerListener.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = this.processC()
        base.processStatsE()
        result
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processC() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.groupLayerManagerListener.getGroupSize(this.globals.BulletGroupInterface)
        if size &lt; 1 then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon35 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"
            ()
    override this.process_() : bool =
        base.processStats()
        this.logUtil.putF(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>, this, this.commonStrings.PROCESS)
        this.globals.inputProcessorArray.[Canvas.LEFT] &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon36(this))
        let mutable size : int = InputFactory.getInstance().MAX
        let mutable index : int = 0
        while index &lt; size do
            if index &lt;&gt; Canvas.LEFT then
                this.globals.unmappedInputProcessorArray.[index] &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon37(this))
            index &lt;- index + 1
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] &lt;- (new GDNode(</xsl:text><xsl:value-of select="$id31"/><xsl:text>))
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon36 =
    inherit GDRGameInputProcessor
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon35
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable hasPressed : bool
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon35) as this =
        { inherit GDRGameInputProcessor() }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.hasPressed &lt;- false
            ()
    override this.processEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>].process_())
        ()
    override this.processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>].processReleased())
        this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
        ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon37 =
    inherit GameInputProcessor
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon35
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable hasPressed : bool
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon35) as this =
        { inherit GameInputProcessor() }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.hasPressed &lt;- false
            ()
    override this.processEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ()
    override this.processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ()
    override this.process_(allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: Integer) : unit =
        ()
    override this.processReleased(allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: Integer) : unit =
        ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon38 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable size : int = this.globals.ShipGDGameLayerList.size()
        let mutable ShipGDGameLayer : GDGameLayer = null
        let mutable Ship : GDObject = null
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            ShipGDGameLayer &lt;- (box (this.globals.ShipGDGameLayerList.get(index)) :?&gt; GDGameLayer)
            Ship &lt;- ShipGDGameLayer.gdObject
            if ShipGDGameLayer.getXP() &gt; 50 then
                jret &lt;- true
                jflow &lt;- 1
            if jflow = 200013 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100013 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        base.processGDStats(gameLayerArray)
        try
            if true then
                raise ((new JRuntimeException()))
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        false
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon39 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id33"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"
            ()
    override this.process_() : bool =
        base.processStats()
        this.logUtil.putF(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>, this, this.commonStrings.PROCESS)
        this.globals.inputProcessorArray.[Canvas.RIGHT] &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon40(this))
        let mutable size : int = InputFactory.getInstance().MAX
        let mutable index : int = 0
        while index &lt; size do
            if index &lt;&gt; Canvas.RIGHT then
                this.globals.unmappedInputProcessorArray.[index] &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon41(this))
            index &lt;- index + 1
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] &lt;- (new GDNode(</xsl:text><xsl:value-of select="$id33"/><xsl:text>))
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon40 =
    inherit GDRGameInputProcessor
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon39
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable hasPressed : bool
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon39) as this =
        { inherit GDRGameInputProcessor() }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.hasPressed &lt;- false
            ()
    override this.processEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>].process_())
        ()
    override this.processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>].processReleased())
        this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
        ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon41 =
    inherit GameInputProcessor
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon39
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable hasPressed : bool
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon39) as this =
        { inherit GameInputProcessor() }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.hasPressed &lt;- false
            ()
    override this.processEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ()
    override this.processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ()
    override this.process_(allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: Integer) : unit =
        ()
    override this.processReleased(allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: Integer) : unit =
        ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon42 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id34"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable size : int = this.globals.ShipGDGameLayerList.size()
        let mutable ShipGDGameLayer : GDGameLayer = null
        let mutable Ship : GDObject = null
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            ShipGDGameLayer &lt;- (box (this.globals.ShipGDGameLayerList.get(index)) :?&gt; GDGameLayer)
            Ship &lt;- ShipGDGameLayer.gdObject
            if ShipGDGameLayer.getXP() &lt; (this.gdUtil.SceneWindowWidth() - 50) then
                jret &lt;- true
                jflow &lt;- 1
            if jflow = 200015 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100015 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        base.processGDStats(gameLayerArray)
        try
            if true then
                raise ((new JRuntimeException()))
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        false
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon43 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id35"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"
            ()
    override this.process_() : bool =
        base.processStats()
        this.logUtil.putF(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>, this, this.commonStrings.PROCESS)
        this.globals.inputProcessorArray.[Canvas.KEY_NUM0] &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon44(this))
        let mutable size : int = InputFactory.getInstance().MAX
        let mutable index : int = 0
        while index &lt; size do
            if index &lt;&gt; Canvas.KEY_NUM0 then
                this.globals.unmappedInputProcessorArray.[index] &lt;- (new GD0SpecialAnimationConditionGDNodes_jAnon45(this))
            index &lt;- index + 1
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] &lt;- (new GDNode(</xsl:text><xsl:value-of select="$id35"/><xsl:text>))
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon44 =
    inherit GDRGameInputProcessor
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon43
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable hasPressed : bool
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon43) as this =
        { inherit GDRGameInputProcessor() }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.hasPressed &lt;- false
            ()
    override this.processEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>].process_())
        ()
    override this.processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>].processReleased())
        this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
        ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon45 =
    inherit GameInputProcessor
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes_jAnon43
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable hasPressed : bool
    new (jouter: GD0SpecialAnimationConditionGDNodes_jAnon43) as this =
        { inherit GameInputProcessor() }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.hasPressed &lt;- false
            ()
    override this.processEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ()
    override this.processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ()
    override this.process_(allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: Integer) : unit =
        ()
    override this.processReleased(allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: Integer) : unit =
        ()


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon46 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable groupLayerManagerListener : GroupLayerManagerListener
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.groupLayerManagerListener &lt;- GroupLayerManagerListener.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id36"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = this.processC()
        base.processStatsE()
        result
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processC() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.groupLayerManagerListener.getGroupSize(this.globals.BulletGroupInterface)
        if size &lt; 1 then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon47 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id37"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList
        let mutable EnemySize3 : int = this.globals.EnemyGDGameLayerListOfList.size()
        let mutable EnemyIndex3 : int = 0
        while jflow = 0 &amp;&amp; (EnemyIndex3 &lt; EnemySize3) do
            let mutable gdGameLayerList : BasicArrayList = ((box (this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3)) :?&gt; BasicArrayList))
            let mutable index2 : int = 0
            while jflow = 0 &amp;&amp; (index2 &lt; gdGameLayerList2.size()) do
                let mutable initialSize2 : int = gdGameLayerList2.size()
                let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index2)) :?&gt; GDGameLayer)
                let mutable index : int = 0
                while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                    let mutable initialSize : int = gdGameLayerList.size()
                    let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                    if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                        if gameLayer2.isDestroyed() then
                            this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                            jret &lt;- result
                            jflow &lt;- 1
                        if jflow = 0 then
                            this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                            this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                            this.gameGlobals.tempGameLayerArray.[9] &lt;- gameLayer2
                            this.gameGlobals.tempGameLayerArray.[25] &lt;- gameLayer
                            result &lt;- true
                    if jflow = 0 then
                        if initialSize &gt; gdGameLayerList.size() then
                            index &lt;- index - 1
                        index &lt;- index + 1
                    if jflow = 200019 then jflow &lt;- 0
                if jflow = 100019 then jflow &lt;- 0
                if jflow = 0 then
                    if initialSize2 &gt; gdGameLayerList2.size() then
                        index2 &lt;- index2 - 1
                    index2 &lt;- index2 + 1
                if jflow = 200018 then jflow &lt;- 0
            if jflow = 100018 then jflow &lt;- 0
            if jflow = 200017 then jflow &lt;- 0
            if jflow = 0 then EnemyIndex3 &lt;- EnemyIndex3 + 1
        if jflow = 100017 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processIndex(index3: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList
        let mutable EnemySize3 : int = this.globals.EnemyGDGameLayerListOfList.size()
        let mutable EnemyIndex3 : int = 0
        while jflow = 0 &amp;&amp; (EnemyIndex3 &lt; EnemySize3) do
            let mutable gdGameLayerList : BasicArrayList = ((box (this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3)) :?&gt; BasicArrayList))
            let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index3)) :?&gt; GDGameLayer)
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                let mutable initialSize : int = gdGameLayerList.size()
                let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                    if gameLayer2.isDestroyed() then
                        this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                        jret &lt;- result
                        jflow &lt;- 1
                    if jflow = 0 then
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                        this.gameGlobals.tempGameLayerArray.[9] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[25] &lt;- gameLayer
                        result &lt;- true
                if jflow = 0 then
                    if initialSize &gt; gdGameLayerList.size() then
                        index &lt;- index - 1
                    index &lt;- index + 1
                if jflow = 200021 then jflow &lt;- 0
            if jflow = 100021 then jflow &lt;- 0
            if jflow = 200020 then jflow &lt;- 0
            if jflow = 0 then EnemyIndex3 &lt;- EnemyIndex3 + 1
        if jflow = 100020 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable result : bool = false
        try
            let mutable BulletGDGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList
            if BulletGDGameLayerList.size() = 0 then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                let mutable BulletGDGameLayer : GDGameLayer = (box (BulletGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                let mutable Bullet : Bullet = (box (BulletGDGameLayer.gdObject) :?&gt; Bullet)
                let mutable sizeG25 : int = this.globals.EnemyGDGameLayerListOfList.size()
                let mutable indexG25 : int = 0
                while jflow = 0 &amp;&amp; (indexG25 &lt; sizeG25) do
                    let mutable EnemyGDGameLayerList25 : BasicArrayList = (box (this.globals.EnemyGDGameLayerListOfList.get(indexG25)) :?&gt; BasicArrayList)
                    if EnemyGDGameLayerList25.size() = 0 then
                        jret &lt;- false
                        jflow &lt;- 1
                    if jflow = 0 then
                        let mutable EnemyGDGameLayer25 : GDGameLayer = (box (EnemyGDGameLayerList25.get(0)) :?&gt; GDGameLayer)
                        let mutable Enemy25 : Enemy = (box (EnemyGDGameLayer25.gdObject) :?&gt; Enemy)
                        if EnemyGDGameLayer25.getCollidableInferface().isCollision(EnemyGDGameLayer25, BulletGDGameLayer) then
                            if EnemyGDGameLayer25.isDestroyed() then
                                this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + JR.nn(" GD Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                                jret &lt;- result
                                jflow &lt;- 1
                            if jflow = 0 then
                                gameLayerArray.[9] &lt;- BulletGDGameLayer
                                gameLayerArray.[25] &lt;- EnemyGDGameLayer25
                                result &lt;- true
                    if jflow = 200022 then jflow &lt;- 0
                    if jflow = 0 then indexG25 &lt;- indexG25 + 1
                if jflow = 100022 then jflow &lt;- 0
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon48 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id38"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList
        let mutable index2 : int = 0
        while jflow = 0 &amp;&amp; (index2 &lt; gdGameLayerList2.size()) do
            let mutable initialSize2 : int = gdGameLayerList2.size()
            let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index2)) :?&gt; GDGameLayer)
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                let mutable initialSize : int = gdGameLayerList.size()
                let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                    if gameLayer2.isDestroyed() then
                        this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                        jret &lt;- result
                        jflow &lt;- 1
                    if jflow = 0 then
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                        this.gameGlobals.tempGameLayerArray.[9] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[41] &lt;- gameLayer
                        result &lt;- true
                if jflow = 0 then
                    if initialSize &gt; gdGameLayerList.size() then
                        index &lt;- index - 1
                    index &lt;- index + 1
                if jflow = 200024 then jflow &lt;- 0
            if jflow = 100024 then jflow &lt;- 0
            if jflow = 0 then
                if initialSize2 &gt; gdGameLayerList2.size() then
                    index2 &lt;- index2 - 1
                index2 &lt;- index2 + 1
            if jflow = 200023 then jflow &lt;- 0
        if jflow = 100023 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processIndex(index3: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList
        let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index3)) :?&gt; GDGameLayer)
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
            let mutable initialSize : int = gdGameLayerList.size()
            let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                if gameLayer2.isDestroyed() then
                    this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                    jret &lt;- result
                    jflow &lt;- 1
                if jflow = 0 then
                    this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                    this.gameGlobals.tempGameLayerArray.[9] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[41] &lt;- gameLayer
                    result &lt;- true
            if jflow = 0 then
                if initialSize &gt; gdGameLayerList.size() then
                    index &lt;- index - 1
                index &lt;- index + 1
            if jflow = 200025 then jflow &lt;- 0
        if jflow = 100025 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable result : bool = false
        try
            let mutable BulletGDGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList
            if BulletGDGameLayerList.size() = 0 then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                let mutable BulletGDGameLayer : GDGameLayer = (box (BulletGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                let mutable Bullet : Bullet = (box (BulletGDGameLayer.gdObject) :?&gt; Bullet)
                let mutable BombGDGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList
                if BombGDGameLayerList.size() = 0 then
                    jret &lt;- false
                    jflow &lt;- 1
                if jflow = 0 then
                    let mutable BombGDGameLayer25 : GDGameLayer = (box (BombGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                    let mutable Bomb25 : Bomb = (box (BombGDGameLayer25.gdObject) :?&gt; Bomb)
                    if BombGDGameLayer25.getCollidableInferface().isCollision(BombGDGameLayer25, BulletGDGameLayer) then
                        if BombGDGameLayer25.isDestroyed() then
                            this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + JR.nn(" GD Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                            jret &lt;- result
                            jflow &lt;- 1
                        if jflow = 0 then
                            gameLayerArray.[9] &lt;- BulletGDGameLayer
                            gameLayerArray.[41] &lt;- BombGDGameLayer25
                            result &lt;- true
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon49 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id39"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
        let mutable index2 : int = 0
        while jflow = 0 &amp;&amp; (index2 &lt; gdGameLayerList2.size()) do
            let mutable initialSize2 : int = gdGameLayerList2.size()
            let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index2)) :?&gt; GDGameLayer)
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                let mutable initialSize : int = gdGameLayerList.size()
                let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                    if gameLayer2.isDestroyed() then
                        this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                        jret &lt;- result
                        jflow &lt;- 1
                    if jflow = 0 then
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                        this.gameGlobals.tempGameLayerArray.[9] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[44] &lt;- gameLayer
                        result &lt;- true
                if jflow = 0 then
                    if initialSize &gt; gdGameLayerList.size() then
                        index &lt;- index - 1
                    index &lt;- index + 1
                if jflow = 200027 then jflow &lt;- 0
            if jflow = 100027 then jflow &lt;- 0
            if jflow = 0 then
                if initialSize2 &gt; gdGameLayerList2.size() then
                    index2 &lt;- index2 - 1
                index2 &lt;- index2 + 1
            if jflow = 200026 then jflow &lt;- 0
        if jflow = 100026 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processIndex(index3: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
        let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index3)) :?&gt; GDGameLayer)
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
            let mutable initialSize : int = gdGameLayerList.size()
            let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                if gameLayer2.isDestroyed() then
                    this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                    jret &lt;- result
                    jflow &lt;- 1
                if jflow = 0 then
                    this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                    this.gameGlobals.tempGameLayerArray.[9] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[44] &lt;- gameLayer
                    result &lt;- true
            if jflow = 0 then
                if initialSize &gt; gdGameLayerList.size() then
                    index &lt;- index - 1
                index &lt;- index + 1
            if jflow = 200028 then jflow &lt;- 0
        if jflow = 100028 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable result : bool = false
        try
            let mutable BulletGDGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList
            if BulletGDGameLayerList.size() = 0 then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                let mutable BulletGDGameLayer : GDGameLayer = (box (BulletGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                let mutable Bullet : Bullet = (box (BulletGDGameLayer.gdObject) :?&gt; Bullet)
                let mutable BaseGDGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
                if BaseGDGameLayerList.size() = 0 then
                    jret &lt;- false
                    jflow &lt;- 1
                if jflow = 0 then
                    let mutable BaseGDGameLayer25 : GDGameLayer = (box (BaseGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                    let mutable Base25 : Base = (box (BaseGDGameLayer25.gdObject) :?&gt; Base)
                    if BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, BulletGDGameLayer) then
                        if BaseGDGameLayer25.isDestroyed() then
                            this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + JR.nn(" GD Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                            jret &lt;- result
                            jflow &lt;- 1
                        if jflow = 0 then
                            gameLayerArray.[9] &lt;- BulletGDGameLayer
                            gameLayerArray.[44] &lt;- BaseGDGameLayer25
                            result &lt;- true
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon50 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id40"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"
            ()
    override this.process_() : bool =
        base.processStats()
        base.processStatsE()
        false
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable BulletGDGameLayer : GDGameLayer = gameLayerArray.[9]
            let mutable Bullet : Bullet = (box (BulletGDGameLayer.gdObject) :?&gt; Bullet)
            if BulletGDGameLayer.getYP() &lt; (-(Bullet.Height(null))) then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon51 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"
            ()
    override this.process_() : bool =
        base.processStats()
        base.processStatsE()
        false
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            let mutable BombGDGameLayer : GDGameLayer = gameLayerArray.[16]
            let mutable Bomb : Bomb = (box (BombGDGameLayer.gdObject) :?&gt; Bomb)
            if BombGDGameLayer.getYP() &gt; this.gdUtil.SceneWindowHeight() then
                jret &lt;- true
                jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon52 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id42"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.BombGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
        let mutable index2 : int = 0
        while jflow = 0 &amp;&amp; (index2 &lt; gdGameLayerList2.size()) do
            let mutable initialSize2 : int = gdGameLayerList2.size()
            let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index2)) :?&gt; GDGameLayer)
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                let mutable initialSize : int = gdGameLayerList.size()
                let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                    if gameLayer2.isDestroyed() then
                        this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                        jret &lt;- result
                        jflow &lt;- 1
                    if jflow = 0 then
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                        this.gameGlobals.tempGameLayerArray.[16] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[44] &lt;- gameLayer
                        result &lt;- true
                if jflow = 0 then
                    if initialSize &gt; gdGameLayerList.size() then
                        index &lt;- index - 1
                    index &lt;- index + 1
                if jflow = 200030 then jflow &lt;- 0
            if jflow = 100030 then jflow &lt;- 0
            if jflow = 0 then
                if initialSize2 &gt; gdGameLayerList2.size() then
                    index2 &lt;- index2 - 1
                index2 &lt;- index2 + 1
            if jflow = 200029 then jflow &lt;- 0
        if jflow = 100029 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processIndex(index3: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.BombGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
        let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index3)) :?&gt; GDGameLayer)
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
            let mutable initialSize : int = gdGameLayerList.size()
            let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                if gameLayer2.isDestroyed() then
                    this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                    jret &lt;- result
                    jflow &lt;- 1
                if jflow = 0 then
                    this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                    this.gameGlobals.tempGameLayerArray.[16] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[44] &lt;- gameLayer
                    result &lt;- true
            if jflow = 0 then
                if initialSize &gt; gdGameLayerList.size() then
                    index &lt;- index - 1
                index &lt;- index + 1
            if jflow = 200031 then jflow &lt;- 0
        if jflow = 100031 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable result : bool = false
        try
            let mutable BombGDGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList
            if BombGDGameLayerList.size() = 0 then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                let mutable BombGDGameLayer : GDGameLayer = (box (BombGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                let mutable Bomb : Bomb = (box (BombGDGameLayer.gdObject) :?&gt; Bomb)
                let mutable BaseGDGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList
                if BaseGDGameLayerList.size() = 0 then
                    jret &lt;- false
                    jflow &lt;- 1
                if jflow = 0 then
                    let mutable BaseGDGameLayer25 : GDGameLayer = (box (BaseGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                    let mutable Base25 : Base = (box (BaseGDGameLayer25.gdObject) :?&gt; Base)
                    if BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, BombGDGameLayer) then
                        if BaseGDGameLayer25.isDestroyed() then
                            this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + JR.nn(" GD Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                            jret &lt;- result
                            jflow &lt;- 1
                        if jflow = 0 then
                            gameLayerArray.[16] &lt;- BombGDGameLayer
                            gameLayerArray.[44] &lt;- BaseGDGameLayer25
                            result &lt;- true
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon53 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD0SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> : string
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.resources &lt;- GD0SpecialAnimationGDResources.getInstance()
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> &lt;- "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id73"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable="
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=Timer parameters=,15,UFOTimer,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        this.globals.UFOTimerTimeDelayHelper.delay &lt;- (1000 * 15)
        if this.globals.UFOTimerTimeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime) then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon54 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable groupLayerManagerListener : GroupLayerManagerListener
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.groupLayerManagerListener &lt;- GroupLayerManagerListener.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,"
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = this.processC()
        base.processStatsE()
        result
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processC() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.groupLayerManagerListener.getGroupSize(this.globals.UFOGroupInterface)
        if size &lt; 1 then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon55 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id45"/><xsl:text> type=SoundStopped parameters=,5,"
            ()
    override this.process_() : bool =
        base.processStats()
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon56 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.UFOGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList
        let mutable index2 : int = 0
        while jflow = 0 &amp;&amp; (index2 &lt; gdGameLayerList2.size()) do
            let mutable initialSize2 : int = gdGameLayerList2.size()
            let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index2)) :?&gt; GDGameLayer)
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                let mutable initialSize : int = gdGameLayerList.size()
                let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                    if gameLayer2.isDestroyed() then
                        this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                        jret &lt;- result
                        jflow &lt;- 1
                    if jflow = 0 then
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                        this.gameGlobals.tempGameLayerArray.[15] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[34] &lt;- gameLayer
                        result &lt;- true
                if jflow = 0 then
                    if initialSize &gt; gdGameLayerList.size() then
                        index &lt;- index - 1
                    index &lt;- index + 1
                if jflow = 200033 then jflow &lt;- 0
            if jflow = 100033 then jflow &lt;- 0
            if jflow = 0 then
                if initialSize2 &gt; gdGameLayerList2.size() then
                    index2 &lt;- index2 - 1
                index2 &lt;- index2 + 1
            if jflow = 200032 then jflow &lt;- 0
        if jflow = 100032 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processIndex(index3: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.UFOGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList
        let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index3)) :?&gt; GDGameLayer)
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
            let mutable initialSize : int = gdGameLayerList.size()
            let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                if gameLayer2.isDestroyed() then
                    this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                    jret &lt;- result
                    jflow &lt;- 1
                if jflow = 0 then
                    this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                    this.gameGlobals.tempGameLayerArray.[15] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[34] &lt;- gameLayer
                    result &lt;- true
            if jflow = 0 then
                if initialSize &gt; gdGameLayerList.size() then
                    index &lt;- index - 1
                index &lt;- index + 1
            if jflow = 200034 then jflow &lt;- 0
        if jflow = 100034 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable result : bool = false
        try
            let mutable BulletGDGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList
            if BulletGDGameLayerList.size() = 0 then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                let mutable BulletGDGameLayer25 : GDGameLayer = (box (BulletGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                let mutable Bullet25 : Bullet = (box (BulletGDGameLayer25.gdObject) :?&gt; Bullet)
                let mutable UFOGDGameLayerList : BasicArrayList = this.globals.UFOGDGameLayerList
                if UFOGDGameLayerList.size() = 0 then
                    jret &lt;- false
                    jflow &lt;- 1
                if jflow = 0 then
                    let mutable UFOGDGameLayer : GDGameLayer = (box (UFOGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                    let mutable UFO : UFO = (box (UFOGDGameLayer.gdObject) :?&gt; UFO)
                    if BulletGDGameLayer25.getCollidableInferface().isCollision(BulletGDGameLayer25, UFOGDGameLayer) then
                        if BulletGDGameLayer25.isDestroyed() then
                            this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + JR.nn(" GD Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                            jret &lt;- result
                            jflow &lt;- 1
                        if jflow = 0 then
                            gameLayerArray.[15] &lt;- UFOGDGameLayer
                            gameLayerArray.[34] &lt;- BulletGDGameLayer25
                            result &lt;- true
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon57 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable groupLayerManagerListener : GroupLayerManagerListener
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.groupLayerManagerListener &lt;- GroupLayerManagerListener.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=NbObjet parameters=Enemy,=,0,"
            ()
    override this.process_() : bool =
        base.processStats()
        let mutable result : bool = this.processC()
        base.processStatsE()
        result
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processC() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.groupLayerManagerListener.getGroupSize(this.globals.EnemyGroupInterface)
        if size = 0 then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon58 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id48"/><xsl:text> type=BuiltinCommonInstructions::Or parameters="
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        if this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].process_() then
            result &lt;- true
        if result then
            this.processSub()
            jret &lt;- result
            jflow &lt;- 1
        if jflow = 0 then
            if this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].process_() then
                result &lt;- true
            if result then
                this.processSub()
                jret &lt;- result
                jflow &lt;- 1
            if jflow = 0 then
                jret &lt;- result
                jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processMotionStats(motionGestureEvent)
        if this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput) then
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            if this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput) then
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                jret &lt;- true
                jflow &lt;- 1
            if jflow = 0 then
                jret &lt;- false
                jflow &lt;- 1
        jret
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        if this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].processGD(gameLayerArray) then
            this.processArraySub(gameLayerArray)
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            if this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].processGD(gameLayerArray) then
                this.processArraySub(gameLayerArray)
                jret &lt;- true
                jflow &lt;- 1
            if jflow = 0 then
                jret &lt;- false
                jflow &lt;- 1
        jret
    override this.processSub() : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].process_())
        ()
    override this.processMotionSub(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
        ()
    override this.processArraySub(gameLayerArray: GDGameLayer[]) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].processGD(gameLayerArray))
        ()
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon59 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.ShipGDGameLayerList
        let mutable EnemySize3 : int = this.globals.EnemyGDGameLayerListOfList.size()
        let mutable EnemyIndex3 : int = 0
        while jflow = 0 &amp;&amp; (EnemyIndex3 &lt; EnemySize3) do
            let mutable gdGameLayerList : BasicArrayList = ((box (this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3)) :?&gt; BasicArrayList))
            let mutable index2 : int = 0
            while jflow = 0 &amp;&amp; (index2 &lt; gdGameLayerList2.size()) do
                let mutable initialSize2 : int = gdGameLayerList2.size()
                let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index2)) :?&gt; GDGameLayer)
                let mutable index : int = 0
                while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                    let mutable initialSize : int = gdGameLayerList.size()
                    let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                    if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                        if gameLayer2.isDestroyed() then
                            this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                            jret &lt;- result
                            jflow &lt;- 1
                        if jflow = 0 then
                            this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                            this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                            this.gameGlobals.tempGameLayerArray.[7] &lt;- gameLayer2
                            this.gameGlobals.tempGameLayerArray.[25] &lt;- gameLayer
                            result &lt;- true
                    if jflow = 0 then
                        if initialSize &gt; gdGameLayerList.size() then
                            index &lt;- index - 1
                        index &lt;- index + 1
                    if jflow = 200037 then jflow &lt;- 0
                if jflow = 100037 then jflow &lt;- 0
                if jflow = 0 then
                    if initialSize2 &gt; gdGameLayerList2.size() then
                        index2 &lt;- index2 - 1
                    index2 &lt;- index2 + 1
                if jflow = 200036 then jflow &lt;- 0
            if jflow = 100036 then jflow &lt;- 0
            if jflow = 200035 then jflow &lt;- 0
            if jflow = 0 then EnemyIndex3 &lt;- EnemyIndex3 + 1
        if jflow = 100035 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processIndex(index3: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.ShipGDGameLayerList
        let mutable EnemySize3 : int = this.globals.EnemyGDGameLayerListOfList.size()
        let mutable EnemyIndex3 : int = 0
        while jflow = 0 &amp;&amp; (EnemyIndex3 &lt; EnemySize3) do
            let mutable gdGameLayerList : BasicArrayList = ((box (this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3)) :?&gt; BasicArrayList))
            let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index3)) :?&gt; GDGameLayer)
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                let mutable initialSize : int = gdGameLayerList.size()
                let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                    if gameLayer2.isDestroyed() then
                        this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                        jret &lt;- result
                        jflow &lt;- 1
                    if jflow = 0 then
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                        this.gameGlobals.tempGameLayerArray.[7] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[25] &lt;- gameLayer
                        result &lt;- true
                if jflow = 0 then
                    if initialSize &gt; gdGameLayerList.size() then
                        index &lt;- index - 1
                    index &lt;- index + 1
                if jflow = 200039 then jflow &lt;- 0
            if jflow = 100039 then jflow &lt;- 0
            if jflow = 200038 then jflow &lt;- 0
            if jflow = 0 then EnemyIndex3 &lt;- EnemyIndex3 + 1
        if jflow = 100038 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable result : bool = false
        try
            let mutable ShipGDGameLayerList : BasicArrayList = this.globals.ShipGDGameLayerList
            if ShipGDGameLayerList.size() = 0 then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                let mutable ShipGDGameLayer : GDGameLayer = (box (ShipGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                let mutable Ship : Ship = (box (ShipGDGameLayer.gdObject) :?&gt; Ship)
                let mutable sizeG25 : int = this.globals.EnemyGDGameLayerListOfList.size()
                let mutable indexG25 : int = 0
                while jflow = 0 &amp;&amp; (indexG25 &lt; sizeG25) do
                    let mutable EnemyGDGameLayerList25 : BasicArrayList = (box (this.globals.EnemyGDGameLayerListOfList.get(indexG25)) :?&gt; BasicArrayList)
                    if EnemyGDGameLayerList25.size() = 0 then
                        jret &lt;- false
                        jflow &lt;- 1
                    if jflow = 0 then
                        let mutable EnemyGDGameLayer25 : GDGameLayer = (box (EnemyGDGameLayerList25.get(0)) :?&gt; GDGameLayer)
                        let mutable Enemy25 : Enemy = (box (EnemyGDGameLayer25.gdObject) :?&gt; Enemy)
                        if EnemyGDGameLayer25.getCollidableInferface().isCollision(EnemyGDGameLayer25, ShipGDGameLayer) then
                            if EnemyGDGameLayer25.isDestroyed() then
                                this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + JR.nn(" GD Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                                jret &lt;- result
                                jflow &lt;- 1
                            if jflow = 0 then
                                gameLayerArray.[7] &lt;- ShipGDGameLayer
                                gameLayerArray.[25] &lt;- EnemyGDGameLayer25
                                result &lt;- true
                    if jflow = 200040 then jflow &lt;- 0
                    if jflow = 0 then indexG25 &lt;- indexG25 + 1
                if jflow = 100040 then jflow &lt;- 0
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationConditionGDNodes_jAnon60 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD0SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> : string
    new (jouter: GD0SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.ShipGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList
        let mutable index2 : int = 0
        while jflow = 0 &amp;&amp; (index2 &lt; gdGameLayerList2.size()) do
            let mutable initialSize2 : int = gdGameLayerList2.size()
            let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index2)) :?&gt; GDGameLayer)
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
                let mutable initialSize : int = gdGameLayerList.size()
                let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                    if gameLayer2.isDestroyed() then
                        this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                        jret &lt;- result
                        jflow &lt;- 1
                    if jflow = 0 then
                        this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                        this.gameGlobals.tempGameLayerArray.[7] &lt;- gameLayer2
                        this.gameGlobals.tempGameLayerArray.[41] &lt;- gameLayer
                        result &lt;- true
                if jflow = 0 then
                    if initialSize &gt; gdGameLayerList.size() then
                        index &lt;- index - 1
                    index &lt;- index + 1
                if jflow = 200042 then jflow &lt;- 0
            if jflow = 100042 then jflow &lt;- 0
            if jflow = 0 then
                if initialSize2 &gt; gdGameLayerList2.size() then
                    index2 &lt;- index2 - 1
                index2 &lt;- index2 + 1
            if jflow = 200041 then jflow &lt;- 0
        if jflow = 100041 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processIndex(index3: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        let mutable result : bool = false
        let mutable gdGameLayerList2 : BasicArrayList = this.globals.ShipGDGameLayerList
        let mutable gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList
        let mutable gameLayer2 : GDGameLayer = (box (gdGameLayerList2.get(index3)) :?&gt; GDGameLayer)
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; gdGameLayerList.size()) do
            let mutable initialSize : int = gdGameLayerList.size()
            let mutable gameLayer : GDGameLayer = (box (gdGameLayerList.get(index)) :?&gt; GDGameLayer)
            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer) then
                if gameLayer2.isDestroyed() then
                    this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + JR.nn(" Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                    jret &lt;- result
                    jflow &lt;- 1
                if jflow = 0 then
                    this.gameGlobals.tempGameLayerArray.[0] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[1] &lt;- gameLayer
                    this.gameGlobals.tempGameLayerArray.[7] &lt;- gameLayer2
                    this.gameGlobals.tempGameLayerArray.[41] &lt;- gameLayer
                    result &lt;- true
            if jflow = 0 then
                if initialSize &gt; gdGameLayerList.size() then
                    index &lt;- index - 1
                index &lt;- index + 1
            if jflow = 200043 then jflow &lt;- 0
        if jflow = 100043 then jflow &lt;- 0
        if jflow = 0 then
            base.processStatsE()
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable result : bool = false
        try
            let mutable ShipGDGameLayerList : BasicArrayList = this.globals.ShipGDGameLayerList
            if ShipGDGameLayerList.size() = 0 then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                let mutable ShipGDGameLayer : GDGameLayer = (box (ShipGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                let mutable Ship : Ship = (box (ShipGDGameLayer.gdObject) :?&gt; Ship)
                let mutable BombGDGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList
                if BombGDGameLayerList.size() = 0 then
                    jret &lt;- false
                    jflow &lt;- 1
                if jflow = 0 then
                    let mutable BombGDGameLayer25 : GDGameLayer = (box (BombGDGameLayerList.get(0)) :?&gt; GDGameLayer)
                    let mutable Bomb25 : Bomb = (box (BombGDGameLayer25.gdObject) :?&gt; Bomb)
                    if BombGDGameLayer25.getCollidableInferface().isCollision(BombGDGameLayer25, ShipGDGameLayer) then
                        if BombGDGameLayer25.isDestroyed() then
                            this.logUtil.putF((JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + JR.nn(" GD Collision not allowed is already destroyed")), this, this.commonStrings.PROCESS)
                            jret &lt;- result
                            jflow &lt;- 1
                        if jflow = 0 then
                            gameLayerArray.[7] &lt;- ShipGDGameLayer
                            gameLayerArray.[41] &lt;- BombGDGameLayer25
                            result &lt;- true
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- result
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GD1SpecialAnimationConditionGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable EMPTY_STRING : string
    [&lt;DefaultValue(false)&gt;] val mutable touchScreenFactory : TouchScreenFactory
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable groupLayerManagerListener : GroupLayerManagerListener
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdNodes : GDNodes
    [&lt;DefaultValue(false)&gt;] val mutable objectStrings : GDObjectStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD1GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD1SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD1SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD1SpecialAnimationConditionGDNodes.jclinit(); GD1SpecialAnimationConditionGDNodes.jcell_instance) and set (jvalue: obj) = (GD1SpecialAnimationConditionGDNodes.jclinit(); GD1SpecialAnimationConditionGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD1SpecialAnimationConditionGDNodes.jclinitDone then
            GD1SpecialAnimationConditionGDNodes.jclinitDone &lt;- true
            GD1SpecialAnimationConditionGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD1SpecialAnimationConditionGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD1SpecialAnimationConditionGDNodes() : unit =
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.EMPTY_STRING &lt;- this.stringUtil.EMPTY_STRING
        this.touchScreenFactory &lt;- TouchScreenFactory.getInstance()
        this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
        this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.groupLayerManagerListener &lt;- GroupLayerManagerListener.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.gdNodes &lt;- GDNodeUtil.getInstance().getOrCreateInstance(1)
        this.objectStrings &lt;- GDObjectStrings.getInstance()
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD1GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD1SpecialAnimationImageResources.getInstance()
        this.resources &lt;- GD1SpecialAnimationGDResources.getInstance()
        ()
    
    static member getInstance() : GD1SpecialAnimationConditionGDNodes =
        if (JR.same(GD1SpecialAnimationConditionGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD1SpecialAnimationConditionGDNodes.instance &lt;- (new GD1SpecialAnimationConditionGDNodes())
        (box (GD1SpecialAnimationConditionGDNodes.instance) :?&gt; GD1SpecialAnimationConditionGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD1SpecialAnimationConditionGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable scale : float32 = GD1LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
            let mutable NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> : GDNode = (new GD1SpecialAnimationConditionGDNodes_jAnon1(this, </xsl:text><xsl:value-of select="$id0"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> : GDNode = (new GD1SpecialAnimationConditionGDNodes_jAnon2(this, </xsl:text><xsl:value-of select="$id1"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            let mutable NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> : GDNode = (new GD1SpecialAnimationConditionGDNodes_jAnon3(this, </xsl:text><xsl:value-of select="$id2"/><xsl:text>))
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


[&lt;AllowNullLiteral&gt;]
type GD1SpecialAnimationConditionGDNodes_jAnon1 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD1SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> : string
    new (jouter: GD1SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"
            ()
    override this.process_() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processStats()
        if this.gameGlobalsFactory.newCanvas then
            this.logUtil.putF(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, this, this.commonStrings.PROCESS)
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD1SpecialAnimationConditionGDNodes_jAnon2 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD1SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> : string
    [&lt;DefaultValue(false)&gt;] val mutable released : bool
    new (jouter: GD1SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,"
            this.released &lt;- true
            ()
    override this.process_() : bool =
        base.processStats()
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].process_())
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processMotionStats(motionGestureEvent)
        if (JR.same(motionGestureEvent.getMotionGesture(), this.touchMotionGestureFactory.RELEASED)) then
            this.released &lt;- true
            jret &lt;- false
            jflow &lt;- 1
        if jflow = 0 then
            if (JR.same(motionGestureEvent.getMotionGesture(), this.touchMotionGestureFactory.PRESSED)) then
                this.released &lt;- false
            if this.released then
                jret &lt;- false
                jflow &lt;- 1
            if jflow = 0 then
                ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput))
                jret &lt;- true
                jflow &lt;- 1
        jret
    override this.processReleased() : bool =
        this.processReleasedStats()
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].processReleased())
        true
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD1SpecialAnimationConditionGDNodes_jAnon3 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD1SpecialAnimationConditionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> : string
    new (jouter: GD1SpecialAnimationConditionGDNodes, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> &lt;- "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,"
            ()
    override this.process_() : bool =
        base.processStats()
        this.logUtil.putF(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>, this, this.commonStrings.PROCESS)
        this.globals.anyKeyProcessorArray.[0] &lt;- (new GD1SpecialAnimationConditionGDNodes_jAnon4(this))
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] &lt;- (new GDNode(</xsl:text><xsl:value-of select="$id2"/><xsl:text>))
        true
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        base.processMotionStats(motionGestureEvent)
        this.process_()
    override this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        base.processGDStats(gameLayerArray)
        try
            jret &lt;- this.process_()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)), this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- true
            jflow &lt;- 1
        jret
    override this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        this.processGDObject(gdObject, x, y)
        ()
    override this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))


[&lt;AllowNullLiteral&gt;]
type GD1SpecialAnimationConditionGDNodes_jAnon4 =
    inherit GDRGameInputProcessor
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD1SpecialAnimationConditionGDNodes_jAnon3
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    new (jouter: GD1SpecialAnimationConditionGDNodes_jAnon3) as this =
        { inherit GDRGameInputProcessor() }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
            ()
    override this.process_(allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: Integer) : unit =
        this.releasedGameInputProcessor.process_(allbinaryLayerManager, keyAsInteger)
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>].process_())
        ()
    override this.processReleased(allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: Integer) : unit =
        ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>].processReleased())
        this.releasedGameInputProcessor.processReleased(allbinaryLayerManager, keyAsInteger)
        ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>
