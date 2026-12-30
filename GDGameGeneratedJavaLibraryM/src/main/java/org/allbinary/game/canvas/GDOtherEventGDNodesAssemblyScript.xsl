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
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment43"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.game.canvas.GD0GDObjectsFactory
// import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDStrings
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.ArrayUtil
// import org.allbinary.game.layout.GDUtil

//selectedNodeIdSet=1
@global export class GD0BuiltIn0GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0BuiltIn0GDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0BuiltIn0GDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0BuiltIn0GDNodes.jclinitDone = true;
        GD0BuiltIn0GDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0BuiltIn0GDNodes.jclinit();
        return GD0BuiltIn0GDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0BuiltIn0GDNodes.jclinit();
        GD0BuiltIn0GDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0BuiltIn0GDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    imageResources: GD0SpecialAnimationImageResources | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode | null = null;
    NODE_17722: GD17722GDNode | null = null;
    NODE_17773: GD17773GDNode | null = null;
    NODE_17801: GD17801GDNode | null = null;
    NODE_17831: GD17831GDNode | null = null;
    NODE_17910: GD17910GDNode | null = null;
    NODE_18211: GD18211GDNode | null = null;
    NODE_18241: GD18241GDNode | null = null;
    NODE_18301: GD18301GDNode | null = null;
    NODE_18551: GD18551GDNode | null = null;
    NODE_18610: GD18610GDNode | null = null;
    NODE_18701: GD18701GDNode | null = null;
    NODE_18711: GD18711GDNode | null = null;
    NODE_18770: GD18770GDNode | null = null;
    NODE_18890: GD18890GDNode | null = null;
    NODE_18970: GD18970GDNode | null = null;
    NODE_19072: GD19072GDNode | null = null;
    NODE_19652: GD19652GDNode | null = null;
    NODE_19743: GD19743GDNode | null = null;
    NODE_19810: GD19810GDNode | null = null;
    NODE_19883: GD19883GDNode | null = null;
    NODE_20030: GD20030GDNode | null = null;
    NODE_20121: GD20121GDNode | null = null;
    NODE_20144: GD20144GDNode | null = null;
    NODE_20354: GD20354GDNode | null = null;
    NODE_20432: GD20432GDNode | null = null;
    NODE_20520: GD20520GDNode | null = null;
    NODE_20543: GD20543GDNode | null = null;
    NODE_20603: GD20603GDNode | null = null;
    NODE_20722: GD20722GDNode | null = null;
    NODE_20744: GD20744GDNode | null = null;
    NODE_20991: GD20991GDNode | null = null;
    NODE_21014: GD21014GDNode | null = null;
    NODE_21072: GD21072GDNode | null = null;
    NODE_21142: GD21142GDNode | null = null;
    NODE_21172: GD21172GDNode | null = null;
    NODE_21241: GD21241GDNode | null = null;

    jfields_GD0BuiltIn0GDNodes(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.imageResources = GD0SpecialAnimationImageResources.getInstance();
    this.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode_0();
    this.NODE_17722 = new GD17722GDNode().jwithOuter_GD17722GDNode(this).jinit_GD17722GDNode_0();
    this.NODE_17773 = new GD17773GDNode().jwithOuter_GD17773GDNode(this).jinit_GD17773GDNode_0();
    this.NODE_17801 = new GD17801GDNode().jwithOuter_GD17801GDNode(this).jinit_GD17801GDNode_0();
    this.NODE_17831 = new GD17831GDNode().jwithOuter_GD17831GDNode(this).jinit_GD17831GDNode_0();
    this.NODE_17910 = new GD17910GDNode().jwithOuter_GD17910GDNode(this).jinit_GD17910GDNode_0();
    this.NODE_18211 = new GD18211GDNode().jwithOuter_GD18211GDNode(this).jinit_GD18211GDNode_0();
    this.NODE_18241 = new GD18241GDNode().jwithOuter_GD18241GDNode(this).jinit_GD18241GDNode_0();
    this.NODE_18301 = new GD18301GDNode().jwithOuter_GD18301GDNode(this).jinit_GD18301GDNode_0();
    this.NODE_18551 = new GD18551GDNode().jwithOuter_GD18551GDNode(this).jinit_GD18551GDNode_0();
    this.NODE_18610 = new GD18610GDNode().jwithOuter_GD18610GDNode(this).jinit_GD18610GDNode_0();
    this.NODE_18701 = new GD18701GDNode().jwithOuter_GD18701GDNode(this).jinit_GD18701GDNode_0();
    this.NODE_18711 = new GD18711GDNode().jwithOuter_GD18711GDNode(this).jinit_GD18711GDNode_0();
    this.NODE_18770 = new GD18770GDNode().jwithOuter_GD18770GDNode(this).jinit_GD18770GDNode_0();
    this.NODE_18890 = new GD18890GDNode().jwithOuter_GD18890GDNode(this).jinit_GD18890GDNode_0();
    this.NODE_18970 = new GD18970GDNode().jwithOuter_GD18970GDNode(this).jinit_GD18970GDNode_0();
    this.NODE_19072 = new GD19072GDNode().jwithOuter_GD19072GDNode(this).jinit_GD19072GDNode_0();
    this.NODE_19652 = new GD19652GDNode().jwithOuter_GD19652GDNode(this).jinit_GD19652GDNode_0();
    this.NODE_19743 = new GD19743GDNode().jwithOuter_GD19743GDNode(this).jinit_GD19743GDNode_0();
    this.NODE_19810 = new GD19810GDNode().jwithOuter_GD19810GDNode(this).jinit_GD19810GDNode_0();
    this.NODE_19883 = new GD19883GDNode().jwithOuter_GD19883GDNode(this).jinit_GD19883GDNode_0();
    this.NODE_20030 = new GD20030GDNode().jwithOuter_GD20030GDNode(this).jinit_GD20030GDNode_0();
    this.NODE_20121 = new GD20121GDNode().jwithOuter_GD20121GDNode(this).jinit_GD20121GDNode_0();
    this.NODE_20144 = new GD20144GDNode().jwithOuter_GD20144GDNode(this).jinit_GD20144GDNode_0();
    this.NODE_20354 = new GD20354GDNode().jwithOuter_GD20354GDNode(this).jinit_GD20354GDNode_0();
    this.NODE_20432 = new GD20432GDNode().jwithOuter_GD20432GDNode(this).jinit_GD20432GDNode_0();
    this.NODE_20520 = new GD20520GDNode().jwithOuter_GD20520GDNode(this).jinit_GD20520GDNode_0();
    this.NODE_20543 = new GD20543GDNode().jwithOuter_GD20543GDNode(this).jinit_GD20543GDNode_0();
    this.NODE_20603 = new GD20603GDNode().jwithOuter_GD20603GDNode(this).jinit_GD20603GDNode_0();
    this.NODE_20722 = new GD20722GDNode().jwithOuter_GD20722GDNode(this).jinit_GD20722GDNode_0();
    this.NODE_20744 = new GD20744GDNode().jwithOuter_GD20744GDNode(this).jinit_GD20744GDNode_0();
    this.NODE_20991 = new GD20991GDNode().jwithOuter_GD20991GDNode(this).jinit_GD20991GDNode_0();
    this.NODE_21014 = new GD21014GDNode().jwithOuter_GD21014GDNode(this).jinit_GD21014GDNode_0();
    this.NODE_21072 = new GD21072GDNode().jwithOuter_GD21072GDNode(this).jinit_GD21072GDNode_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    this.NODE_21142 = new GD21142GDNode().jwithOuter_GD21142GDNode(this).jinit_GD21142GDNode_0();
    this.NODE_21172 = new GD21172GDNode().jwithOuter_GD21172GDNode(this).jinit_GD21172GDNode_0();
    this.NODE_21241 = new GD21241GDNode().jwithOuter_GD21241GDNode(this).jinit_GD21241GDNode_0();
    }
    

    static getInstance(): GD0BuiltIn0GDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0BuiltIn0GDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0BuiltIn0GDNodes().jinit_GD0BuiltIn0GDNodes_0(); if (JThrowable.pending !== null) return null; GD0BuiltIn0GDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0BuiltIn0GDNodes | null&gt;(GD0BuiltIn0GDNodes.instance);
    }
    

    jinit_GD0BuiltIn0GDNodes_0(): GD0BuiltIn0GDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0BuiltIn0GDNodes();
        return this;
    }
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(outer: GD0BuiltIn0GDNodes | null): GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17091"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(outer: GD0BuiltIn0GDNodes | null): GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17114"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17688)).process(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17831)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17956)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18127)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17688)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17831)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17956)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18127)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17688)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17831)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17956)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18127)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17688)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17831)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17956)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18127)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17688)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17831)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17956)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18127)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(outer: GD0BuiltIn0GDNodes | null): GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        this.jouter_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17461"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.RightGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.RightGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let RightGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; RightGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 11, RightGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(outer: GD0BuiltIn0GDNodes | null): GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17551"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.ShipGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.ShipGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let ShipGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; ShipGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 7, ShipGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17722GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17722GDNode";
    }
    jouter_GD17722GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD17722GDNode(outer: GD0BuiltIn0GDNodes | null): GD17722GDNode {
        this.jouter_GD17722GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_17722: string | null = null;

    jfields_GD17722GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_17722 = "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD17722GDNode_0(): GD17722GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17722);
            this.jfields_GD17722GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BackgroundGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BackgroundGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let BackgroundGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; BackgroundGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 8, BackgroundGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17727)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17748)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17773GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17773GDNode";
    }
    jouter_GD17773GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD17773GDNode(outer: GD0BuiltIn0GDNodes | null): GD17773GDNode {
        this.jouter_GD17773GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_17773: string | null = null;

    jfields_GD17773GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_17773 = "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD17773GDNode_0(): GD17773GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17773);
            this.jfields_GD17773GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let BaseGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; BaseGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 19, BaseGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17778)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17801GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17801GDNode";
    }
    jouter_GD17801GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD17801GDNode(outer: GD0BuiltIn0GDNodes | null): GD17801GDNode {
        this.jouter_GD17801GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD17801GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD17801GDNode_0(): GD17801GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17801);
            this.jfields_GD17801GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17831GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17831GDNode";
    }
    jouter_GD17831GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD17831GDNode(outer: GD0BuiltIn0GDNodes | null): GD17831GDNode {
        this.jouter_GD17831GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_17831: string | null = null;

    jfields_GD17831GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_17831 = "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD17831GDNode_0(): GD17831GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17831);
            this.jfields_GD17831GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17859)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17910)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17859)).processIndex(index3); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17910)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17859)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17910)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17859)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17910)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17859)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17910)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17910GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17910GDNode";
    }
    jouter_GD17910GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD17910GDNode(outer: GD0BuiltIn0GDNodes | null): GD17910GDNode {
        this.jouter_GD17910GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_17910: string | null = null;

    jfields_GD17910GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_17910 = "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD17910GDNode_0(): GD17910GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17910);
            this.jfields_GD17910GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let BaseGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; BaseGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 19, BaseGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17915)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17933)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18211GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18211GDNode";
    }
    jouter_GD18211GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18211GDNode(outer: GD0BuiltIn0GDNodes | null): GD18211GDNode {
        this.jouter_GD18211GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD18211GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD18211GDNode_0(): GD18211GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18211);
            this.jfields_GD18211GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18241GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18241GDNode";
    }
    jouter_GD18241GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18241GDNode(outer: GD0BuiltIn0GDNodes | null): GD18241GDNode {
        this.jouter_GD18241GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18241: string | null = null;

    jfields_GD18241GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18241 = "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18241GDNode_0(): GD18241GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18241);
            this.jfields_GD18241GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18246)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18264)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18282)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18246)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18264)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18282)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18246)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18264)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18282)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18246)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18264)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18282)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18246)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18264)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18282)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18301GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18301GDNode";
    }
    jouter_GD18301GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18301GDNode(outer: GD0BuiltIn0GDNodes | null): GD18301GDNode {
        this.jouter_GD18301GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18301: string | null = null;

    jfields_GD18301GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18301 = "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18301GDNode_0(): GD18301GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18301);
            this.jfields_GD18301GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18306)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18324)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18338)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18350)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18362)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18306)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18324)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18338)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18350)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18362)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18306)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18324)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18338)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18350)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18362)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18306)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18324)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18338)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18350)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18362)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18306)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18324)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18338)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18350)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18362)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18551GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18551GDNode";
    }
    jouter_GD18551GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18551GDNode(outer: GD0BuiltIn0GDNodes | null): GD18551GDNode {
        this.jouter_GD18551GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18551: string | null = null;

    jfields_GD18551GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18551 = "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD18551GDNode_0(): GD18551GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18551);
            this.jfields_GD18551GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.Invader2GDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.Invader2GDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let Invader2GDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; Invader2GDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 5, Invader2GDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18574)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18592)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18610)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18701)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18610GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18610GDNode";
    }
    jouter_GD18610GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18610GDNode(outer: GD0BuiltIn0GDNodes | null): GD18610GDNode {
        this.jouter_GD18610GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18610: string | null = null;

    jfields_GD18610GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18610 = "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18610GDNode_0(): GD18610GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18610);
            this.jfields_GD18610GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18615)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18615)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18615)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18615)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18615)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18701GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18701GDNode";
    }
    jouter_GD18701GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18701GDNode(outer: GD0BuiltIn0GDNodes | null): GD18701GDNode {
        this.jouter_GD18701GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18701: string | null = null;

    jfields_GD18701GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18701 = "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18701GDNode_0(): GD18701GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18701);
            this.jfields_GD18701GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18711GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18711GDNode";
    }
    jouter_GD18711GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18711GDNode(outer: GD0BuiltIn0GDNodes | null): GD18711GDNode {
        this.jouter_GD18711GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18711: string | null = null;

    jfields_GD18711GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18711 = "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD18711GDNode_0(): GD18711GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18711);
            this.jfields_GD18711GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.Invader3GDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.Invader3GDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let Invader3GDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; Invader3GDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 6, Invader3GDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18716)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18734)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18752)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18770)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18770GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18770GDNode";
    }
    jouter_GD18770GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18770GDNode(outer: GD0BuiltIn0GDNodes | null): GD18770GDNode {
        this.jouter_GD18770GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18770: string | null = null;

    jfields_GD18770GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18770 = "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18770GDNode_0(): GD18770GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18770);
            this.jfields_GD18770GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18775)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18775)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18775)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18775)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18775)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18890GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18890GDNode";
    }
    jouter_GD18890GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18890GDNode(outer: GD0BuiltIn0GDNodes | null): GD18890GDNode {
        this.jouter_GD18890GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18890: string | null = null;

    jfields_GD18890GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18890 = "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18890GDNode_0(): GD18890GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18890);
            this.jfields_GD18890GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18895)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18909)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18895)).processIndex(index3); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18909)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18895)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18909)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18895)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18909)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18895)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18909)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18970GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18970GDNode";
    }
    jouter_GD18970GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD18970GDNode(outer: GD0BuiltIn0GDNodes | null): GD18970GDNode {
        this.jouter_GD18970GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18970: string | null = null;

    jfields_GD18970GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18970 = "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18970GDNode_0(): GD18970GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18970);
            this.jfields_GD18970GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18975)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18993)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19011)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19029)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18975)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18993)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19011)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19029)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18975)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18993)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19011)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19029)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18975)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18993)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19011)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19029)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18975)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18993)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19011)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19029)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19072GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19072GDNode";
    }
    jouter_GD19072GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD19072GDNode(outer: GD0BuiltIn0GDNodes | null): GD19072GDNode {
        this.jouter_GD19072GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19072: string | null = null;

    jfields_GD19072GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19072 = "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19072GDNode_0(): GD19072GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19072);
            this.jfields_GD19072GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19077)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19095)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19113)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19077)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19095)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19113)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19077)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19095)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19113)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19077)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19095)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19113)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19077)).processReleased_0()) { if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19095)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19113)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19652GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19652GDNode";
    }
    jouter_GD19652GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD19652GDNode(outer: GD0BuiltIn0GDNodes | null): GD19652GDNode {
        this.jouter_GD19652GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19652: string | null = null;

    jfields_GD19652GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19652 = "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19652GDNode_0(): GD19652GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19652);
            this.jfields_GD19652GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19657)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19676)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19657)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19676)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19657)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19676)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19743GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19743GDNode";
    }
    jouter_GD19743GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD19743GDNode(outer: GD0BuiltIn0GDNodes | null): GD19743GDNode {
        this.jouter_GD19743GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19743: string | null = null;

    jfields_GD19743GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19743 = "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19743GDNode_0(): GD19743GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19743);
            this.jfields_GD19743GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19748)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19748)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19748)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19748)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19748)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19810GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19810GDNode";
    }
    jouter_GD19810GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD19810GDNode(outer: GD0BuiltIn0GDNodes | null): GD19810GDNode {
        this.jouter_GD19810GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19810: string | null = null;

    jfields_GD19810GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19810 = "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19810GDNode_0(): GD19810GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19810);
            this.jfields_GD19810GDNode();
            return this;
        }
        
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>
        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19815)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19855)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19815)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19855)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19815)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19855)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19815)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19855)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19815)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19855)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19833)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19883GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19883GDNode";
    }
    jouter_GD19883GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD19883GDNode(outer: GD0BuiltIn0GDNodes | null): GD19883GDNode {
        this.jouter_GD19883GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19883: string | null = null;

    jfields_GD19883GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19883 = "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD19883GDNode_0(): GD19883GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19883);
            this.jfields_GD19883GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20030GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20030GDNode";
    }
    jouter_GD20030GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20030GDNode(outer: GD0BuiltIn0GDNodes | null): GD20030GDNode {
        this.jouter_GD20030GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20030: string | null = null;

    jfields_GD20030GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20030 = "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20030GDNode_0(): GD20030GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20030);
            this.jfields_GD20030GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20035)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20049)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20035)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20049)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20035)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20049)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20121GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20121GDNode";
    }
    jouter_GD20121GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20121GDNode(outer: GD0BuiltIn0GDNodes | null): GD20121GDNode {
        this.jouter_GD20121GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20121: string | null = null;

    jfields_GD20121GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20121 = "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD20121GDNode_0(): GD20121GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20121);
            this.jfields_GD20121GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20144GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20144GDNode";
    }
    jouter_GD20144GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20144GDNode(outer: GD0BuiltIn0GDNodes | null): GD20144GDNode {
        this.jouter_GD20144GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20144: string | null = null;

    jfields_GD20144GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20144 = "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20144GDNode_0(): GD20144GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20144);
            this.jfields_GD20144GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20149)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20168)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20182)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20196)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20232)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20149)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20168)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20182)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20196)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20232)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20149)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20168)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20182)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20196)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20232)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20149)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20168)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20182)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20196)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20232)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20149)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20168)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20182)).processReleased_0(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20196)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20232)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20354GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20354GDNode";
    }
    jouter_GD20354GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20354GDNode(outer: GD0BuiltIn0GDNodes | null): GD20354GDNode {
        this.jouter_GD20354GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20354: string | null = null;

    jfields_GD20354GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20354 = "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20354GDNode_0(): GD20354GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20354);
            this.jfields_GD20354GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20359)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20378)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20392)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20406)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20359)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20378)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20392)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20406)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20359)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20378)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20392)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20406)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20359)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20378)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20392)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20406)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20359)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20378)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20392)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20406)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20432GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20432GDNode";
    }
    jouter_GD20432GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20432GDNode(outer: GD0BuiltIn0GDNodes | null): GD20432GDNode {
        this.jouter_GD20432GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20432: string | null = null;

    jfields_GD20432GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20432 = "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD20432GDNode_0(): GD20432GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20432);
            this.jfields_GD20432GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let BulletGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; BulletGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 9, BulletGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20437)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20455)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20520GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20520GDNode";
    }
    jouter_GD20520GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20520GDNode(outer: GD0BuiltIn0GDNodes | null): GD20520GDNode {
        this.jouter_GD20520GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20520: string | null = null;

    jfields_GD20520GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20520 = "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD20520GDNode_0(): GD20520GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20520);
            this.jfields_GD20520GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BombGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BombGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let BombGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; BombGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 16, BombGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20525)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20543)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20543GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20543GDNode";
    }
    jouter_GD20543GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20543GDNode(outer: GD0BuiltIn0GDNodes | null): GD20543GDNode {
        this.jouter_GD20543GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20543: string | null = null;

    jfields_GD20543GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20543 = "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20543GDNode_0(): GD20543GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20543);
            this.jfields_GD20543GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20548)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20566)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20580)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20548)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20566)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20580)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20548)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20566)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20580)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20548)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20566)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20580)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20548)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20566)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20580)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20603GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20603GDNode";
    }
    jouter_GD20603GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20603GDNode(outer: GD0BuiltIn0GDNodes | null): GD20603GDNode {
        this.jouter_GD20603GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20603: string | null = null;

    jfields_GD20603GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20603 = "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20603GDNode_0(): GD20603GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20603);
            this.jfields_GD20603GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20608)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20627)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20641)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20655)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20673)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20608)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20627)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20641)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20655)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20673)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20608)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20627)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20641)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20655)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20673)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20608)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20627)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20641)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20655)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20673)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20608)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20627)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20641)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20655)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20673)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20722GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20722GDNode";
    }
    jouter_GD20722GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20722GDNode(outer: GD0BuiltIn0GDNodes | null): GD20722GDNode {
        this.jouter_GD20722GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20722: string | null = null;

    jfields_GD20722GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20722GDNode_0(): GD20722GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20722);
            this.jfields_GD20722GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20727)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20744)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20727)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20744)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20727)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20744)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20727)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20744)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20727)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20744)).processReleased_0(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20744GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20744GDNode";
    }
    jouter_GD20744GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20744GDNode(outer: GD0BuiltIn0GDNodes | null): GD20744GDNode {
        this.jouter_GD20744GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20744: string | null = null;

    jfields_GD20744GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20744 = "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20744GDNode_0(): GD20744GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20744);
            this.jfields_GD20744GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20749)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20789)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20749)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20789)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20749)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20789)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20749)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20789)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20749)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20789)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20767)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20991GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20991GDNode";
    }
    jouter_GD20991GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD20991GDNode(outer: GD0BuiltIn0GDNodes | null): GD20991GDNode {
        this.jouter_GD20991GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20991: string | null = null;

    jfields_GD20991GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20991 = "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD20991GDNode_0(): GD20991GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20991);
            this.jfields_GD20991GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD21014GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD21014GDNode";
    }
    jouter_GD21014GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD21014GDNode(outer: GD0BuiltIn0GDNodes | null): GD21014GDNode {
        this.jouter_GD21014GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_21014: string | null = null;

    jfields_GD21014GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_21014 = "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD21014GDNode_0(): GD21014GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(21014);
            this.jfields_GD21014GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21019)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21037)).process(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21019)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21037)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21019)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21037)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21019)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21037)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21019)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21037)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD21072GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD21072GDNode";
    }
    jouter_GD21072GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD21072GDNode(outer: GD0BuiltIn0GDNodes | null): GD21072GDNode {
        this.jouter_GD21072GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_21072: string | null = null;

    jfields_GD21072GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_21072 = "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD21072GDNode_0(): GD21072GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(21072);
            this.jfields_GD21072GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD21142GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD21142GDNode";
    }
    jouter_GD21142GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD21142GDNode(outer: GD0BuiltIn0GDNodes | null): GD21142GDNode {
        this.jouter_GD21142GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD21142GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD21142GDNode_0(): GD21142GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(21142);
            this.jfields_GD21142GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD21172GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD21172GDNode";
    }
    jouter_GD21172GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD21172GDNode(outer: GD0BuiltIn0GDNodes | null): GD21172GDNode {
        this.jouter_GD21172GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_21172: string | null = null;

    jfields_GD21172GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_21172 = "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD21172GDNode_0(): GD21172GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(21172);
            this.jfields_GD21172GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21177)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21177)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21177)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21177)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21177)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD21241GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD21241GDNode";
    }
    jouter_GD21241GDNode: GD0BuiltIn0GDNodes | null = null;
    jwithOuter_GD21241GDNode(outer: GD0BuiltIn0GDNodes | null): GD21241GDNode {
        this.jouter_GD21241GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_21241: string | null = null;

    jfields_GD21241GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_21241 = "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true";
    }
        

        jinit_GD21241GDNode_0(): GD21241GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(21241);
            this.jfields_GD21241GDNode();
            return this;
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.game.canvas.GD0GDObjectsFactory
// import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDStrings
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.ArrayUtil
// import org.allbinary.game.layout.GDUtil

