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
<xsl:variable name="id0" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($actions[22]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($actions[23]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($actions[24]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($actions[25]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($actions[26]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($actions[27]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($actions[28]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($actions[29]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($actions[30]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($actions[31]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($actions[32]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($actions[33]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($actions[35]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($actions[36]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($actions[37]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($actions[39]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($actions[40]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($actions[41]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($actions[42]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($actions[45]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($actions[46]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($actions[47]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($actions[48]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($actions[49]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($actions[52]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[53]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[54]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[57]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[58]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[59]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[63]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[64]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($actions[65]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($actions[66]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($actions[67]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($actions[68]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($actions[69]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($actions[70]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($actions[71]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($actions[72]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($actions[73]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($actions[74]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[75]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[76]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($actions[78]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($actions[79]),2)) - 65536"/>
<xsl:variable name="id79" select="number(substring(generate-id($actions[80]),2)) - 65536"/>
<xsl:variable name="id80" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id81" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id82" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id83" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id84" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id85" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="id86" select="number(substring(generate-id($actions[87]),2)) - 65536"/>
<xsl:variable name="id87" select="number(substring(generate-id($actions[88]),2)) - 65536"/>
<xsl:variable name="id88" select="number(substring(generate-id($actions[89]),2)) - 65536"/>
<xsl:variable name="id89" select="number(substring(generate-id($actions[90]),2)) - 65536"/>
<xsl:variable name="id90" select="number(substring(generate-id($actions[91]),2)) - 65536"/>
<xsl:variable name="id91" select="number(substring(generate-id($actions[92]),2)) - 65536"/>
<xsl:variable name="id92" select="number(substring(generate-id($actions[93]),2)) - 65536"/>
<xsl:variable name="id93" select="number(substring(generate-id($actions[94]),2)) - 65536"/>
<xsl:variable name="id94" select="number(substring(generate-id($actions[95]),2)) - 65536"/>
<xsl:variable name="id95" select="number(substring(generate-id($actions[96]),2)) - 65536"/>
<xsl:variable name="id96" select="number(substring(generate-id($actions[97]),2)) - 65536"/>
<xsl:variable name="id97" select="number(substring(generate-id($actions[98]),2)) - 65536"/>
<xsl:variable name="id98" select="number(substring(generate-id($actions[99]),2)) - 65536"/>
<xsl:variable name="id99" select="number(substring(generate-id($actions[100]),2)) - 65536"/>
<xsl:variable name="id100" select="number(substring(generate-id($actions[101]),2)) - 65536"/>
<xsl:variable name="id101" select="number(substring(generate-id($actions[102]),2)) - 65536"/>
<xsl:variable name="id102" select="number(substring(generate-id($actions[103]),2)) - 65536"/>
<xsl:variable name="id103" select="number(substring(generate-id($actions[104]),2)) - 65536"/>
<xsl:variable name="id104" select="number(substring(generate-id($actions[105]),2)) - 65536"/>
<xsl:variable name="id105" select="number(substring(generate-id($actions[106]),2)) - 65536"/>
<xsl:variable name="id106" select="number(substring(generate-id($actions[107]),2)) - 65536"/>
<xsl:variable name="id107" select="number(substring(generate-id($actions[108]),2)) - 65536"/>
<xsl:variable name="id108" select="number(substring(generate-id($actions[109]),2)) - 65536"/>
<xsl:variable name="id109" select="number(substring(generate-id($actions[110]),2)) - 65536"/>
<xsl:variable name="id110" select="number(substring(generate-id($actions[111]),2)) - 65536"/>
<xsl:variable name="id111" select="number(substring(generate-id($actions[112]),2)) - 65536"/>
<xsl:variable name="id112" select="number(substring(generate-id($actions[113]),2)) - 65536"/>
<xsl:variable name="id113" select="number(substring(generate-id($actions[114]),2)) - 65536"/>
<xsl:variable name="id114" select="number(substring(generate-id($actions[115]),2)) - 65536"/>
<xsl:variable name="id115" select="number(substring(generate-id($actions[116]),2)) - 65536"/>
<xsl:variable name="id116" select="number(substring(generate-id($actions[117]),2)) - 65536"/>
<xsl:variable name="id117" select="number(substring(generate-id($actions[118]),2)) - 65536"/>
<xsl:variable name="id118" select="number(substring(generate-id($actions[119]),2)) - 65536"/>
<xsl:variable name="id119" select="number(substring(generate-id($actions[120]),2)) - 65536"/>
<xsl:variable name="id120" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="id121" select="number(substring(generate-id($actions[122]),2)) - 65536"/>
<xsl:variable name="id122" select="number(substring(generate-id($actions[123]),2)) - 65536"/>
<xsl:variable name="id123" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:variable name="id124" select="number(substring(generate-id($actions[125]),2)) - 65536"/>
<xsl:variable name="id125" select="number(substring(generate-id($actions[126]),2)) - 65536"/>
<xsl:variable name="id126" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id127" select="number(substring(generate-id($actions[128]),2)) - 65536"/>
<xsl:variable name="id128" select="number(substring(generate-id($actions[129]),2)) - 65536"/>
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
type GD0SpecialAnimationActionGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable abeClientInformation : AbeClientInformationInterface
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD0SpecialAnimationActionGDNodes.jclinit(); GD0SpecialAnimationActionGDNodes.jcell_instance) and set (jvalue: obj) = (GD0SpecialAnimationActionGDNodes.jclinit(); GD0SpecialAnimationActionGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD0SpecialAnimationActionGDNodes.jclinitDone then
            GD0SpecialAnimationActionGDNodes.jclinitDone &lt;- true
            GD0SpecialAnimationActionGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD0SpecialAnimationActionGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD0SpecialAnimationActionGDNodes() : unit =
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.abeClientInformation &lt;- (box (GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION) :?&gt; AbeClientInformationInterface)
        ()
    
    static member getInstance() : GD0SpecialAnimationActionGDNodes =
        if (JR.same(GD0SpecialAnimationActionGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD0SpecialAnimationActionGDNodes.instance &lt;- (new GD0SpecialAnimationActionGDNodes())
        (box (GD0SpecialAnimationActionGDNodes.instance) :?&gt; GD0SpecialAnimationActionGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD0SpecialAnimationActionGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable scale : float32 = GD0LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = 1.0f
            let mutable globalImageResources : GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id3"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id4"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id5"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id6"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id7"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id8"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id9"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id10"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id11"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id12"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id13"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id14"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id15"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id16"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id17"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id18"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id19"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id20"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id21"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id22"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id23"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id24"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id25"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id26"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id27"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id28"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id29"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id30"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id31"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id32"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id33"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id34"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id35"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id36"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id37"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id38"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id39"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id40"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id41"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id42"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id43"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id44"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id45"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id46"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id47"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id48"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id49"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id50"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id51"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id52"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id53"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id54"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id55"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id56"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id57"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id58"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id59"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id60"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id61"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id62"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id63"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id64"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id65"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id66"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id67"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id68"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id69"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id70"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id71"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id72"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id73"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id74"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id75"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id76"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id77"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id78"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id79"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id80"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id81"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id82"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id83"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id84"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id85"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id86"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id87"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id88"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id89"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id90"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id91"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id92"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id93"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id94"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id95"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id96"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id97"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id98"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id99"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id100"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id101"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id102"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id103"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id104"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id105"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id106"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id107"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id108"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id109"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id110"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id111"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id112"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id113"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id114"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id115"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id116"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id117"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id118"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id119"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id120"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id121"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id122"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id123"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>] &lt;- GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id124"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id125"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id126"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id127"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id128"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>] &lt;- GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>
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
type GD1SpecialAnimationActionGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable abeClientInformation : AbeClientInformationInterface
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD1SpecialAnimationActionGDNodes.jclinit(); GD1SpecialAnimationActionGDNodes.jcell_instance) and set (jvalue: obj) = (GD1SpecialAnimationActionGDNodes.jclinit(); GD1SpecialAnimationActionGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD1SpecialAnimationActionGDNodes.jclinitDone then
            GD1SpecialAnimationActionGDNodes.jclinitDone &lt;- true
            GD1SpecialAnimationActionGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD1SpecialAnimationActionGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD1SpecialAnimationActionGDNodes() : unit =
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.abeClientInformation &lt;- (box (GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION) :?&gt; AbeClientInformationInterface)
        ()
    
    static member getInstance() : GD1SpecialAnimationActionGDNodes =
        if (JR.same(GD1SpecialAnimationActionGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD1SpecialAnimationActionGDNodes.instance &lt;- (new GD1SpecialAnimationActionGDNodes())
        (box (GD1SpecialAnimationActionGDNodes.instance) :?&gt; GD1SpecialAnimationActionGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD1SpecialAnimationActionGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable scale : float32 = GD1LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
            let mutable globalImageResources : GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] &lt;- GD1Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] &lt;- GD1Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] &lt;- GD1Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id3"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] &lt;- GD1Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id4"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] &lt;- GD1Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id5"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] &lt;- GD1Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>], null)) then
                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id6"/><xsl:text>")))
            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] &lt;- GD1Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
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
