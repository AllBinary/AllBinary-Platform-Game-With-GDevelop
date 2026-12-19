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
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,Enemy,
 *)

[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationOtherEventGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable objectStrings : GDObjectStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD0GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD0SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD0SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD0SpecialAnimationOtherEventGDNodes.jclinit(); GD0SpecialAnimationOtherEventGDNodes.jcell_instance) and set (jvalue: obj) = (GD0SpecialAnimationOtherEventGDNodes.jclinit(); GD0SpecialAnimationOtherEventGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD0SpecialAnimationOtherEventGDNodes.jclinitDone then
            GD0SpecialAnimationOtherEventGDNodes.jclinitDone &lt;- true
            GD0SpecialAnimationOtherEventGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD0SpecialAnimationOtherEventGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD0SpecialAnimationOtherEventGDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.objectStrings &lt;- GDObjectStrings.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD0GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD0SpecialAnimationImageResources.getInstance()
        this.resources &lt;- GD0SpecialAnimationGDResources.getInstance()
        ()
    
    static member getInstance() : GD0SpecialAnimationOtherEventGDNodes =
        if (JR.same(GD0SpecialAnimationOtherEventGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD0SpecialAnimationOtherEventGDNodes.instance &lt;- (new GD0SpecialAnimationOtherEventGDNodes())
        (box (GD0SpecialAnimationOtherEventGDNodes.instance) :?&gt; GD0SpecialAnimationOtherEventGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD0SpecialAnimationOtherEventGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable scale : float32 = GD0LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = 1.0f
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id3"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id4"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id5"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id6"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id7"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id8"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id9"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id10"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id11"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id12"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id13"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id14"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id15"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id16"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id17"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id18"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id19"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id20"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id21"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id22"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id23"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id24"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id25"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id26"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id27"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id28"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id29"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id30"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id31"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id32"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id33"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id34"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id35"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id36"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id37"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id38"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id39"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id40"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id41"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id42"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id43"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id44"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id45"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id46"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id47"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id48"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id49"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id50"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id51"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id52"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id53"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id54"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id55"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id56"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id57"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id58"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id59"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id60"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id61"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id62"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id63"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id64"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id65"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id66"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id67"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id68"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id69"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id70"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id71"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id72"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id73"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id74"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id75"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>] &lt;- GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id76"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>] &lt;- GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GD1SpecialAnimationOtherEventGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable objectStrings : GDObjectStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD1GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD1SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD1SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD1SpecialAnimationOtherEventGDNodes.jclinit(); GD1SpecialAnimationOtherEventGDNodes.jcell_instance) and set (jvalue: obj) = (GD1SpecialAnimationOtherEventGDNodes.jclinit(); GD1SpecialAnimationOtherEventGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD1SpecialAnimationOtherEventGDNodes.jclinitDone then
            GD1SpecialAnimationOtherEventGDNodes.jclinitDone &lt;- true
            GD1SpecialAnimationOtherEventGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD1SpecialAnimationOtherEventGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD1SpecialAnimationOtherEventGDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.objectStrings &lt;- GDObjectStrings.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD1GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD1SpecialAnimationImageResources.getInstance()
        this.resources &lt;- GD1SpecialAnimationGDResources.getInstance()
        ()
    
    static member getInstance() : GD1SpecialAnimationOtherEventGDNodes =
        if (JR.same(GD1SpecialAnimationOtherEventGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD1SpecialAnimationOtherEventGDNodes.instance &lt;- (new GD1SpecialAnimationOtherEventGDNodes())
        (box (GD1SpecialAnimationOtherEventGDNodes.instance) :?&gt; GD1SpecialAnimationOtherEventGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD1SpecialAnimationOtherEventGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable scale : float32 = GD1LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] &lt;- GD1BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id77"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>] &lt;- GD1BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id78"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>] &lt;- GD1BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>