//selectedNodeIdSet=7
@global export class GD0BuiltIn1GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0BuiltIn1GDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0BuiltIn1GDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0BuiltIn1GDNodes.jclinitDone = true;
        GD0BuiltIn1GDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0BuiltIn1GDNodes.jclinit();
        return GD0BuiltIn1GDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0BuiltIn1GDNodes.jclinit();
        GD0BuiltIn1GDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0BuiltIn1GDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    imageResources: GD0SpecialAnimationImageResources | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode | null = null;
    NODE_17658: GD17658GDNode | null = null;
    NODE_17688: GD17688GDNode | null = null;
    NODE_17859: GD17859GDNode | null = null;
    NODE_17956: GD17956GDNode | null = null;
    NODE_17979: GD17979GDNode | null = null;
    NODE_18127: GD18127GDNode | null = null;
    NODE_18188: GD18188GDNode | null = null;
    NODE_18375: GD18375GDNode | null = null;
    NODE_18397: GD18397GDNode | null = null;
    NODE_18456: GD18456GDNode | null = null;
    NODE_18935: GD18935GDNode | null = null;
    NODE_18965: GD18965GDNode | null = null;
    NODE_19029: GD19029GDNode | null = null;
    NODE_19136: GD19136GDNode | null = null;
    NODE_19166: GD19166GDNode | null = null;
    NODE_19206: GD19206GDNode | null = null;
    NODE_19236: GD19236GDNode | null = null;
    NODE_19296: GD19296GDNode | null = null;
    NODE_19356: GD19356GDNode | null = null;
    NODE_19416: GD19416GDNode | null = null;
    NODE_19476: GD19476GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode | null = null;
    NODE_19559: GD19559GDNode | null = null;
    NODE_19676: GD19676GDNode | null = null;
    NODE_19719: GD19719GDNode | null = null;
    NODE_19786: GD19786GDNode | null = null;
    NODE_19906: GD19906GDNode | null = null;
    NODE_19925: GD19925GDNode | null = null;
    NODE_19968: GD19968GDNode | null = null;
    NODE_19987: GD19987GDNode | null = null;
    NODE_20049: GD20049GDNode | null = null;
    NODE_20258: GD20258GDNode | null = null;
    NODE_20455: GD20455GDNode | null = null;
    NODE_20497: GD20497GDNode | null = null;
    NODE_20699: GD20699GDNode | null = null;
    NODE_20805: GD20805GDNode | null = null;
    NODE_20828: GD20828GDNode | null = null;
    NODE_20877: GD20877GDNode | null = null;
    NODE_21095: GD21095GDNode | null = null;
    NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode | null = null;
    NODE_21267: GD21267GDNode | null = null;

    jfields_GD0BuiltIn1GDNodes(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.imageResources = GD0SpecialAnimationImageResources.getInstance();
    this.NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode_0();
    this.NODE_17658 = new GD17658GDNode().jwithOuter_GD17658GDNode(this).jinit_GD17658GDNode_0();
    this.NODE_17688 = new GD17688GDNode().jwithOuter_GD17688GDNode(this).jinit_GD17688GDNode_0();
    this.NODE_17859 = new GD17859GDNode().jwithOuter_GD17859GDNode(this).jinit_GD17859GDNode_0();
    this.NODE_17956 = new GD17956GDNode().jwithOuter_GD17956GDNode(this).jinit_GD17956GDNode_0();
    this.NODE_17979 = new GD17979GDNode().jwithOuter_GD17979GDNode(this).jinit_GD17979GDNode_0();
    this.NODE_18127 = new GD18127GDNode().jwithOuter_GD18127GDNode(this).jinit_GD18127GDNode_0();
    this.NODE_18188 = new GD18188GDNode().jwithOuter_GD18188GDNode(this).jinit_GD18188GDNode_0();
    this.NODE_18375 = new GD18375GDNode().jwithOuter_GD18375GDNode(this).jinit_GD18375GDNode_0();
    this.NODE_18397 = new GD18397GDNode().jwithOuter_GD18397GDNode(this).jinit_GD18397GDNode_0();
    this.NODE_18456 = new GD18456GDNode().jwithOuter_GD18456GDNode(this).jinit_GD18456GDNode_0();
    this.NODE_18935 = new GD18935GDNode().jwithOuter_GD18935GDNode(this).jinit_GD18935GDNode_0();
    this.NODE_18965 = new GD18965GDNode().jwithOuter_GD18965GDNode(this).jinit_GD18965GDNode_0();
    this.NODE_19029 = new GD19029GDNode().jwithOuter_GD19029GDNode(this).jinit_GD19029GDNode_0();
    this.NODE_19136 = new GD19136GDNode().jwithOuter_GD19136GDNode(this).jinit_GD19136GDNode_0();
    this.NODE_19166 = new GD19166GDNode().jwithOuter_GD19166GDNode(this).jinit_GD19166GDNode_0();
    this.NODE_19206 = new GD19206GDNode().jwithOuter_GD19206GDNode(this).jinit_GD19206GDNode_0();
    this.NODE_19236 = new GD19236GDNode().jwithOuter_GD19236GDNode(this).jinit_GD19236GDNode_0();
    this.NODE_19296 = new GD19296GDNode().jwithOuter_GD19296GDNode(this).jinit_GD19296GDNode_0();
    this.NODE_19356 = new GD19356GDNode().jwithOuter_GD19356GDNode(this).jinit_GD19356GDNode_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    this.NODE_19416 = new GD19416GDNode().jwithOuter_GD19416GDNode(this).jinit_GD19416GDNode_0();
    this.NODE_19476 = new GD19476GDNode().jwithOuter_GD19476GDNode(this).jinit_GD19476GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode_0();
    this.NODE_19559 = new GD19559GDNode().jwithOuter_GD19559GDNode(this).jinit_GD19559GDNode_0();
    this.NODE_19676 = new GD19676GDNode().jwithOuter_GD19676GDNode(this).jinit_GD19676GDNode_0();
    this.NODE_19719 = new GD19719GDNode().jwithOuter_GD19719GDNode(this).jinit_GD19719GDNode_0();
    this.NODE_19786 = new GD19786GDNode().jwithOuter_GD19786GDNode(this).jinit_GD19786GDNode_0();
    this.NODE_19906 = new GD19906GDNode().jwithOuter_GD19906GDNode(this).jinit_GD19906GDNode_0();
    this.NODE_19925 = new GD19925GDNode().jwithOuter_GD19925GDNode(this).jinit_GD19925GDNode_0();
    this.NODE_19968 = new GD19968GDNode().jwithOuter_GD19968GDNode(this).jinit_GD19968GDNode_0();
    this.NODE_19987 = new GD19987GDNode().jwithOuter_GD19987GDNode(this).jinit_GD19987GDNode_0();
    this.NODE_20049 = new GD20049GDNode().jwithOuter_GD20049GDNode(this).jinit_GD20049GDNode_0();
    this.NODE_20258 = new GD20258GDNode().jwithOuter_GD20258GDNode(this).jinit_GD20258GDNode_0();
    this.NODE_20455 = new GD20455GDNode().jwithOuter_GD20455GDNode(this).jinit_GD20455GDNode_0();
    this.NODE_20497 = new GD20497GDNode().jwithOuter_GD20497GDNode(this).jinit_GD20497GDNode_0();
    this.NODE_20699 = new GD20699GDNode().jwithOuter_GD20699GDNode(this).jinit_GD20699GDNode_0();
    this.NODE_20805 = new GD20805GDNode().jwithOuter_GD20805GDNode(this).jinit_GD20805GDNode_0();
    this.NODE_20828 = new GD20828GDNode().jwithOuter_GD20828GDNode(this).jinit_GD20828GDNode_0();
    this.NODE_20877 = new GD20877GDNode().jwithOuter_GD20877GDNode(this).jinit_GD20877GDNode_0();
    this.NODE_21095 = new GD21095GDNode().jwithOuter_GD21095GDNode(this).jinit_GD21095GDNode_0();
    this.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = new GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode().jwithOuter_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(this).jinit_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode_0();
    this.NODE_21267 = new GD21267GDNode().jwithOuter_GD21267GDNode(this).jinit_GD21267GDNode_0();
    }
    

    static getInstance(): GD0BuiltIn1GDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0BuiltIn1GDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0BuiltIn1GDNodes().jinit_GD0BuiltIn1GDNodes_0(); if (JThrowable.pending !== null) return null; GD0BuiltIn1GDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0BuiltIn1GDNodes | null&gt;(GD0BuiltIn1GDNodes.instance);
    }
    

    jinit_GD0BuiltIn1GDNodes_0(): GD0BuiltIn1GDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0BuiltIn1GDNodes();
        return this;
    }
}

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(outer: GD0BuiltIn1GDNodes | null): GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17356"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(outer: GD0BuiltIn1GDNodes | null): GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17386"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(outer: GD0BuiltIn1GDNodes | null): GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17416"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.LeftGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.LeftGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let LeftGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; LeftGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 10, LeftGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(outer: GD0BuiltIn1GDNodes | null): GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17506"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.FireGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.FireGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let FireGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; FireGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 12, FireGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(outer: GD0BuiltIn1GDNodes | null): GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17596"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(outer: GD0BuiltIn1GDNodes | null): GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node17626"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17658GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17658GDNode";
    }
    jouter_GD17658GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD17658GDNode(outer: GD0BuiltIn1GDNodes | null): GD17658GDNode {
        this.jouter_GD17658GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD17658GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD17658GDNode_0(): GD17658GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17658);
            this.jfields_GD17658GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17688GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17688GDNode";
    }
    jouter_GD17688GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD17688GDNode(outer: GD0BuiltIn1GDNodes | null): GD17688GDNode {
        this.jouter_GD17688GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_17688: string | null = null;

    jfields_GD17688GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_17688 = "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";
    }
        

        jinit_GD17688GDNode_0(): GD17688GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17688);
            this.jfields_GD17688GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17859GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17859GDNode";
    }
    jouter_GD17859GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD17859GDNode(outer: GD0BuiltIn1GDNodes | null): GD17859GDNode {
        this.jouter_GD17859GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_17859: string | null = null;

    jfields_GD17859GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_17859 = "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD17859GDNode_0(): GD17859GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17859);
            this.jfields_GD17859GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BackgroundGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BackgroundGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let BackgroundGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; BackgroundGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 8, BackgroundGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17864)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17885)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17956GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD17956GDNode";
    }
    jouter_GD17956GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD17956GDNode(outer: GD0BuiltIn1GDNodes | null): GD17956GDNode {
        this.jouter_GD17956GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_17956: string | null = null;

    jfields_GD17956GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_17956 = "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD17956GDNode_0(): GD17956GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17956);
            this.jfields_GD17956GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17961)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17979)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17961)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17979)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17961)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17979)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17961)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17979)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17961)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17979)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD17979GDNode extends GDNode {

    jclassName(): string {
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>        return "org.allbinary.game.canvas.node.builtin.GD17979GDNode";
    }
    jouter_GD17979GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD17979GDNode(outer: GD0BuiltIn1GDNodes | null): GD17979GDNode {
        this.jouter_GD17979GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdStrings: GDStrings | null = null;
    EVENT_AS_STRING_17979: string | null = null;
    iterationTotal: i64 = 0;

    jfields_GD17979GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.gdStrings = GDStrings.getInstance();
        this.EVENT_AS_STRING_17979 = "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=";
        this.iterationTotal = 0;
    }
        

        jinit_GD17979GDNode_0(): GD17979GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(17979);
            this.jfields_GD17979GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.iterationTotal = (&lt;i64&gt;0);
            while ((jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17981)).process()) &amp;&amp; JThrowable.pending === null) {
                this.iterationTotal++;
                if (this.iterationTotal % (&lt;i64&gt;10000) == (&lt;i64&gt;0)) { if (JThrowable.pending !== null) return false;
                    this.logUtil!.putF(jstr(jstr(this.EVENT_AS_STRING_17979) + jstr(this.gdStrings!.LONG_RUNNING_WHILE_LOOP)) + jstr(this.iterationTotal), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18027)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18045)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18067)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18085)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18107)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)).processEnd(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18045)).processEnd(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18085)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.iterationTotal = (&lt;i64&gt;0);
            while ((jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17981)).processIndex(index3)) &amp;&amp; JThrowable.pending === null) {
                this.iterationTotal++;
                if (this.iterationTotal % (&lt;i64&gt;10000) == (&lt;i64&gt;0)) { if (JThrowable.pending !== null) return false;
                    this.logUtil!.putF(jstr(jstr(this.EVENT_AS_STRING_17979) + jstr(this.gdStrings!.LONG_RUNNING_WHILE_LOOP)) + jstr(this.iterationTotal), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18027)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18045)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18067)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18085)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18107)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)).processEnd(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18045)).processEnd(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18085)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            this.iterationTotal = (&lt;i64&gt;0);
            while ((jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17981)).processMotion(motionGestureEvent, lastMotionGestureInput)) &amp;&amp; JThrowable.pending === null) {
                this.iterationTotal++;
                if (this.iterationTotal % (&lt;i64&gt;10000) == (&lt;i64&gt;0)) { if (JThrowable.pending !== null) return false;
                    this.logUtil!.putF(jstr(jstr(this.EVENT_AS_STRING_17979) + jstr(this.gdStrings!.LONG_RUNNING_WHILE_LOOP)) + jstr(this.iterationTotal), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18027)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18045)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18067)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18085)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18107)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)).processEnd(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18045)).processEnd(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18085)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            this.iterationTotal = (&lt;i64&gt;0);
            while ((jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_17981)).processGD(gameLayerArray)) &amp;&amp; JThrowable.pending === null) {
                this.iterationTotal++;
                if (this.iterationTotal % (&lt;i64&gt;10000) == (&lt;i64&gt;0)) { if (JThrowable.pending !== null) return false;
                    this.logUtil!.putF(jstr(jstr(this.EVENT_AS_STRING_17979) + jstr(this.gdStrings!.LONG_RUNNING_WHILE_LOOP)) + jstr(this.iterationTotal), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18027)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18045)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18067)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18085)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18107)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)).processEnd(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18045)).processEnd(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18085)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18127GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18127GDNode";
    }
    jouter_GD18127GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD18127GDNode(outer: GD0BuiltIn1GDNodes | null): GD18127GDNode {
        this.jouter_GD18127GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18127: string | null = null;

    jfields_GD18127GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18127 = "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18127GDNode_0(): GD18127GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18127);
            this.jfields_GD18127GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18132)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18150)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18168)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18132)).processIndex(index3); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18150)).processIndex(index3); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18168)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18132)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18150)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18168)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18132)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18150)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18168)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18132)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18150)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18168)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18188GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18188GDNode";
    }
    jouter_GD18188GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD18188GDNode(outer: GD0BuiltIn1GDNodes | null): GD18188GDNode {
        this.jouter_GD18188GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18188: string | null = null;

    jfields_GD18188GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18188 = "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD18188GDNode_0(): GD18188GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18188);
            this.jfields_GD18188GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18375GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18375GDNode";
    }
    jouter_GD18375GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD18375GDNode(outer: GD0BuiltIn1GDNodes | null): GD18375GDNode {
        this.jouter_GD18375GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18375: string | null = null;

    jfields_GD18375GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18375GDNode_0(): GD18375GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18375);
            this.jfields_GD18375GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18380)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18397)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18551)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18711)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18890)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18965)).process(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19166)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18380)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18397)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18551)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18711)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18890)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18965)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19166)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18380)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18397)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18551)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18711)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18890)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18965)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19166)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18380)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18397)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18551)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18711)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18890)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18965)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19166)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18380)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18397)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18551)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18711)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18890)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18965)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19166)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18397GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18397GDNode";
    }
    jouter_GD18397GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD18397GDNode(outer: GD0BuiltIn1GDNodes | null): GD18397GDNode {
        this.jouter_GD18397GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18397: string | null = null;

    jfields_GD18397GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18397 = "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD18397GDNode_0(): GD18397GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18397);
            this.jfields_GD18397GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.Invader1GDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.Invader1GDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let Invader1GDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; Invader1GDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 4, Invader1GDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18402)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18420)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18438)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18456)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>@global export class GD18456GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18456GDNode";
    }
    jouter_GD18456GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD18456GDNode(outer: GD0BuiltIn1GDNodes | null): GD18456GDNode {
        this.jouter_GD18456GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18456: string | null = null;

    jfields_GD18456GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18456 = "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD18456GDNode_0(): GD18456GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18456);
            this.jfields_GD18456GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18461)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18461)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18461)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18461)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18461)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18935GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18935GDNode";
    }
    jouter_GD18935GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD18935GDNode(outer: GD0BuiltIn1GDNodes | null): GD18935GDNode {
        this.jouter_GD18935GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD18935GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD18935GDNode_0(): GD18935GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18935);
            this.jfields_GD18935GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD18965GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD18965GDNode";
    }
    jouter_GD18965GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD18965GDNode(outer: GD0BuiltIn1GDNodes | null): GD18965GDNode {
        this.jouter_GD18965GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_18965: string | null = null;

    jfields_GD18965GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_18965 = "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD18965GDNode_0(): GD18965GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(18965);
            this.jfields_GD18965GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let size3: i32 = this.globals!.EnemyGDGameLayerListOfList!.size(); if (JThrowable.pending !== null) return false;
            for (let index3: i32 = 0; index3 &lt; size3; index3++) {
                let gdGameLayerList: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(this.globals!.EnemyGDGameLayerListOfList!.get(index3)); if (JThrowable.pending !== null) return false;
                this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let size3: i32 = this.globals!.EnemyGDGameLayerListOfList!.size(); if (JThrowable.pending !== null) return false;
            for (let index3: i32 = 0; index3 &lt; size3; index3++) {
                let gdGameLayerList: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(this.globals!.EnemyGDGameLayerListOfList!.get(index3)); if (JThrowable.pending !== null) return false;
                this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let EnemyGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; EnemyGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, EnemyGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18970)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19072)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19029GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19029GDNode";
    }
    jouter_GD19029GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19029GDNode(outer: GD0BuiltIn1GDNodes | null): GD19029GDNode {
        this.jouter_GD19029GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19029: string | null = null;

    jfields_GD19029GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19029 = "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19029GDNode_0(): GD19029GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19029);
            this.jfields_GD19029GDNode();
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19034)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19052)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19034)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19052)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19034)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19052)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19034)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19052)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19034)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19052)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19136GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19136GDNode";
    }
    jouter_GD19136GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19136GDNode(outer: GD0BuiltIn1GDNodes | null): GD19136GDNode {
        this.jouter_GD19136GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD19136GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD19136GDNode_0(): GD19136GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19136);
            this.jfields_GD19136GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19166GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19166GDNode";
    }
    jouter_GD19166GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19166GDNode(outer: GD0BuiltIn1GDNodes | null): GD19166GDNode {
        this.jouter_GD19166GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19166: string | null = null;

    jfields_GD19166GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19166 = "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19166GDNode_0(): GD19166GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19166);
            this.jfields_GD19166GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19171)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19190)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19171)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19190)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19171)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19190)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19171)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19190)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19171)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19190)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19206GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19206GDNode";
    }
    jouter_GD19206GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19206GDNode(outer: GD0BuiltIn1GDNodes | null): GD19206GDNode {
        this.jouter_GD19206GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD19206GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD19206GDNode_0(): GD19206GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19206);
            this.jfields_GD19206GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19236GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19236GDNode";
    }
    jouter_GD19236GDNode: GD0BuiltIn1GDNodes | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>    jwithOuter_GD19236GDNode(outer: GD0BuiltIn1GDNodes | null): GD19236GDNode {
        this.jouter_GD19236GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19236: string | null = null;

    jfields_GD19236GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19236 = "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19236GDNode_0(): GD19236GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19236);
            this.jfields_GD19236GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19241)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19259)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19277)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19241)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19259)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19277)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19241)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19259)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19277)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19241)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19259)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19277)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19241)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19259)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19277)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19296GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19296GDNode";
    }
    jouter_GD19296GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19296GDNode(outer: GD0BuiltIn1GDNodes | null): GD19296GDNode {
        this.jouter_GD19296GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19296: string | null = null;

    jfields_GD19296GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19296 = "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19296GDNode_0(): GD19296GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19296);
            this.jfields_GD19296GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19301)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19319)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19337)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19301)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19319)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19337)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19301)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19319)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19337)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19301)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19319)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19337)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19301)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19319)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19337)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>@global export class GD19356GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19356GDNode";
    }
    jouter_GD19356GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19356GDNode(outer: GD0BuiltIn1GDNodes | null): GD19356GDNode {
        this.jouter_GD19356GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19356: string | null = null;

    jfields_GD19356GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19356 = "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19356GDNode_0(): GD19356GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19356);
            this.jfields_GD19356GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19361)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19379)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19397)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19361)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19379)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19397)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19361)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19379)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19397)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19361)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19379)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19397)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19361)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19379)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19397)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19416GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19416GDNode";
    }
    jouter_GD19416GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19416GDNode(outer: GD0BuiltIn1GDNodes | null): GD19416GDNode {
        this.jouter_GD19416GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19416: string | null = null;

    jfields_GD19416GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19416 = "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19416GDNode_0(): GD19416GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19416);
            this.jfields_GD19416GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19421)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19439)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19457)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19421)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19439)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19457)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19421)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19439)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19457)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19421)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19439)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19457)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19421)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19439)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19457)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19476GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19476GDNode";
    }
    jouter_GD19476GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19476GDNode(outer: GD0BuiltIn1GDNodes | null): GD19476GDNode {
        this.jouter_GD19476GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19476: string | null = null;

    jfields_GD19476GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19476 = "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19476GDNode_0(): GD19476GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19476);
            this.jfields_GD19476GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19481)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19499)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19517)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19481)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19499)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19517)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19481)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19499)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19517)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19481)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19499)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19517)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19481)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19499)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19517)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(outer: GD0BuiltIn1GDNodes | null): GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node19536"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19559GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19559GDNode";
    }
    jouter_GD19559GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19559GDNode(outer: GD0BuiltIn1GDNodes | null): GD19559GDNode {
        this.jouter_GD19559GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19559: string | null = null;

    jfields_GD19559GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19559 = "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19559GDNode_0(): GD19559GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19559);
            this.jfields_GD19559GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19564)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19578)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19592)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19606)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19620)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19634)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19652)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19719)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19786)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19564)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19578)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19592)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19606)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19620)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19634)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19652)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19719)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19786)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19564)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19578)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19592)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19606)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19620)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19634)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19652)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19719)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19786)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19676GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19676GDNode";
    }
    jouter_GD19676GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19676GDNode(outer: GD0BuiltIn1GDNodes | null): GD19676GDNode {
        this.jouter_GD19676GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19676: string | null = null;

    jfields_GD19676GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19676 = "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19676GDNode_0(): GD19676GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19676);
            this.jfields_GD19676GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19681)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19699)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19681)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19699)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19681)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19699)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19681)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19699)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19681)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19699)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19719GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19719GDNode";
    }
    jouter_GD19719GDNode: GD0BuiltIn1GDNodes | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>    jwithOuter_GD19719GDNode(outer: GD0BuiltIn1GDNodes | null): GD19719GDNode {
        this.jouter_GD19719GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19719: string | null = null;

    jfields_GD19719GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19719 = "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19719GDNode_0(): GD19719GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19719);
            this.jfields_GD19719GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19724)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19743)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19724)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19743)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19724)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19743)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19786GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19786GDNode";
    }
    jouter_GD19786GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19786GDNode(outer: GD0BuiltIn1GDNodes | null): GD19786GDNode {
        this.jouter_GD19786GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19786: string | null = null;

    jfields_GD19786GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19786 = "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19786GDNode_0(): GD19786GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19786);
            this.jfields_GD19786GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19791)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19810)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19791)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19810)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19791)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19810)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19906GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19906GDNode";
    }
    jouter_GD19906GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19906GDNode(outer: GD0BuiltIn1GDNodes | null): GD19906GDNode {
        this.jouter_GD19906GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19906: string | null = null;

    jfields_GD19906GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19906 = "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19906GDNode_0(): GD19906GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19906);
            this.jfields_GD19906GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19911)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19925)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19911)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19925)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19911)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19925)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19925GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19925GDNode";
    }
    jouter_GD19925GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19925GDNode(outer: GD0BuiltIn1GDNodes | null): GD19925GDNode {
        this.jouter_GD19925GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19925: string | null = null;

    jfields_GD19925GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19925 = "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19925GDNode_0(): GD19925GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19925);
            this.jfields_GD19925GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19930)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19948)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19930)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19948)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19930)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19948)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19930)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19948)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19930)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19948)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19968GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19968GDNode";
    }
    jouter_GD19968GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19968GDNode(outer: GD0BuiltIn1GDNodes | null): GD19968GDNode {
        this.jouter_GD19968GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19968: string | null = null;

    jfields_GD19968GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19968 = "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19968GDNode_0(): GD19968GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19968);
            this.jfields_GD19968GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19973)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19987)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19973)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19987)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19973)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19987)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD19987GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD19987GDNode";
    }
    jouter_GD19987GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD19987GDNode(outer: GD0BuiltIn1GDNodes | null): GD19987GDNode {
        this.jouter_GD19987GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_19987: string | null = null;

    jfields_GD19987GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_19987 = "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD19987GDNode_0(): GD19987GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(19987);
            this.jfields_GD19987GDNode();
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19992)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20010)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19992)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20010)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19992)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20010)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19992)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20010)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19992)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20010)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20049GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20049GDNode";
    }
    jouter_GD20049GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD20049GDNode(outer: GD0BuiltIn1GDNodes | null): GD20049GDNode {
        this.jouter_GD20049GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20049: string | null = null;

    jfields_GD20049GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20049 = "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20049GDNode_0(): GD20049GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20049);
            this.jfields_GD20049GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20054)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20094)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20054)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20094)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20054)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processCreate(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20094)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20054)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20094)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processEnd(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20054)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20094)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20072)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20258GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20258GDNode";
    }
    jouter_GD20258GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD20258GDNode(outer: GD0BuiltIn1GDNodes | null): GD20258GDNode {
        this.jouter_GD20258GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20258: string | null = null;

    jfields_GD20258GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20258 = "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20258GDNode_0(): GD20258GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20258);
            this.jfields_GD20258GDNode();
            return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20263)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20282)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20296)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20328)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20263)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20282)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20296)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20328)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20263)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20282)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20296)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20328)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20263)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20282)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20296)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20328)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20263)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20282)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20296)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20328)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20455GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20455GDNode";
    }
    jouter_GD20455GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD20455GDNode(outer: GD0BuiltIn1GDNodes | null): GD20455GDNode {
        this.jouter_GD20455GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20455: string | null = null;

    jfields_GD20455GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20455 = "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20455GDNode_0(): GD20455GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20455);
            this.jfields_GD20455GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20460)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20478)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20460)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20478)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20460)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20478)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20460)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20478)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20460)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20478)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>        }
}

//BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20497GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20497GDNode";
    }
    jouter_GD20497GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD20497GDNode(outer: GD0BuiltIn1GDNodes | null): GD20497GDNode {
        this.jouter_GD20497GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20497: string | null = null;

    jfields_GD20497GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20497 = "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD20497GDNode_0(): GD20497GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20497);
            this.jfields_GD20497GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20699GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20699GDNode";
    }
    jouter_GD20699GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD20699GDNode(outer: GD0BuiltIn1GDNodes | null): GD20699GDNode {
        this.jouter_GD20699GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20699: string | null = null;

    jfields_GD20699GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20699 = "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD20699GDNode_0(): GD20699GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20699);
            this.jfields_GD20699GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20805GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20805GDNode";
    }
    jouter_GD20805GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD20805GDNode(outer: GD0BuiltIn1GDNodes | null): GD20805GDNode {
        this.jouter_GD20805GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20805: string | null = null;

    jfields_GD20805GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20805 = "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        jinit_GD20805GDNode_0(): GD20805GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20805);
            this.jfields_GD20805GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.UFOGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let gdGameLayerList: BasicArrayList | null = this.globals!.UFOGDGameLayerList;
            this.processList(gdGameLayerList); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processList(gdGameLayerList: BasicArrayList | null): void {
            if (JThrowable.pending !== null) return;
            let UFOGDGameLayer: GDGameLayer | null = null;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return;
                { const jt = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return; UFOGDGameLayer = jt; }; if (JThrowable.pending !== null) return;
                JArrays.put(this.gameGlobals!.tempGameLayerArray, 15, UFOGDGameLayer); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20810)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20828)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return;
                    index--;
                } if (JThrowable.pending !== null) return;
                index++;
            } if (JThrowable.pending !== null) return;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20828GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20828GDNode";
    }
    jouter_GD20828GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD20828GDNode(outer: GD0BuiltIn1GDNodes | null): GD20828GDNode {
        this.jouter_GD20828GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20828: string | null = null;

    jfields_GD20828GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20828 = "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20828GDNode_0(): GD20828GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20828);
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>            this.jfields_GD20828GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20833)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20847)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20833)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20847)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20833)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20847)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20833)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20847)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20833)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20847)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD20877GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD20877GDNode";
    }
    jouter_GD20877GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD20877GDNode(outer: GD0BuiltIn1GDNodes | null): GD20877GDNode {
        this.jouter_GD20877GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_20877: string | null = null;

    jfields_GD20877GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_20877 = "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD20877GDNode_0(): GD20877GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(20877);
            this.jfields_GD20877GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20882)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20901)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20915)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20929)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20947)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20965)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20882)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20901)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20915)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20929)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20947)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20965)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20882)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20901)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20915)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20929)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20947)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20965)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20882)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20901)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20915)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20929)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20947)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20965)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20882)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20901)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20915)).processReleased_0(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20929)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20947)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20965)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD21095GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD21095GDNode";
    }
    jouter_GD21095GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD21095GDNode(outer: GD0BuiltIn1GDNodes | null): GD21095GDNode {
        this.jouter_GD21095GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_21095: string | null = null;

    jfields_GD21095GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_21095 = "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD21095GDNode_0(): GD21095GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(21095);
            this.jfields_GD21095GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21100)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21100)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21100)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21100)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21100)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode";
    }
    jouter_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(outer: GD0BuiltIn1GDNodes | null): GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
        this.jouter_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: string | null = null;

    jfields_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        jinit_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode_0(): GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(</xsl:text><xsl:value-of select="$node21119"/><xsl:text>);
            this.jfields_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD21267GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD21267GDNode";
    }
    jouter_GD21267GDNode: GD0BuiltIn1GDNodes | null = null;
    jwithOuter_GD21267GDNode(outer: GD0BuiltIn1GDNodes | null): GD21267GDNode {
        this.jouter_GD21267GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_21267: string | null = null;

    jfields_GD21267GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_21267 = "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD21267GDNode_0(): GD21267GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(21267);
            this.jfields_GD21267GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21272)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21290)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21272)).processIndex(index3); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21290)).processIndex(index3); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21272)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21290)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21272)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21290)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21272)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21290)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return false;
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GD1LayoutUtil
// import org.allbinary.game.canvas.GD1GDObjectsFactory
// import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDStrings
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.ArrayUtil
// import org.allbinary.game.layout.GDUtil

//selectedNodeIdSet=4
@global export class GD1BuiltIn0GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1BuiltIn0GDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1BuiltIn0GDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1BuiltIn0GDNodes.jclinitDone = true;
        GD1BuiltIn0GDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1BuiltIn0GDNodes.jclinit();
        return GD1BuiltIn0GDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1BuiltIn0GDNodes.jclinit();
        GD1BuiltIn0GDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1BuiltIn0GDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    imageResources: GD1SpecialAnimationImageResources | null = null;
    NODE_22250: GD22250GDNode | null = null;
    NODE_22424: GD22424GDNode | null = null;

    jfields_GD1BuiltIn0GDNodes(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.imageResources = GD1SpecialAnimationImageResources.getInstance();
    this.NODE_22250 = new GD22250GDNode().jwithOuter_GD22250GDNode(this).jinit_GD22250GDNode_0();
    this.NODE_22424 = new GD22424GDNode().jwithOuter_GD22424GDNode(this).jinit_GD22424GDNode_0();
    }
    

    static getInstance(): GD1BuiltIn0GDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1BuiltIn0GDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1BuiltIn0GDNodes().jinit_GD1BuiltIn0GDNodes_0(); if (JThrowable.pending !== null) return null; GD1BuiltIn0GDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1BuiltIn0GDNodes | null&gt;(GD1BuiltIn0GDNodes.instance);
    }
    

    jinit_GD1BuiltIn0GDNodes_0(): GD1BuiltIn0GDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1BuiltIn0GDNodes();
        return this;
    }
}

//BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD22250GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD22250GDNode";
    }
    jouter_GD22250GDNode: GD1BuiltIn0GDNodes | null = null;
    jwithOuter_GD22250GDNode(outer: GD1BuiltIn0GDNodes | null): GD22250GDNode {
        this.jouter_GD22250GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_22250: string | null = null;

    jfields_GD22250GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_22250 = "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD22250GDNode_0(): GD22250GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(22250);
            this.jfields_GD22250GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22255)).process()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22266)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22284)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22302)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22320)).process(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22338)).process(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22255)).processIndex(index3)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22266)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22284)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22302)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22320)).processIndex(index3); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22338)).processIndex(index3); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22255)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22266)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22284)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22302)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22320)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22338)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22255)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22266)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22284)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22302)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22320)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22338)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22255)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22266)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22284)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22302)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22320)).processReleased_0(); if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22338)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD22424GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD22424GDNode";
    }
    jouter_GD22424GDNode: GD1BuiltIn0GDNodes | null = null;
    jwithOuter_GD22424GDNode(outer: GD1BuiltIn0GDNodes | null): GD22424GDNode {
        this.jouter_GD22424GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_22424: string | null = null;

    jfields_GD22424GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_22424 = "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD22424GDNode_0(): GD22424GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(22424);
            this.jfields_GD22424GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22429)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22440)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22429)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22440)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22429)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22440)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GD1LayoutUtil
// import org.allbinary.game.canvas.GD1GDObjectsFactory
// import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDStrings
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.ArrayUtil
// import org.allbinary.game.layout.GDUtil

//selectedNodeIdSet=7
@global export class GD1BuiltIn1GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1BuiltIn1GDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1BuiltIn1GDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1BuiltIn1GDNodes.jclinitDone = true;
        GD1BuiltIn1GDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1BuiltIn1GDNodes.jclinit();
        return GD1BuiltIn1GDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1BuiltIn1GDNodes.jclinit();
        GD1BuiltIn1GDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1BuiltIn1GDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    imageResources: GD1SpecialAnimationImageResources | null = null;
    NODE_22357: GD22357GDNode | null = null;
    NODE_22387: GD22387GDNode | null = null;

    jfields_GD1BuiltIn1GDNodes(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.imageResources = GD1SpecialAnimationImageResources.getInstance();
    this.NODE_22357 = new GD22357GDNode().jwithOuter_GD22357GDNode(this).jinit_GD22357GDNode_0();
    this.NODE_22387 = new GD22387GDNode().jwithOuter_GD22387GDNode(this).jinit_GD22387GDNode_0();
    }
    

    static getInstance(): GD1BuiltIn1GDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1BuiltIn1GDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1BuiltIn1GDNodes().jinit_GD1BuiltIn1GDNodes_0(); if (JThrowable.pending !== null) return null; GD1BuiltIn1GDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1BuiltIn1GDNodes | null&gt;(GD1BuiltIn1GDNodes.instance);
    }
    

    jinit_GD1BuiltIn1GDNodes_0(): GD1BuiltIn1GDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1BuiltIn1GDNodes();
        return this;
    }
}

//BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD22357GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD22357GDNode";
    }
    jouter_GD22357GDNode: GD1BuiltIn1GDNodes | null = null;
    jwithOuter_GD22357GDNode(outer: GD1BuiltIn1GDNodes | null): GD22357GDNode {
        this.jouter_GD22357GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;

    jfields_GD22357GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
    }
        

        jinit_GD22357GDNode_0(): GD22357GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(22357);
            this.jfields_GD22357GDNode();
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@global export class GD22387GDNode extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.builtin.GD22387GDNode";
    }
    jouter_GD22387GDNode: GD1BuiltIn1GDNodes | null = null;
    jwithOuter_GD22387GDNode(outer: GD1BuiltIn1GDNodes | null): GD22387GDNode {
        this.jouter_GD22387GDNode = outer;
        return this;
    }
    nullUtil: NullUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    EVENT_AS_STRING_22387: string | null = null;

    jfields_GD22387GDNode(): void {
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.EVENT_AS_STRING_22387 = "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        jinit_GD22387GDNode_0(): GD22387GDNode {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(22387);
            this.jfields_GD22387GDNode();
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22392)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22406)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22392)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22406)).processGD(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22392)).processReleased_0()) { if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22406)).processReleased_0(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
