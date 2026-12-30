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
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/><xsl:call-template name="fragment45"/><xsl:call-template name="fragment46"/><xsl:call-template name="fragment47"/><xsl:call-template name="fragment48"/><xsl:call-template name="fragment49"/><xsl:call-template name="fragment50"/><xsl:call-template name="fragment51"/><xsl:call-template name="fragment52"/><xsl:call-template name="fragment53"/><xsl:call-template name="fragment54"/><xsl:call-template name="fragment55"/><xsl:call-template name="fragment56"/><xsl:call-template name="fragment57"/><xsl:call-template name="fragment58"/><xsl:call-template name="fragment59"/><xsl:call-template name="fragment60"/><xsl:call-template name="fragment61"/><xsl:call-template name="fragment62"/><xsl:call-template name="fragment63"/><xsl:call-template name="fragment64"/><xsl:call-template name="fragment65"/><xsl:call-template name="fragment66"/><xsl:call-template name="fragment67"/><xsl:call-template name="fragment68"/><xsl:call-template name="fragment69"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment70"/><xsl:call-template name="fragment71"/><xsl:call-template name="fragment72"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment73"/><xsl:call-template name="fragment74"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

//LayoutAction name=Phase1
::GD0Action0GDNodes &lt;- class(::JObject) {
    static jclassname = "GD0Action0GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Action0GDNodes"];
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    stringUtil = null;
    EMPTY_STRING = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    abeClientInformation = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;
    NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = null;
    NODE_17634 = null;
    NODE_17864 = null;
    NODE_17933 = null;
    NODE_18132 = null;
    NODE_18150 = null;
    NODE_18264 = null;
    NODE_18282 = null;
    NODE_18324 = null;
    NODE_18350 = null;
    NODE_18362 = null;
    NODE_18402 = null;
    NODE_18420 = null;
    NODE_18574 = null;
    NODE_18592 = null;
    NODE_18660 = null;
    NODE_18682 = null;
    NODE_18734 = null;
    NODE_18752 = null;
    NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = null;
    NODE_18842 = null;
    NODE_18860 = null;
    NODE_18993 = null;
    NODE_19011 = null;
    NODE_19052 = null;
    NODE_19113 = null;
    NODE_19190 = null;
    NODE_19592 = null;
    NODE_19620 = null;
    NODE_19634 = null;
    NODE_19833 = null;
    NODE_20010 = null;
    NODE_20072 = null;
    NODE_20094 = null;
    NODE_20182 = null;
    NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = null;
    NODE_20232 = null;
    NODE_20282 = null;
    NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = null;
    NODE_20392 = null;
    NODE_20580 = null;
    NODE_20641 = null;
    NODE_20673 = null;
    NODE_20810 = null;
    NODE_20901 = null;
    NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = null;
    NODE_21100 = null;
    NODE_21224 = null;
    NODE_21272 = null;
    NODE_21290 = null;

    function initFields_GD0Action0GDNodes() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdStrings = ::GDStrings.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globalResources = ::GDGlobalsGDResources.getInstance_0();
        this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
        this.scale = ::GD0LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = 1.0;
        this.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode_1(this);
        this.NODE_17634 = ::GD0Action0GDNodes_GD17634GDNode().jinit_GD0Action0GDNodes_GD17634GDNode_1(this);
        this.NODE_17864 = ::GD0Action0GDNodes_GD17864GDNode().jinit_GD0Action0GDNodes_GD17864GDNode_1(this);
        this.NODE_17933 = ::GD0Action0GDNodes_GD17933GDNode().jinit_GD0Action0GDNodes_GD17933GDNode_1(this);
        this.NODE_18132 = ::GD0Action0GDNodes_GD18132GDNode().jinit_GD0Action0GDNodes_GD18132GDNode_1(this);
        this.NODE_18150 = ::GD0Action0GDNodes_GD18150GDNode().jinit_GD0Action0GDNodes_GD18150GDNode_1(this);
        this.NODE_18264 = ::GD0Action0GDNodes_GD18264GDNode().jinit_GD0Action0GDNodes_GD18264GDNode_1(this);
        this.NODE_18282 = ::GD0Action0GDNodes_GD18282GDNode().jinit_GD0Action0GDNodes_GD18282GDNode_1(this);
        this.NODE_18324 = ::GD0Action0GDNodes_GD18324GDNode().jinit_GD0Action0GDNodes_GD18324GDNode_1(this);
        this.NODE_18350 = ::GD0Action0GDNodes_GD18350GDNode().jinit_GD0Action0GDNodes_GD18350GDNode_1(this);
        this.NODE_18362 = ::GD0Action0GDNodes_GD18362GDNode().jinit_GD0Action0GDNodes_GD18362GDNode_1(this);
        this.NODE_18402 = ::GD0Action0GDNodes_GD18402GDNode().jinit_GD0Action0GDNodes_GD18402GDNode_1(this);
        this.NODE_18420 = ::GD0Action0GDNodes_GD18420GDNode().jinit_GD0Action0GDNodes_GD18420GDNode_1(this);
        this.NODE_18574 = ::GD0Action0GDNodes_GD18574GDNode().jinit_GD0Action0GDNodes_GD18574GDNode_1(this);
        this.NODE_18592 = ::GD0Action0GDNodes_GD18592GDNode().jinit_GD0Action0GDNodes_GD18592GDNode_1(this);
        this.NODE_18660 = ::GD0Action0GDNodes_GD18660GDNode().jinit_GD0Action0GDNodes_GD18660GDNode_1(this);
        this.NODE_18682 = ::GD0Action0GDNodes_GD18682GDNode().jinit_GD0Action0GDNodes_GD18682GDNode_1(this);
        this.NODE_18734 = ::GD0Action0GDNodes_GD18734GDNode().jinit_GD0Action0GDNodes_GD18734GDNode_1(this);
        this.NODE_18752 = ::GD0Action0GDNodes_GD18752GDNode().jinit_GD0Action0GDNodes_GD18752GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode_1(this);
        this.NODE_18842 = ::GD0Action0GDNodes_GD18842GDNode().jinit_GD0Action0GDNodes_GD18842GDNode_1(this);
        this.NODE_18860 = ::GD0Action0GDNodes_GD18860GDNode().jinit_GD0Action0GDNodes_GD18860GDNode_1(this);
        this.NODE_18993 = ::GD0Action0GDNodes_GD18993GDNode().jinit_GD0Action0GDNodes_GD18993GDNode_1(this);
        this.NODE_19011 = ::GD0Action0GDNodes_GD19011GDNode().jinit_GD0Action0GDNodes_GD19011GDNode_1(this);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.NODE_19052 = ::GD0Action0GDNodes_GD19052GDNode().jinit_GD0Action0GDNodes_GD19052GDNode_1(this);
        this.NODE_19113 = ::GD0Action0GDNodes_GD19113GDNode().jinit_GD0Action0GDNodes_GD19113GDNode_1(this);
        this.NODE_19190 = ::GD0Action0GDNodes_GD19190GDNode().jinit_GD0Action0GDNodes_GD19190GDNode_1(this);
        this.NODE_19592 = ::GD0Action0GDNodes_GD19592GDNode().jinit_GD0Action0GDNodes_GD19592GDNode_1(this);
        this.NODE_19620 = ::GD0Action0GDNodes_GD19620GDNode().jinit_GD0Action0GDNodes_GD19620GDNode_1(this);
        this.NODE_19634 = ::GD0Action0GDNodes_GD19634GDNode().jinit_GD0Action0GDNodes_GD19634GDNode_1(this);
        this.NODE_19833 = ::GD0Action0GDNodes_GD19833GDNode().jinit_GD0Action0GDNodes_GD19833GDNode_1(this);
        this.NODE_20010 = ::GD0Action0GDNodes_GD20010GDNode().jinit_GD0Action0GDNodes_GD20010GDNode_1(this);
        this.NODE_20072 = ::GD0Action0GDNodes_GD20072GDNode().jinit_GD0Action0GDNodes_GD20072GDNode_1(this);
        this.NODE_20094 = ::GD0Action0GDNodes_GD20094GDNode().jinit_GD0Action0GDNodes_GD20094GDNode_1(this);
        this.NODE_20182 = ::GD0Action0GDNodes_GD20182GDNode().jinit_GD0Action0GDNodes_GD20182GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode_1(this);
        this.NODE_20232 = ::GD0Action0GDNodes_GD20232GDNode().jinit_GD0Action0GDNodes_GD20232GDNode_1(this);
        this.NODE_20282 = ::GD0Action0GDNodes_GD20282GDNode().jinit_GD0Action0GDNodes_GD20282GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode_1(this);
        this.NODE_20392 = ::GD0Action0GDNodes_GD20392GDNode().jinit_GD0Action0GDNodes_GD20392GDNode_1(this);
        this.NODE_20580 = ::GD0Action0GDNodes_GD20580GDNode().jinit_GD0Action0GDNodes_GD20580GDNode_1(this);
        this.NODE_20641 = ::GD0Action0GDNodes_GD20641GDNode().jinit_GD0Action0GDNodes_GD20641GDNode_1(this);
        this.NODE_20673 = ::GD0Action0GDNodes_GD20673GDNode().jinit_GD0Action0GDNodes_GD20673GDNode_1(this);
        this.NODE_20810 = ::GD0Action0GDNodes_GD20810GDNode().jinit_GD0Action0GDNodes_GD20810GDNode_1(this);
        this.NODE_20901 = ::GD0Action0GDNodes_GD20901GDNode().jinit_GD0Action0GDNodes_GD20901GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = ::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode().jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode_1(this);
        this.NODE_21100 = ::GD0Action0GDNodes_GD21100GDNode().jinit_GD0Action0GDNodes_GD21100GDNode_1(this);
        this.NODE_21224 = ::GD0Action0GDNodes_GD21224GDNode().jinit_GD0Action0GDNodes_GD21224GDNode_1(this);
        this.NODE_21272 = ::GD0Action0GDNodes_GD21272GDNode().jinit_GD0Action0GDNodes_GD21272GDNode_1(this);
        this.NODE_21290 = ::GD0Action0GDNodes_GD21290GDNode().jinit_GD0Action0GDNodes_GD21290GDNode_1(this);
    }

    function jinit_GD0Action0GDNodes_0() {
        if (::GD0Action0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0Action0GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Action0GDNodes();
        return this;
    }
    function staticGet_instance() {
        if (::GD0Action0GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0Action0GDNodes);
            if (!("GD0Action0GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0Action0GDNodes.instance"] &lt;- null;
                ::jstatic["GD0Action0GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Action0GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Action0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0Action0GDNodes);
        ::jstatic["GD0Action0GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Action0GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Action0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0Action0GDNodes);
        if ((::GD0Action0GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Action0GDNodes.staticSet_instance(::GD0Action0GDNodes().jinit_GD0Action0GDNodes_0());
        }
        return ::GD0Action0GDNodes.staticGet_instance();
    }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = "B: Action nodeId=N82666 - </xsl:text><xsl:value-of select="$node17130"/><xsl:text> type=ResetTimer parameters=,InvaderTimer,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17130"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.globals.InvaderTimerTimeDelayHelper.setStartTime_1(this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime);
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught0;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode() {
            ;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = "B: Action nodeId=N82680 - </xsl:text><xsl:value-of select="$node17144"/><xsl:text> type=ResetTimer parameters=,UFOTimer,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17144"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.globals.UFOTimerTimeDelayHelper.setStartTime_1(this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime);
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught1;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = "B: Action nodeId=N82730 - </xsl:text><xsl:value-of select="$node17194"/><xsl:text> type=ModVarScene parameters=invader1Count,=,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17194"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.invader1Count = 1;
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught2;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.invader1Count = 1;
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught3;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = "B: Action nodeId=N82748 - </xsl:text><xsl:value-of select="$node17212"/><xsl:text> type=ModVarScene parameters=invader2Count,=,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17212"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.invader2Count = 1;
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local e = jcaught4;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught4;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.invader2Count = 1;
            } catch (jcaught5v) {
                local jcaught5 = ::jcatch(jcaught5v);
                if (::jinstanceof(jcaught5, "Exception")) {
                    local e = jcaught5;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught5;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = "B: Action nodeId=N82766 - </xsl:text><xsl:value-of select="$node17230"/><xsl:text> type=ModVarScene parameters=invader3Count,=,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17230"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.invader3Count = 1;
            } catch (jcaught6v) {
                local jcaught6 = ::jcatch(jcaught6v);
                if (::jinstanceof(jcaught6, "Exception")) {
                    local e = jcaught6;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught6;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.invader3Count = 1;
            } catch (jcaught7v) {
                local jcaught7 = ::jcatch(jcaught7v);
                if (::jinstanceof(jcaught7, "Exception")) {
                    local e = jcaught7;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught7;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = "B: Action nodeId=N82820 - </xsl:text><xsl:value-of select="$node17284"/><xsl:text> type=ModVarScene parameters=enemyCount,=,24,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17284"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.enemyCount = 24;
            } catch (jcaught8v) {
                local jcaught8 = ::jcatch(jcaught8v);
                if (::jinstanceof(jcaught8, "Exception")) {
                    local e = jcaught8;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught8;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.enemyCount = 24;
            } catch (jcaught9v) {
                local jcaught9 = ::jcatch(jcaught9v);
                if (::jinstanceof(jcaught9, "Exception")) {
                    local e = jcaught9;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught9;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = "B: Action nodeId=N82838 - </xsl:text><xsl:value-of select="$node17302"/><xsl:text> type=ModVarScene parameters=bombCount,=,0,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17302"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.bombCount = 0;
            } catch (jcaught10v) {
                local jcaught10 = ::jcatch(jcaught10v);
                if (::jinstanceof(jcaught10, "Exception")) {
                    local e = jcaught10;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught10;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.bombCount = 0;
            } catch (jcaught11v) {
                local jcaught11 = ::jcatch(jcaught11v);
                if (::jinstanceof(jcaught11, "Exception")) {
                    local e = jcaught11;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught11;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = "B: Action nodeId=N82856 - </xsl:text><xsl:value-of select="$node17320"/><xsl:text> type=ModVarScene parameters=BOMB_MAX,=,4,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17320"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.BOMB_MAX = 4;
            } catch (jcaught12v) {
                local jcaught12 = ::jcatch(jcaught12v);
                if (::jinstanceof(jcaught12, "Exception")) {
                    local e = jcaught12;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught12;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.BOMB_MAX = 4;
            } catch (jcaught13v) {
                local jcaught13 = ::jcatch(jcaught13v);
                if (::jinstanceof(jcaught13, "Exception")) {
                    local e = jcaught13;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught13;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=2 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = "B: Action nodeId=N82957 - </xsl:text><xsl:value-of select="$node17421"/><xsl:text> type=SetX parameters=Left,=,0,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17421"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local LeftGDGameLayerList = this.globals.LeftGDGameLayerList;
                local size2 = LeftGDGameLayerList.size_0();
                local LeftGDGameLayer = null;
                local Left = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    LeftGDGameLayer = LeftGDGameLayerList.get_1(index2);
                    Left = LeftGDGameLayer.gdObject;
                    Left.setX_1(0);
                    LeftGDGameLayer.updatePosition_0();
                }
            } catch (jcaught14v) {
                local jcaught14 = ::jcatch(jcaught14v);
                if (::jinstanceof(jcaught14, "Exception")) {
                    local e = jcaught14;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught14;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local LeftGDGameLayer = gameLayerArray[10];
                local Left = LeftGDGameLayer.gdObject;
                Left.setX_1(0);
                LeftGDGameLayer.updatePosition_0();
            } catch (jcaught15v) {
                local jcaught15 = ::jcatch(jcaught15v);
                if (::jinstanceof(jcaught15, "Exception")) {
                    local e = jcaught15;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught15;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=2 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = "B: Action nodeId=N83020 - </xsl:text><xsl:value-of select="$node17484"/><xsl:text> type=SetY parameters=Right,=,this.gdUtil.SceneWindowHeight() - Right.Height(null),";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17484"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local RightGDGameLayerList = this.globals.RightGDGameLayerList;
                local size2 = RightGDGameLayerList.size_0();
                local RightGDGameLayer = null;
                local Right = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    RightGDGameLayer = RightGDGameLayerList.get_1(index2);
                    Right = RightGDGameLayer.gdObject;
                    Right.setY_1(::jint(this.gdUtil.SceneWindowHeight_0() - Right.Height_1(null)));
                    RightGDGameLayer.updatePosition_0();
                }
            } catch (jcaught16v) {
                local jcaught16 = ::jcatch(jcaught16v);
                if (::jinstanceof(jcaught16, "Exception")) {
                    local e = jcaught16;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught16;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local RightGDGameLayer = gameLayerArray[11];
                local Right = RightGDGameLayer.gdObject;
                Right.setY_1(::jint(this.gdUtil.SceneWindowHeight_0() - Right.Height_1(null)));
                RightGDGameLayer.updatePosition_0();
            } catch (jcaught17v) {
                local jcaught17 = ::jcatch(jcaught17v);
                if (::jinstanceof(jcaught17, "Exception")) {
                    local e = jcaught17;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught17;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=5 conditionEventPosition=2 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = "B: Action nodeId=N83047 - </xsl:text><xsl:value-of select="$node17511"/><xsl:text> type=SetX parameters=Fire,=,this.gdUtil.SceneWindowWidth() - Fire.Width(null),";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17511"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local FireGDGameLayerList = this.globals.FireGDGameLayerList;
                local size2 = FireGDGameLayerList.size_0();
                local FireGDGameLayer = null;
                local Fire = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    FireGDGameLayer = FireGDGameLayerList.get_1(index2);
                    Fire = FireGDGameLayer.gdObject;
                    Fire.setX_1(::jint(this.gdUtil.SceneWindowWidth_0() - Fire.Width_1(null)));
                    FireGDGameLayer.updatePosition_0();
                }
            } catch (jcaught18v) {
                local jcaught18 = ::jcatch(jcaught18v);
                if (::jinstanceof(jcaught18, "Exception")) {
                    local e = jcaught18;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught18;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local FireGDGameLayer = gameLayerArray[12];
                local Fire = FireGDGameLayer.gdObject;
                Fire.setX_1(::jint(this.gdUtil.SceneWindowWidth_0() - Fire.Width_1(null)));
                FireGDGameLayer.updatePosition_0();
            } catch (jcaught19v) {
                local jcaught19 = ::jcatch(jcaught19v);
                if (::jinstanceof(jcaught19, "Exception")) {
                    local e = jcaught19;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught19;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=6 conditionEventPosition=2 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = "B: Action nodeId=N83110 - </xsl:text><xsl:value-of select="$node17574"/><xsl:text> type=SetY parameters=Ship,=,this.gdUtil.SceneWindowHeight() - Ship.Height(null) - (this.gdUtil.SceneWindowHeight() / 10),";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17574"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                local size2 = ShipGDGameLayerList.size_0();
                local ShipGDGameLayer = null;
                local Ship = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    ShipGDGameLayer = ShipGDGameLayerList.get_1(index2);
                    Ship = ShipGDGameLayer.gdObject;
                    Ship.setY_1(::jint(::jint(this.gdUtil.SceneWindowHeight_0() - Ship.Height_1(null)) - ((this.gdUtil.SceneWindowHeight_0() / 10))));
                    ShipGDGameLayer.updatePosition_0();
                }
            } catch (jcaught20v) {
                local jcaught20 = ::jcatch(jcaught20v);
                if (::jinstanceof(jcaught20, "Exception")) {
                    local e = jcaught20;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught20;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local ShipGDGameLayer = gameLayerArray[7];
                local Ship = ShipGDGameLayer.gdObject;
                Ship.setY_1(::jint(::jint(this.gdUtil.SceneWindowHeight_0() - Ship.Height_1(null)) - ((this.gdUtil.SceneWindowHeight_0() / 10))));
                ShipGDGameLayer.updatePosition_0();
            } catch (jcaught21v) {
                local jcaught21 = ::jcatch(jcaught21v);
                if (::jinstanceof(jcaught21, "Exception")) {
                    local e = jcaught21;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught21;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=8 conditionEventPosition=2 
::GD0Action0GDNodes_GD17634GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD17634GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17634 = null;

    function initFields_GD0Action0GDNodes_GD17634GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17634 = "B: Action nodeId=N83170 - 17634 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,LandscapeBases,0,0,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD17634GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17634);
            this.initFields_GD0Action0GDNodes_GD17634GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdLayoutGDNodes = ::GD0SpecialAnimationExternalLayoutGDNodes.getInstance_0();
            local LAYOUT = "LandscapeBases";
            local size = gdLayoutGDNodes.layoutNameList.size_0();
            local key = null;
            local index = 0;
            while ((index &lt; size)) {
                key = gdLayoutGDNodes.layoutNameList.get_1(index);
                if ((::jcall(this.tsUtil, "compareTo_2", key, LAYOUT) == 0)) {
                    break;
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            local layoutGDNode = gdLayoutGDNodes.layoutGDNodeList.get_1(index);
            layoutGDNode.process_0();
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return this.process_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=12 
::GD0Action0GDNodes_GD17864GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD17864GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17864 = null;

    function initFields_GD0Action0GDNodes_GD17864GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17864 = "B: Action nodeId=N83400 - 17864 type=ResizableCapability::ResizableBehavior::SetSize parameters=Background,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,";
    }
        

        function jinit_GD0Action0GDNodes_GD17864GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17864);
            this.initFields_GD0Action0GDNodes_GD17864GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local BackgroundGDGameLayerList = this.globals.BackgroundGDGameLayerList;
                local size = BackgroundGDGameLayerList.size_0();
                local BackgroundGDGameLayer = null;
                local Background = null;
                for (local index = 0; (index &lt; size); index++) {
                    BackgroundGDGameLayer = BackgroundGDGameLayerList.get_1(index);
                    Background = BackgroundGDGameLayer.gdObject;
                    Background.updateSize_2(::jint(this.gdUtil.SceneWindowWidth_0() + 30), ::jint(this.gdUtil.SceneWindowHeight_0() + 30));
                    BackgroundGDGameLayer.updateSize_0();
                    BackgroundGDGameLayer.setScalable_0();
                    BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            } catch (jcaught22v) {
                local jcaught22 = ::jcatch(jcaught22v);
                if (::jinstanceof(jcaught22, "Exception")) {
                    local e = jcaught22;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17864), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught22;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            ::GDNode.processStats_0.call(this);
            try {
                local BackgroundGDGameLayerList = this.globals.BackgroundGDGameLayerList;
                local BackgroundGDGameLayer = BackgroundGDGameLayerList.get_1(index);
                local Background = BackgroundGDGameLayer.gdObject;
                Background.updateSize_2(::jint(this.gdUtil.SceneWindowWidth_0() + 30), ::jint(this.gdUtil.SceneWindowHeight_0() + 30));
                BackgroundGDGameLayer.updateSize_0();
                BackgroundGDGameLayer.setScalable_0();
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            } catch (jcaught23v) {
                local jcaught23 = ::jcatch(jcaught23v);
                if (::jinstanceof(jcaught23, "Exception")) {
                    local e = jcaught23;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17864), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught23;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BackgroundGDGameLayer = gameLayerArray[8];
                local Background = BackgroundGDGameLayer.gdObject;
                Background.updateSize_2(::jint(this.gdUtil.SceneWindowWidth_0() + 30), ::jint(this.gdUtil.SceneWindowHeight_0() + 30));
                BackgroundGDGameLayer.updateSize_0();
                BackgroundGDGameLayer.setScalable_0();
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            } catch (jcaught24v) {
                local jcaught24 = ::jcatch(jcaught24v);
                if (::jinstanceof(jcaught24, "Exception")) {
                    local e = jcaught24;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17864), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught24;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=12 
::GD0Action0GDNodes_GD17933GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD17933GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17933 = null;

    function initFields_GD0Action0GDNodes_GD17933GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17933 = "B: Action nodeId=N83469 - 17933 type=SetX parameters=Base,+,75,";
    }
        

        function jinit_GD0Action0GDNodes_GD17933GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17933);
            this.initFields_GD0Action0GDNodes_GD17933GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local BaseGDGameLayerList = this.globals.BaseGDGameLayerList;
                local size2 = BaseGDGameLayerList.size_0();
                local BaseGDGameLayer = null;
                local Base = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    BaseGDGameLayer = BaseGDGameLayerList.get_1(index2);
                    Base = BaseGDGameLayer.gdObject;
                    Base.setX_1(::jint(Base.xP + 75));
                    BaseGDGameLayer.updatePosition_0();
                }
            } catch (jcaught25v) {
                local jcaught25 = ::jcatch(jcaught25v);
                if (::jinstanceof(jcaught25, "Exception")) {
                    local e = jcaught25;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17933), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught25;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local BaseGDGameLayer = gameLayerArray[19];
                local Base = BaseGDGameLayer.gdObject;
                Base.setX_1(::jint(Base.xP + 75));
                BaseGDGameLayer.updatePosition_0();
            } catch (jcaught26v) {
                local jcaught26 = ::jcatch(jcaught26v);
                if (::jinstanceof(jcaught26, "Exception")) {
                    local e = jcaught26;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17933), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught26;
                }
            }
            return true;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
::GD0Action0GDNodes_GD18132GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18132GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18132 = null;
    __W = null;

    function initFields_GD0Action0GDNodes_GD18132GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18132 = "B: Action nodeId=N83668 - 18132 type=ModVarGlobalTxt parameters=player_hold_num0_key,=,w,";
            this.__W = "w";
    }
        

        function jinit_GD0Action0GDNodes_GD18132GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18132);
            this.initFields_GD0Action0GDNodes_GD18132GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.player_hold_num0_key = this.__W;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                this.gameGlobals.player_hold_num0_key = "w";
            } catch (jcaught27v) {
                local jcaught27 = ::jcatch(jcaught27v);
                if (::jinstanceof(jcaught27, "Exception")) {
                    local e = jcaught27;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18132), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught27;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
::GD0Action0GDNodes_GD18150GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18150GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18150 = null;
    __D = null;

    function initFields_GD0Action0GDNodes_GD18150GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18150 = "B: Action nodeId=N83686 - 18150 type=ModVarGlobalTxt parameters=player_turnright_key,=,d,";
            this.__D = "d";
    }
        

        function jinit_GD0Action0GDNodes_GD18150GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18150);
            this.initFields_GD0Action0GDNodes_GD18150GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.player_turnright_key = this.__D;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                this.gameGlobals.player_turnright_key = "d";
            } catch (jcaught28v) {
                local jcaught28 = ::jcatch(jcaught28v);
                if (::jinstanceof(jcaught28, "Exception")) {
                    local e = jcaught28;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18150), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught28;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=5 conditionEventPosition= 
::GD0Action0GDNodes_GD18264GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18264GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18264 = null;

    function initFields_GD0Action0GDNodes_GD18264GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18264 = "B: Action nodeId=N83800 - 18264 type=SetNumberVariable parameters=controlsTimeoutTime,=,gameTickTimeDelayHelper.startTime,";
    }
        

        function jinit_GD0Action0GDNodes_GD18264GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18264);
            this.initFields_GD0Action0GDNodes_GD18264GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            this.gameGlobals.controlsTimeoutTime = this.gameTickTimeDelayHelper.startTime;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                this.gameGlobals.controlsTimeoutTime = this.gameTickTimeDelayHelper.startTime;
            } catch (jcaught29v) {
                local jcaught29 = ::jcatch(jcaught29v);
                if (::jinstanceof(jcaught29, "Exception")) {
                    local e = jcaught29;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18264), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught29;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=5 conditionEventPosition= 
::GD0Action0GDNodes_GD18282GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18282GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18282 = null;

    function initFields_GD0Action0GDNodes_GD18282GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18282 = "B: Action nodeId=N83818 - 18282 type=SetX parameters=Fire,=,this.gdUtil.SceneWindowWidth() - Fire.Width(null),";
    }
        

        function jinit_GD0Action0GDNodes_GD18282GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18282);
            this.initFields_GD0Action0GDNodes_GD18282GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local FireGDGameLayerList = this.globals.FireGDGameLayerList;
                local size2 = FireGDGameLayerList.size_0();
                local FireGDGameLayer = null;
                local Fire = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    FireGDGameLayer = FireGDGameLayerList.get_1(index2);
                    Fire = FireGDGameLayer.gdObject;
                    Fire.setX_1(::jint(this.gdUtil.SceneWindowWidth_0() - Fire.Width_1(null)));
                    FireGDGameLayer.updatePosition_0();
                }
            } catch (jcaught30v) {
                local jcaught30 = ::jcatch(jcaught30v);
                if (::jinstanceof(jcaught30, "Exception")) {
                    local e = jcaught30;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18282), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught30;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local FireGDGameLayerList = this.globals.FireGDGameLayerList;
                if ((FireGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local FireGDGameLayer = FireGDGameLayerList.get_1(0);
                local Fire = FireGDGameLayer.gdObject;
                Fire.setX_1(::jint(this.gdUtil.SceneWindowWidth_0() - Fire.Width_1(null)));
                FireGDGameLayer.updatePosition_0();
            } catch (jcaught31v) {
                local jcaught31 = ::jcatch(jcaught31v);
                if (::jinstanceof(jcaught31, "Exception")) {
                    local e = jcaught31;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18282), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught31;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
::GD0Action0GDNodes_GD18324GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18324GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18324 = null;

    function initFields_GD0Action0GDNodes_GD18324GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            this.ACTION_AS_STRING_18324 = "B: Action nodeId=N83860 - 18324 type=HideLayer parameters=,Overlay,";
    }
        

        function jinit_GD0Action0GDNodes_GD18324GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18324);
            this.initFields_GD0Action0GDNodes_GD18324GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught32v) {
                local jcaught32 = ::jcatch(jcaught32v);
                if (::jinstanceof(jcaught32, "Exception")) {
                    local e = jcaught32;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18324), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught32;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
::GD0Action0GDNodes_GD18350GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18350GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18350 = null;

    function initFields_GD0Action0GDNodes_GD18350GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18350 = "B: Action nodeId=N83886 - 18350 type=Hide parameters=Right,";
    }
        

        function jinit_GD0Action0GDNodes_GD18350GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18350);
            this.initFields_GD0Action0GDNodes_GD18350GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.RightGDGameLayerList;
            local size2 = gdGameLayerList.size_0();
            local gdGameLayer = null;
            for (local index2 = 0; (index2 &lt; size2); index2++) {
                gdGameLayer = gdGameLayerList.get_1(index2);
                gdGameLayer.setVisible_1(false);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processIndexStats_1.call(this, index3);
            local gdGameLayerList = this.globals.RightGDGameLayerList;
            local gdGameLayer = gdGameLayerList.get_1(index3);
            gdGameLayer.setVisible_1(false);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local RightGDGameLayerList = this.globals.RightGDGameLayerList;
                if ((RightGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local RightGDGameLayer = RightGDGameLayerList.get_1(0);
                local Right = RightGDGameLayer.gdObject;
                RightGDGameLayer.setVisible_1(false);
            } catch (jcaught33v) {
                local jcaught33 = ::jcatch(jcaught33v);
                if (::jinstanceof(jcaught33, "Exception")) {
                    local e = jcaught33;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18350), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught33;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
::GD0Action0GDNodes_GD18362GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18362GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18362 = null;

    function initFields_GD0Action0GDNodes_GD18362GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18362 = "B: Action nodeId=N83898 - 18362 type=Hide parameters=Fire,";
    }
        

        function jinit_GD0Action0GDNodes_GD18362GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18362);
            this.initFields_GD0Action0GDNodes_GD18362GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.FireGDGameLayerList;
            local size2 = gdGameLayerList.size_0();
            local gdGameLayer = null;
            for (local index2 = 0; (index2 &lt; size2); index2++) {
                gdGameLayer = gdGameLayerList.get_1(index2);
                gdGameLayer.setVisible_1(false);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processIndexStats_1.call(this, index3);
            local gdGameLayerList = this.globals.FireGDGameLayerList;
            local gdGameLayer = gdGameLayerList.get_1(index3);
            gdGameLayer.setVisible_1(false);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local FireGDGameLayerList = this.globals.FireGDGameLayerList;
                if ((FireGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local FireGDGameLayer = FireGDGameLayerList.get_1(0);
                local Fire = FireGDGameLayer.gdObject;
                FireGDGameLayer.setVisible_1(false);
            } catch (jcaught34v) {
                local jcaught34 = ::jcatch(jcaught34v);
                if (::jinstanceof(jcaught34, "Exception")) {
                    local e = jcaught34;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18362), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught34;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
::GD0Action0GDNodes_GD18402GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18402GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18402 = null;

    function initFields_GD0Action0GDNodes_GD18402GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18402 = "B: Action nodeId=N83938 - 18402 type=MettreX parameters=Invader1,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),";
    }
        

        function jinit_GD0Action0GDNodes_GD18402GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18402);
            this.initFields_GD0Action0GDNodes_GD18402GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Invader1GDGameLayerList = this.globals.Invader1GDGameLayerList;
                local size2 = Invader1GDGameLayerList.size_0();
                local Invader1GDGameLayer = null;
                local Invader1 = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Invader1GDGameLayer = Invader1GDGameLayerList.get_1(index2);
                    Invader1 = Invader1GDGameLayer.gdObject;
                    Invader1.setX_1((Invader1.xP + (20 * this.gdUtil.Variable_1(this.globals.enemyDirection))));
                    Invader1GDGameLayer.updatePosition_0();
                }
            } catch (jcaught35v) {
                local jcaught35 = ::jcatch(jcaught35v);
                if (::jinstanceof(jcaught35, "Exception")) {
                    local e = jcaught35;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18402), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught35;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Invader1GDGameLayer = gameLayerArray[4];
                local Invader1 = Invader1GDGameLayer.gdObject;
                Invader1.setX_1((Invader1.xP + (20 * this.gdUtil.Variable_1(this.globals.enemyDirection))));
                Invader1GDGameLayer.updatePosition_0();
            } catch (jcaught36v) {
                local jcaught36 = ::jcatch(jcaught36v);
                if (::jinstanceof(jcaught36, "Exception")) {
                    local e = jcaught36;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18402), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught36;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
::GD0Action0GDNodes_GD18420GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18420GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18420 = null;

    function initFields_GD0Action0GDNodes_GD18420GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18420 = "B: Action nodeId=N83956 - 18420 type=MettreY parameters=Invader1,=,24 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),";
    }
        

        function jinit_GD0Action0GDNodes_GD18420GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18420);
            this.initFields_GD0Action0GDNodes_GD18420GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Invader1GDGameLayerList = this.globals.Invader1GDGameLayerList;
                local size2 = Invader1GDGameLayerList.size_0();
                local Invader1GDGameLayer = null;
                local Invader1 = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Invader1GDGameLayer = Invader1GDGameLayerList.get_1(index2);
                    Invader1 = Invader1GDGameLayer.gdObject;
                    Invader1.setY_1((24 + ((20 * this.gdUtil.Variable_1(this.globals.enemyRow)))));
                    Invader1GDGameLayer.updatePosition_0();
                }
            } catch (jcaught37v) {
                local jcaught37 = ::jcatch(jcaught37v);
                if (::jinstanceof(jcaught37, "Exception")) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                    local e = jcaught37;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18420), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught37;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Invader1GDGameLayer = gameLayerArray[4];
                local Invader1 = Invader1GDGameLayer.gdObject;
                Invader1.setY_1((24 + ((20 * this.gdUtil.Variable_1(this.globals.enemyRow)))));
                Invader1GDGameLayer.updatePosition_0();
            } catch (jcaught38v) {
                local jcaught38 = ::jcatch(jcaught38v);
                if (::jinstanceof(jcaught38, "Exception")) {
                    local e = jcaught38;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18420), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught38;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
::GD0Action0GDNodes_GD18574GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18574GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18574 = null;

    function initFields_GD0Action0GDNodes_GD18574GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18574 = "B: Action nodeId=N84110 - 18574 type=MettreY parameters=Invader2,=,88 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),";
    }
        

        function jinit_GD0Action0GDNodes_GD18574GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18574);
            this.initFields_GD0Action0GDNodes_GD18574GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Invader2GDGameLayerList = this.globals.Invader2GDGameLayerList;
                local size2 = Invader2GDGameLayerList.size_0();
                local Invader2GDGameLayer = null;
                local Invader2 = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Invader2GDGameLayer = Invader2GDGameLayerList.get_1(index2);
                    Invader2 = Invader2GDGameLayer.gdObject;
                    Invader2.setY_1((88 + ((20 * this.gdUtil.Variable_1(this.globals.enemyRow)))));
                    Invader2GDGameLayer.updatePosition_0();
                }
            } catch (jcaught39v) {
                local jcaught39 = ::jcatch(jcaught39v);
                if (::jinstanceof(jcaught39, "Exception")) {
                    local e = jcaught39;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18574), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught39;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Invader2GDGameLayer = gameLayerArray[5];
                local Invader2 = Invader2GDGameLayer.gdObject;
                Invader2.setY_1((88 + ((20 * this.gdUtil.Variable_1(this.globals.enemyRow)))));
                Invader2GDGameLayer.updatePosition_0();
            } catch (jcaught40v) {
                local jcaught40 = ::jcatch(jcaught40v);
                if (::jinstanceof(jcaught40, "Exception")) {
                    local e = jcaught40;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18574), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught40;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
::GD0Action0GDNodes_GD18592GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18592GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18592 = null;

    function initFields_GD0Action0GDNodes_GD18592GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18592 = "B: Action nodeId=N84128 - 18592 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),";
    }
        

        function jinit_GD0Action0GDNodes_GD18592GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18592);
            this.initFields_GD0Action0GDNodes_GD18592GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                { let jso1 = this.globals; jso1.randomValue = this.gdUtil.Random_1(30) };
            } catch (jcaught41v) {
                local jcaught41 = ::jcatch(jcaught41v);
                if (::jinstanceof(jcaught41, "Exception")) {
                    local e = jcaught41;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18592), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught41;
                }
            }
            return true;
        }
        
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>
        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader2GDGameLayer = gameLayerArray[5];
                local Invader2 = Invader2GDGameLayer.gdObject;
                { let jso1 = this.globals; jso1.randomValue = this.gdUtil.Random_1(30) };
            } catch (jcaught42v) {
                local jcaught42 = ::jcatch(jcaught42v);
                if (::jinstanceof(jcaught42, "Exception")) {
                    local e = jcaught42;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18592), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught42;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
::GD0Action0GDNodes_GD18660GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18660GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18660 = null;
    createdGameLayer = null;

    function initFields_GD0Action0GDNodes_GD18660GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18660 = "B: Action nodeId=N84196 - 18660 type=Create parameters=,Bomb,Invader2.X() + (Invader2.Width(null) / 2),Invader2.Y(),,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action0GDNodes_GD18660GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18660);
            this.initFields_GD0Action0GDNodes_GD18660GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader2GDGameLayer = gameLayerArray[5];
            local Invader2 = Invader2GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader2.X_0() + ((Invader2.Width_1(null) / 2))), Invader2.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader2GDGameLayer = gameLayerArray[5];
            local Invader2 = Invader2GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader2.X_0() + ((Invader2.Width_1(null) / 2))), Invader2.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local BombGDGameLayer = null;
            if ((this.globals.BombCacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[16] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[16] = 0;
                }
                BombGDGameLayer = this.resources.BombGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.BOMB_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[16]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                this.gameGlobals.creationIndex[16] = ::jint(this.gameGlobals.creationIndex[16] + 1);
            } else {
                BombGDGameLayer = this.globals.BombCacheGDGameLayerList.removeAt_1(0);
                BombGDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer;
            BombGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.BombGDGameLayerList.add_1(BombGDGameLayer);
            this.createdGameLayer = BombGDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local Invader2GDGameLayer = gameLayerArray[5];
            local Invader2 = Invader2GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader2.X_0() + ((Invader2.Width_1(null) / 2))), Invader2.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader2GDGameLayer = gameLayerArray[5];
                local Invader2 = Invader2GDGameLayer.gdObject;
                local BombGDGameLayerList = this.globals.BombGDGameLayerList;
                local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
                Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader2.X_0() + ((Invader2.Width_1(null) / 2))), Invader2.Y_0(), 6);
                this.processCreateWithGDObject_1(Bomb);
            } catch (jcaught43v) {
                local jcaught43 = ::jcatch(jcaught43v);
                if (::jinstanceof(jcaught43, "Exception")) {
                    local e = jcaught43;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18660), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught43;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local BombGDGameLayer = this.createdGameLayer;
                BombGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert_1(BombGDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
::GD0Action0GDNodes_GD18682GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18682GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18682 = null;

    function initFields_GD0Action0GDNodes_GD18682GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18682 = "B: Action nodeId=N84218 - 18682 type=ModVarScene parameters=bombCount,+,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD18682GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18682);
            this.initFields_GD0Action0GDNodes_GD18682GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.bombCount += (this.globals.bombCount &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught44v) {
                local jcaught44 = ::jcatch(jcaught44v);
                if (::jinstanceof(jcaught44, "Exception")) {
                    local e = jcaught44;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18682), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught44;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader2GDGameLayer = gameLayerArray[5];
                local Invader2 = Invader2GDGameLayer.gdObject;
                this.globals.bombCount += (this.globals.bombCount &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught45v) {
                local jcaught45 = ::jcatch(jcaught45v);
                if (::jinstanceof(jcaught45, "Exception")) {
                    local e = jcaught45;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18682), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught45;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
::GD0Action0GDNodes_GD18734GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18734GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18734 = null;

    function initFields_GD0Action0GDNodes_GD18734GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18734 = "B: Action nodeId=N84270 - 18734 type=MettreY parameters=Invader3,=,152 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),";
    }
        

        function jinit_GD0Action0GDNodes_GD18734GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18734);
            this.initFields_GD0Action0GDNodes_GD18734GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Invader3GDGameLayerList = this.globals.Invader3GDGameLayerList;
                local size2 = Invader3GDGameLayerList.size_0();
                local Invader3GDGameLayer = null;
                local Invader3 = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Invader3GDGameLayer = Invader3GDGameLayerList.get_1(index2);
                    Invader3 = Invader3GDGameLayer.gdObject;
                    Invader3.setY_1((152 + ((20 * this.gdUtil.Variable_1(this.globals.enemyRow)))));
                    Invader3GDGameLayer.updatePosition_0();
                }
            } catch (jcaught46v) {
                local jcaught46 = ::jcatch(jcaught46v);
                if (::jinstanceof(jcaught46, "Exception")) {
                    local e = jcaught46;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18734), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught46;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Invader3GDGameLayer = gameLayerArray[6];
                local Invader3 = Invader3GDGameLayer.gdObject;
                Invader3.setY_1((152 + ((20 * this.gdUtil.Variable_1(this.globals.enemyRow)))));
                Invader3GDGameLayer.updatePosition_0();
            } catch (jcaught47v) {
                local jcaught47 = ::jcatch(jcaught47v);
                if (::jinstanceof(jcaught47, "Exception")) {
                    local e = jcaught47;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18734), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught47;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
::GD0Action0GDNodes_GD18752GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18752GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18752 = null;

    function initFields_GD0Action0GDNodes_GD18752GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18752 = "B: Action nodeId=N84288 - 18752 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),";
    }
        

        function jinit_GD0Action0GDNodes_GD18752GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18752);
            this.initFields_GD0Action0GDNodes_GD18752GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                { let jso1 = this.globals; jso1.randomValue = this.gdUtil.Random_1(30) };
            } catch (jcaught48v) {
                local jcaught48 = ::jcatch(jcaught48v);
                if (::jinstanceof(jcaught48, "Exception")) {
                    local e = jcaught48;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18752), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught48;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader3GDGameLayer = gameLayerArray[6];
                local Invader3 = Invader3GDGameLayer.gdObject;
                { let jso1 = this.globals; jso1.randomValue = this.gdUtil.Random_1(30) };
            } catch (jcaught49v) {
                local jcaught49 = ::jcatch(jcaught49v);
                if (::jinstanceof(jcaught49, "Exception")) {
                    local e = jcaught49;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18752), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught49;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = null;
    createdGameLayer = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = "B: Action nodeId=N84356 - </xsl:text><xsl:value-of select="$node18820"/><xsl:text> type=Create parameters=,Bomb,Invader3.X() + (Invader3.Width(null) / 2),Invader3.Y(),,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node18820"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader3GDGameLayer = gameLayerArray[6];
            local Invader3 = Invader3GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader3.X_0() + ((Invader3.Width_1(null) / 2))), Invader3.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader3GDGameLayer = gameLayerArray[6];
            local Invader3 = Invader3GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader3.X_0() + ((Invader3.Width_1(null) / 2))), Invader3.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local BombGDGameLayer = null;
            if ((this.globals.BombCacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[16] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[16] = 0;
                }
                BombGDGameLayer = this.resources.BombGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.BOMB_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[16]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                this.gameGlobals.creationIndex[16] = ::jint(this.gameGlobals.creationIndex[16] + 1);
            } else {
                BombGDGameLayer = this.globals.BombCacheGDGameLayerList.removeAt_1(0);
                BombGDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer;
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>            BombGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.BombGDGameLayerList.add_1(BombGDGameLayer);
            this.createdGameLayer = BombGDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local Invader3GDGameLayer = gameLayerArray[6];
            local Invader3 = Invader3GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader3.X_0() + ((Invader3.Width_1(null) / 2))), Invader3.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader3GDGameLayer = gameLayerArray[6];
                local Invader3 = Invader3GDGameLayer.gdObject;
                local BombGDGameLayerList = this.globals.BombGDGameLayerList;
                local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
                Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader3.X_0() + ((Invader3.Width_1(null) / 2))), Invader3.Y_0(), 6);
                this.processCreateWithGDObject_1(Bomb);
            } catch (jcaught50v) {
                local jcaught50 = ::jcatch(jcaught50v);
                if (::jinstanceof(jcaught50, "Exception")) {
                    local e = jcaught50;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught50;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local BombGDGameLayer = this.createdGameLayer;
                BombGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert_1(BombGDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
::GD0Action0GDNodes_GD18842GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18842GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18842 = null;

    function initFields_GD0Action0GDNodes_GD18842GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18842 = "B: Action nodeId=N84378 - 18842 type=ModVarScene parameters=bombCount,+,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD18842GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18842);
            this.initFields_GD0Action0GDNodes_GD18842GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.bombCount += (this.globals.bombCount &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught51v) {
                local jcaught51 = ::jcatch(jcaught51v);
                if (::jinstanceof(jcaught51, "Exception")) {
                    local e = jcaught51;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18842), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught51;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader3GDGameLayer = gameLayerArray[6];
                local Invader3 = Invader3GDGameLayer.gdObject;
                this.globals.bombCount += (this.globals.bombCount &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught52v) {
                local jcaught52 = ::jcatch(jcaught52v);
                if (::jinstanceof(jcaught52, "Exception")) {
                    local e = jcaught52;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18842), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught52;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
::GD0Action0GDNodes_GD18860GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18860GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18860 = null;

    function initFields_GD0Action0GDNodes_GD18860GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            this.ACTION_AS_STRING_18860 = "B: Action nodeId=N84396 - 18860 type=PlaySoundOnChannel parameters=,bomb_laserretro_003.ogg,3,30,100,,";
    }
        

        function jinit_GD0Action0GDNodes_GD18860GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18860);
            this.initFields_GD0Action0GDNodes_GD18860GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDBombLaserretro003Sound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[3], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[3].add_1(sound);
                }
                player.start_0();
            } catch (jcaught53v) {
                local jcaught53 = ::jcatch(jcaught53v);
                if (::jinstanceof(jcaught53, "Exception")) {
                    local e = jcaught53;
                this.logUtil.put_4(this.ACTION_AS_STRING_18860, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught53;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught54v) {
                local jcaught54 = ::jcatch(jcaught54v);
                if (::jinstanceof(jcaught54, "Exception")) {
                    local e = jcaught54;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18860), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught54;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=6 
::GD0Action0GDNodes_GD18993GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD18993GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18993 = null;

    function initFields_GD0Action0GDNodes_GD18993GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18993 = "B: Action nodeId=N84529 - 18993 type=ModVarScene parameters=enemyDirection,=,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD18993GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18993);
            this.initFields_GD0Action0GDNodes_GD18993GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.enemyDirection = 1;
            } catch (jcaught55v) {
                local jcaught55 = ::jcatch(jcaught55v);
                if (::jinstanceof(jcaught55, "Exception")) {
                    local e = jcaught55;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18993), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught55;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local EnemyGDGameLayer = gameLayerArray[0];
                local Enemy = EnemyGDGameLayer.gdObject;
                this.globals.enemyDirection = 1;
            } catch (jcaught56v) {
                local jcaught56 = ::jcatch(jcaught56v);
                if (::jinstanceof(jcaught56, "Exception")) {
                    local e = jcaught56;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18993), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught56;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=6 
::GD0Action0GDNodes_GD19011GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD19011GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19011 = null;

    function initFields_GD0Action0GDNodes_GD19011GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19011 = "B: Action nodeId=N84547 - 19011 type=ModVarScene parameters=enemyRow,+,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD19011GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19011);
            this.initFields_GD0Action0GDNodes_GD19011GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.enemyRow += (this.globals.enemyRow &lt;= 2147483646 ? 1 : 1 - 4294967296);
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            } catch (jcaught57v) {
                local jcaught57 = ::jcatch(jcaught57v);
                if (::jinstanceof(jcaught57, "Exception")) {
                    local e = jcaught57;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19011), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught57;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local EnemyGDGameLayer = gameLayerArray[0];
                local Enemy = EnemyGDGameLayer.gdObject;
                this.globals.enemyRow += (this.globals.enemyRow &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught58v) {
                local jcaught58 = ::jcatch(jcaught58v);
                if (::jinstanceof(jcaught58, "Exception")) {
                    local e = jcaught58;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19011), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught58;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=3 eventPosition=1 conditionEventPosition=1 
::GD0Action0GDNodes_GD19052GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD19052GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19052 = null;

    function initFields_GD0Action0GDNodes_GD19052GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19052 = "B: Action nodeId=N84588 - 19052 type=ModVarScene parameters=delayNominator,-,100,";
    }
        

        function jinit_GD0Action0GDNodes_GD19052GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19052);
            this.initFields_GD0Action0GDNodes_GD19052GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.delayNominator -= (this.globals.delayNominator &gt;= -2147483548 ? 100 : 100 - 4294967296);
            } catch (jcaught59v) {
                local jcaught59 = ::jcatch(jcaught59v);
                if (::jinstanceof(jcaught59, "Exception")) {
                    local e = jcaught59;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19052), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught59;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local EnemyGDGameLayer = gameLayerArray[0];
                local Enemy = EnemyGDGameLayer.gdObject;
                this.globals.delayNominator -= (this.globals.delayNominator &gt;= -2147483548 ? 100 : 100 - 4294967296);
            } catch (jcaught60v) {
                local jcaught60 = ::jcatch(jcaught60v);
                if (::jinstanceof(jcaught60, "Exception")) {
                    local e = jcaught60;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19052), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught60;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=6 
::GD0Action0GDNodes_GD19113GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD19113GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19113 = null;

    function initFields_GD0Action0GDNodes_GD19113GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19113 = "B: Action nodeId=N84649 - 19113 type=ModVarScene parameters=enemyRow,+,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD19113GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19113);
            this.initFields_GD0Action0GDNodes_GD19113GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.enemyRow += (this.globals.enemyRow &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught61v) {
                local jcaught61 = ::jcatch(jcaught61v);
                if (::jinstanceof(jcaught61, "Exception")) {
                    local e = jcaught61;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19113), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught61;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local EnemyGDGameLayer = gameLayerArray[0];
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                local Enemy = EnemyGDGameLayer.gdObject;
                this.globals.enemyRow += (this.globals.enemyRow &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught62v) {
                local jcaught62 = ::jcatch(jcaught62v);
                if (::jinstanceof(jcaught62, "Exception")) {
                    local e = jcaught62;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19113), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught62;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=8 conditionEventPosition=7 
::GD0Action0GDNodes_GD19190GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD19190GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19190 = null;

    function initFields_GD0Action0GDNodes_GD19190GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19190 = "B: Action nodeId=N84726 - 19190 type=Delete parameters=Base,,";
    }
        

        function jinit_GD0Action0GDNodes_GD19190GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19190);
            this.initFields_GD0Action0GDNodes_GD19190GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BaseRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BaseGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BaseGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local EnemyGDGameLayer = gameLayerArray[0];
                local Enemy = EnemyGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BaseGDGameLayer.setDestroyed_1(true);
            } catch (jcaught63v) {
                local jcaught63 = ::jcatch(jcaught63v);
                if (::jinstanceof(jcaught63, "Exception")) {
                    local e = jcaught63;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19190), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught63;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local EnemyGDGameLayer = gameLayerArray[0];
                local Enemy = EnemyGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BaseGDGameLayer.setDestroyed_1(true);
            } catch (jcaught64v) {
                local jcaught64 = ::jcatch(jcaught64v);
                if (::jinstanceof(jcaught64, "Exception")) {
                    local e = jcaught64;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19190), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught64;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
::GD0Action0GDNodes_GD19592GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD19592GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19592 = null;

    function initFields_GD0Action0GDNodes_GD19592GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19592 = "B: Action nodeId=N85128 - 19592 type=Show parameters=Left,,";
    }
        

        function jinit_GD0Action0GDNodes_GD19592GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19592);
            this.initFields_GD0Action0GDNodes_GD19592GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.LeftGDGameLayerList;
            local size2 = gdGameLayerList.size_0();
            local gdGameLayer = null;
            for (local index2 = 0; (index2 &lt; size2); index2++) {
                gdGameLayer = gdGameLayerList.get_1(index2);
                gdGameLayer.setVisible_1(true);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processIndexStats_1.call(this, index3);
            local gdGameLayerList = this.globals.LeftGDGameLayerList;
            local gdGameLayer = gdGameLayerList.get_1(index3);
            gdGameLayer.setVisible_1(true);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local LeftGDGameLayerList = this.globals.LeftGDGameLayerList;
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                if ((LeftGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local LeftGDGameLayer = LeftGDGameLayerList.get_1(0);
                local Left = LeftGDGameLayer.gdObject;
                LeftGDGameLayer.setVisible_1(true);
            } catch (jcaught65v) {
                local jcaught65 = ::jcatch(jcaught65v);
                if (::jinstanceof(jcaught65, "Exception")) {
                    local e = jcaught65;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19592), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught65;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
::GD0Action0GDNodes_GD19620GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD19620GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19620 = null;

    function initFields_GD0Action0GDNodes_GD19620GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19620 = "B: Action nodeId=N85156 - 19620 type=Show parameters=Fire,,";
    }
        

        function jinit_GD0Action0GDNodes_GD19620GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19620);
            this.initFields_GD0Action0GDNodes_GD19620GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.FireGDGameLayerList;
            local size2 = gdGameLayerList.size_0();
            local gdGameLayer = null;
            for (local index2 = 0; (index2 &lt; size2); index2++) {
                gdGameLayer = gdGameLayerList.get_1(index2);
                gdGameLayer.setVisible_1(true);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processIndexStats_1.call(this, index3);
            local gdGameLayerList = this.globals.FireGDGameLayerList;
            local gdGameLayer = gdGameLayerList.get_1(index3);
            gdGameLayer.setVisible_1(true);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local FireGDGameLayerList = this.globals.FireGDGameLayerList;
                if ((FireGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local FireGDGameLayer = FireGDGameLayerList.get_1(0);
                local Fire = FireGDGameLayer.gdObject;
                FireGDGameLayer.setVisible_1(true);
            } catch (jcaught66v) {
                local jcaught66 = ::jcatch(jcaught66v);
                if (::jinstanceof(jcaught66, "Exception")) {
                    local e = jcaught66;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19620), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught66;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
::GD0Action0GDNodes_GD19634GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD19634GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19634 = null;

    function initFields_GD0Action0GDNodes_GD19634GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19634 = "B: Action nodeId=N85170 - 19634 type=SetNumberVariable parameters=controlsTimeoutTime,=,gameTickTimeDelayHelper.startTime,";
    }
        

        function jinit_GD0Action0GDNodes_GD19634GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19634);
            this.initFields_GD0Action0GDNodes_GD19634GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            this.gameGlobals.controlsTimeoutTime = this.gameTickTimeDelayHelper.startTime;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                this.gameGlobals.controlsTimeoutTime = this.gameTickTimeDelayHelper.startTime;
            } catch (jcaught67v) {
                local jcaught67 = ::jcatch(jcaught67v);
                if (::jinstanceof(jcaught67, "Exception")) {
                    local e = jcaught67;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19634), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught67;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>::GD0Action0GDNodes_GD19833GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD19833GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19833 = null;
    createdGameLayer = null;

    function initFields_GD0Action0GDNodes_GD19833GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19833 = "B: Action nodeId=N85369 - 19833 type=Create parameters=,Bullet,Ship.X() + (Ship.Width(null) / 2) - 4,Ship.Y(),,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action0GDNodes_GD19833GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19833);
            this.initFields_GD0Action0GDNodes_GD19833GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
            if ((ShipGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
            local Ship = ShipGDGameLayer.gdObject;
            local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
            local Bullet = this.gdObjectsFactory.BulletGDObjectFactory.get_3(((this.imageResources.BulletHeight_1(0))), ((this.imageResources.BulletHeight_1(0))), this.globals.BULLET_OBJECT_NAME);
            Bullet.set_4(this.stringUtil.EMPTY_STRING, ::jint(::jint(Ship.X_0() + ((Ship.Width_1(null) / 2))) - 4), Ship.Y_0(), 6);
            this.processCreateWithGDObject_1(Bullet);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
            if ((ShipGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
            local Ship = ShipGDGameLayer.gdObject;
            local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
            local Bullet = this.gdObjectsFactory.BulletGDObjectFactory.get_3(((this.imageResources.BulletHeight_1(0))), ((this.imageResources.BulletHeight_1(0))), this.globals.BULLET_OBJECT_NAME);
            Bullet.set_4(this.stringUtil.EMPTY_STRING, ::jint(::jint(Ship.X_0() + ((Ship.Width_1(null) / 2))) - 4), Ship.Y_0(), 6);
            this.processCreateWithGDObject_1(Bullet);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local BulletGDGameLayer = null;
            if ((this.globals.BulletCacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[9] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[9] = 0;
                }
                BulletGDGameLayer = this.resources.BulletGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.BULLET_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[9]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                this.gameGlobals.creationIndex[9] = ::jint(this.gameGlobals.creationIndex[9] + 1);
            } else {
                BulletGDGameLayer = this.globals.BulletCacheGDGameLayerList.removeAt_1(0);
                BulletGDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
            BulletGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.BulletGDGameLayerList.add_1(BulletGDGameLayer);
            this.createdGameLayer = BulletGDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
            if ((ShipGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
            local Ship = ShipGDGameLayer.gdObject;
            local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
            local Bullet = this.gdObjectsFactory.BulletGDObjectFactory.get_3(((this.imageResources.BulletHeight_1(0))), ((this.imageResources.BulletHeight_1(0))), this.globals.BULLET_OBJECT_NAME);
            Bullet.set_4(this.stringUtil.EMPTY_STRING, ::jint(::jint(Ship.X_0() + ((Ship.Width_1(null) / 2))) - 4), Ship.Y_0(), 6);
            this.processCreateWithGDObject_1(Bullet);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                if ((ShipGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
                local Ship = ShipGDGameLayer.gdObject;
                local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
                local Bullet = this.gdObjectsFactory.BulletGDObjectFactory.get_3(((this.imageResources.BulletHeight_1(0))), ((this.imageResources.BulletHeight_1(0))), this.globals.BULLET_OBJECT_NAME);
                Bullet.set_4(this.stringUtil.EMPTY_STRING, ::jint(::jint(Ship.X_0() + ((Ship.Width_1(null) / 2))) - 4), Ship.Y_0(), 6);
                this.processCreateWithGDObject_1(Bullet);
            } catch (jcaught68v) {
                local jcaught68 = ::jcatch(jcaught68v);
                if (::jinstanceof(jcaught68, "Exception")) {
                    local e = jcaught68;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19833), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught68;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local BulletGDGameLayer = this.createdGameLayer;
                BulletGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert_1(BulletGDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=18 
::GD0Action0GDNodes_GD20010GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20010GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20010 = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>
    function initFields_GD0Action0GDNodes_GD20010GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20010 = "B: Action nodeId=N85546 - 20010 type=MettreX parameters=Ship,+,180 * this.gdUtil.TimeDelta(),";
    }
        

        function jinit_GD0Action0GDNodes_GD20010GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20010);
            this.initFields_GD0Action0GDNodes_GD20010GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                local size2 = ShipGDGameLayerList.size_0();
                local ShipGDGameLayer = null;
                local Ship = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    ShipGDGameLayer = ShipGDGameLayerList.get_1(index2);
                    Ship = ShipGDGameLayer.gdObject;
                    Ship.setX_1(((Ship.xP).tofloat() + (180.0 * this.gdUtil.TimeDelta_0())));
                    ShipGDGameLayer.updatePosition_0();
                }
            } catch (jcaught69v) {
                local jcaught69 = ::jcatch(jcaught69v);
                if (::jinstanceof(jcaught69, "Exception")) {
                    local e = jcaught69;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20010), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught69;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                if ((ShipGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
                local Ship = ShipGDGameLayer.gdObject;
                Ship.setX_1(((Ship.xP).tofloat() + (180.0 * this.gdUtil.TimeDelta_0())));
                ShipGDGameLayer.updatePosition_0();
            } catch (jcaught70v) {
                local jcaught70 = ::jcatch(jcaught70v);
                if (::jinstanceof(jcaught70, "Exception")) {
                    local e = jcaught70;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20010), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught70;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=19 
::GD0Action0GDNodes_GD20072GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20072GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20072 = null;
    createdGameLayer = null;

    function initFields_GD0Action0GDNodes_GD20072GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20072 = "B: Action nodeId=N85608 - 20072 type=Create parameters=,Bullet,Ship.X() + (Ship.Width(null) / 2) - 4,Ship.Y(),,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action0GDNodes_GD20072GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20072);
            this.initFields_GD0Action0GDNodes_GD20072GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
            if ((ShipGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
            local Ship = ShipGDGameLayer.gdObject;
            local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
            local Bullet = this.gdObjectsFactory.BulletGDObjectFactory.get_3(((this.imageResources.BulletHeight_1(0))), ((this.imageResources.BulletHeight_1(0))), this.globals.BULLET_OBJECT_NAME);
            Bullet.set_4(this.stringUtil.EMPTY_STRING, ::jint(::jint(Ship.X_0() + ((Ship.Width_1(null) / 2))) - 4), Ship.Y_0(), 6);
            this.processCreateWithGDObject_1(Bullet);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
            if ((ShipGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
            local Ship = ShipGDGameLayer.gdObject;
            local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
            local Bullet = this.gdObjectsFactory.BulletGDObjectFactory.get_3(((this.imageResources.BulletHeight_1(0))), ((this.imageResources.BulletHeight_1(0))), this.globals.BULLET_OBJECT_NAME);
            Bullet.set_4(this.stringUtil.EMPTY_STRING, ::jint(::jint(Ship.X_0() + ((Ship.Width_1(null) / 2))) - 4), Ship.Y_0(), 6);
            this.processCreateWithGDObject_1(Bullet);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local BulletGDGameLayer = null;
            if ((this.globals.BulletCacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[9] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[9] = 0;
                }
                BulletGDGameLayer = this.resources.BulletGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.BULLET_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[9]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                this.gameGlobals.creationIndex[9] = ::jint(this.gameGlobals.creationIndex[9] + 1);
            } else {
                BulletGDGameLayer = this.globals.BulletCacheGDGameLayerList.removeAt_1(0);
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                BulletGDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
            BulletGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.BulletGDGameLayerList.add_1(BulletGDGameLayer);
            this.createdGameLayer = BulletGDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
            if ((ShipGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
            local Ship = ShipGDGameLayer.gdObject;
            local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
            local Bullet = this.gdObjectsFactory.BulletGDObjectFactory.get_3(((this.imageResources.BulletHeight_1(0))), ((this.imageResources.BulletHeight_1(0))), this.globals.BULLET_OBJECT_NAME);
            Bullet.set_4(this.stringUtil.EMPTY_STRING, ::jint(::jint(Ship.X_0() + ((Ship.Width_1(null) / 2))) - 4), Ship.Y_0(), 6);
            this.processCreateWithGDObject_1(Bullet);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                if ((ShipGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
                local Ship = ShipGDGameLayer.gdObject;
                local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
                local Bullet = this.gdObjectsFactory.BulletGDObjectFactory.get_3(((this.imageResources.BulletHeight_1(0))), ((this.imageResources.BulletHeight_1(0))), this.globals.BULLET_OBJECT_NAME);
                Bullet.set_4(this.stringUtil.EMPTY_STRING, ::jint(::jint(Ship.X_0() + ((Ship.Width_1(null) / 2))) - 4), Ship.Y_0(), 6);
                this.processCreateWithGDObject_1(Bullet);
            } catch (jcaught71v) {
                local jcaught71 = ::jcatch(jcaught71v);
                if (::jinstanceof(jcaught71, "Exception")) {
                    local e = jcaught71;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20072), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught71;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local BulletGDGameLayer = this.createdGameLayer;
                BulletGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert_1(BulletGDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=19 
::GD0Action0GDNodes_GD20094GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20094GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20094 = null;

    function initFields_GD0Action0GDNodes_GD20094GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20094 = "B: Action nodeId=N85630 - 20094 type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,";
    }
        

        function jinit_GD0Action0GDNodes_GD20094GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20094);
            this.initFields_GD0Action0GDNodes_GD20094GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDLaserretro004Sound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[1], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[1].add_1(sound);
                }
                player.start_0();
            } catch (jcaught72v) {
                local jcaught72 = ::jcatch(jcaught72v);
                if (::jinstanceof(jcaught72, "Exception")) {
                    local e = jcaught72;
                this.logUtil.put_4(this.ACTION_AS_STRING_20094, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught72;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught73v) {
                local jcaught73 = ::jcatch(jcaught73v);
                if (::jinstanceof(jcaught73, "Exception")) {
                    local e = jcaught73;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20094), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught73;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
::GD0Action0GDNodes_GD20182GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20182GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20182 = null;

    function initFields_GD0Action0GDNodes_GD20182GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20182 = "B: Action nodeId=N85718 - 20182 type=Delete parameters=Enemy,,";
    }
        

        function jinit_GD0Action0GDNodes_GD20182GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20182);
            this.initFields_GD0Action0GDNodes_GD20182GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local size3 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local index3 = 0; (index3 &lt; size3); index3++) {
                local gdGameLayerRemoveList = (this.globals.EnemyGDGameLayerRemoveListOfList.get_1(index3));
                local size = gdGameLayerRemoveList.size_0();
                local EnemyGDGameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    EnemyGDGameLayer = gdGameLayerRemoveList.get_1(index);
                    this.gameGlobals.tempGameLayerArray[0] = EnemyGDGameLayer;
                    this.processGD2_1(this.gameGlobals.tempGameLayerArray);
                }
                gdGameLayerRemoveList.clear_0();
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local EnemyGDGameLayer = gameLayerArray[25];
                local Enemy = EnemyGDGameLayer.gdObject;
                EnemyGDGameLayer.setDestroyed_1(true);
            } catch (jcaught74v) {
                local jcaught74 = ::jcatch(jcaught74v);
                if (::jinstanceof(jcaught74, "Exception")) {
                    local e = jcaught74;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20182), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught74;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local EnemyGDGameLayer = gameLayerArray[25];
                local Enemy = EnemyGDGameLayer.gdObject;
                EnemyGDGameLayer.setDestroyed_1(true);
            } catch (jcaught75v) {
                local jcaught75 = ::jcatch(jcaught75v);
                if (::jinstanceof(jcaught75, "Exception")) {
                    local e = jcaught75;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20182), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught75;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = "B: Action nodeId=N85750 - </xsl:text><xsl:value-of select="$node20214"/><xsl:text> type=ModVarGlobal parameters=scoreLong,+,10000 * this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node20214"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local BulletGDGameLayer = gameLayerArray[9];
            local Bullet = BulletGDGameLayer.gdObject;
            local EnemyGDGameLayer = gameLayerArray[25];
            local Enemy = EnemyGDGameLayer.gdObject;
            { let jso1 = this.gameGlobals; jso1.scoreLong = (jso1.scoreLong + ((10000 * this.gdUtil.Variable_1(this.globals.delayNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator))) };
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local EnemyGDGameLayer = gameLayerArray[25];
                local Enemy = EnemyGDGameLayer.gdObject;
                { let jso1 = this.gameGlobals; jso1.scoreLong = (jso1.scoreLong + ((10000 * this.gdUtil.Variable_1(this.globals.delayNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator))) };
            } catch (jcaught76v) {
                local jcaught76 = ::jcatch(jcaught76v);
                if (::jinstanceof(jcaught76, "Exception")) {
                    local e = jcaught76;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught76;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
::GD0Action0GDNodes_GD20232GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20232GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20232 = null;

    function initFields_GD0Action0GDNodes_GD20232GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20232 = "B: Action nodeId=N85768 - 20232 type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,";
    }
        

        function jinit_GD0Action0GDNodes_GD20232GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20232);
            this.initFields_GD0Action0GDNodes_GD20232GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDRetroExplosionShort08Sound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[2], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[2].add_1(sound);
                }
                player.start_0();
            } catch (jcaught77v) {
                local jcaught77 = ::jcatch(jcaught77v);
                if (::jinstanceof(jcaught77, "Exception")) {
                    local e = jcaught77;
                this.logUtil.put_4(this.ACTION_AS_STRING_20232, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught77;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught78v) {
                local jcaught78 = ::jcatch(jcaught78v);
                if (::jinstanceof(jcaught78, "Exception")) {
                    local e = jcaught78;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20232), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught78;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
::GD0Action0GDNodes_GD20282GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20282GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20282 = null;

    function initFields_GD0Action0GDNodes_GD20282GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20282 = "B: Action nodeId=N85818 - 20282 type=Delete parameters=Bullet,,";
    }
        

        function jinit_GD0Action0GDNodes_GD20282GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20282);
            this.initFields_GD0Action0GDNodes_GD20282GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BulletRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BulletGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BulletGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BombGDGameLayer = gameLayerArray[41];
                local Bomb = BombGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught79v) {
                local jcaught79 = ::jcatch(jcaught79v);
                if (::jinstanceof(jcaught79, "Exception")) {
                    local e = jcaught79;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20282), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught79;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BombGDGameLayer = gameLayerArray[41];
                local Bomb = BombGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught80v) {
                local jcaught80 = ::jcatch(jcaught80v);
                if (::jinstanceof(jcaught80, "Exception")) {
                    local e = jcaught80;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20282), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught80;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = "B: Action nodeId=N85846 - </xsl:text><xsl:value-of select="$node20310"/><xsl:text> type=ModVarScene parameters=bombCount,-,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node20310"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.bombCount -= (this.globals.bombCount &gt;= -2147483647 ? 1 : 1 - 4294967296);
            } catch (jcaught81v) {
                local jcaught81 = ::jcatch(jcaught81v);
                if (::jinstanceof(jcaught81, "Exception")) {
                    local e = jcaught81;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught81;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BombGDGameLayer = gameLayerArray[41];
                local Bomb = BombGDGameLayer.gdObject;
                this.globals.bombCount -= (this.globals.bombCount &gt;= -2147483647 ? 1 : 1 - 4294967296);
            } catch (jcaught82v) {
                local jcaught82 = ::jcatch(jcaught82v);
                if (::jinstanceof(jcaught82, "Exception")) {
                    local e = jcaught82;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught82;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
::GD0Action0GDNodes_GD20392GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20392GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20392 = null;

    function initFields_GD0Action0GDNodes_GD20392GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20392 = "B: Action nodeId=N85928 - 20392 type=Delete parameters=Base,,";
    }
        

        function jinit_GD0Action0GDNodes_GD20392GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20392);
            this.initFields_GD0Action0GDNodes_GD20392GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BaseRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BaseGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BaseGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BaseGDGameLayer.setDestroyed_1(true);
            } catch (jcaught83v) {
                local jcaught83 = ::jcatch(jcaught83v);
                if (::jinstanceof(jcaught83, "Exception")) {
                    local e = jcaught83;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20392), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught83;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BaseGDGameLayer.setDestroyed_1(true);
            } catch (jcaught84v) {
                local jcaught84 = ::jcatch(jcaught84v);
                if (::jinstanceof(jcaught84, "Exception")) {
                    local e = jcaught84;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20392), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught84;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=26 
::GD0Action0GDNodes_GD20580GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20580GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20580 = null;

    function initFields_GD0Action0GDNodes_GD20580GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20580 = "B: Action nodeId=N86116 - 20580 type=ModVarScene parameters=bombCount,-,1,";
    }
        

        function jinit_GD0Action0GDNodes_GD20580GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20580);
            this.initFields_GD0Action0GDNodes_GD20580GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.bombCount -= (this.globals.bombCount &gt;= -2147483647 ? 1 : 1 - 4294967296);
            } catch (jcaught85v) {
                local jcaught85 = ::jcatch(jcaught85v);
                if (::jinstanceof(jcaught85, "Exception")) {
                    local e = jcaught85;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20580), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught85;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BombGDGameLayer = gameLayerArray[16];
                local Bomb = BombGDGameLayer.gdObject;
                this.globals.bombCount -= (this.globals.bombCount &gt;= -2147483647 ? 1 : 1 - 4294967296);
            } catch (jcaught86v) {
                local jcaught86 = ::jcatch(jcaught86v);
                if (::jinstanceof(jcaught86, "Exception")) {
                    local e = jcaught86;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20580), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught86;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
::GD0Action0GDNodes_GD20641GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20641GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20641 = null;

    function initFields_GD0Action0GDNodes_GD20641GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20641 = "B: Action nodeId=N86177 - 20641 type=Delete parameters=Base,,";
    }
        

        function jinit_GD0Action0GDNodes_GD20641GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20641);
            this.initFields_GD0Action0GDNodes_GD20641GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BaseRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BaseGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BaseGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BombGDGameLayer = gameLayerArray[16];
                local Bomb = BombGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BaseGDGameLayer.setDestroyed_1(true);
            } catch (jcaught87v) {
                local jcaught87 = ::jcatch(jcaught87v);
                if (::jinstanceof(jcaught87, "Exception")) {
                    local e = jcaught87;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20641), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught87;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BombGDGameLayer = gameLayerArray[16];
                local Bomb = BombGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BaseGDGameLayer.setDestroyed_1(true);
            } catch (jcaught88v) {
                local jcaught88 = ::jcatch(jcaught88v);
                if (::jinstanceof(jcaught88, "Exception")) {
                    local e = jcaught88;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20641), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught88;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
::GD0Action0GDNodes_GD20673GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20673GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20673 = null;

    function initFields_GD0Action0GDNodes_GD20673GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20673 = "B: Action nodeId=N86209 - 20673 type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,";
    }
        

        function jinit_GD0Action0GDNodes_GD20673GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20673);
            this.initFields_GD0Action0GDNodes_GD20673GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDRetroExplosionShort10Sound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[2], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[2].add_1(sound);
                }
                player.start_0();
            } catch (jcaught89v) {
                local jcaught89 = ::jcatch(jcaught89v);
                if (::jinstanceof(jcaught89, "Exception")) {
                    local e = jcaught89;
                this.logUtil.put_4(this.ACTION_AS_STRING_20673, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught89;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught90v) {
                local jcaught90 = ::jcatch(jcaught90v);
                if (::jinstanceof(jcaught90, "Exception")) {
                    local e = jcaught90;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20673), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught90;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=30 conditionEventPosition= 
::GD0Action0GDNodes_GD20810GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20810GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20810 = null;

    function initFields_GD0Action0GDNodes_GD20810GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20810 = "B: Action nodeId=N86346 - 20810 type=MettreX parameters=UFO,+,90 * this.gdUtil.TimeDelta() * this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator) / this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator),";
    }
        

        function jinit_GD0Action0GDNodes_GD20810GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20810);
            this.initFields_GD0Action0GDNodes_GD20810GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local UFOGDGameLayerList = this.globals.UFOGDGameLayerList;
                local size2 = UFOGDGameLayerList.size_0();
                local UFOGDGameLayer = null;
                local UFO = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    UFOGDGameLayer = UFOGDGameLayerList.get_1(index2);
                    UFO = UFOGDGameLayer.gdObject;
                    UFO.setX_1((UFO.xP + (((90.0 * this.gdUtil.TimeDelta_0()) * this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator))));
                    UFOGDGameLayer.updatePosition_0();
                }
            } catch (jcaught91v) {
                local jcaught91 = ::jcatch(jcaught91v);
                if (::jinstanceof(jcaught91, "Exception")) {
                    local e = jcaught91;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20810), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught91;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local UFOGDGameLayer = gameLayerArray[15];
                local UFO = UFOGDGameLayer.gdObject;
                UFO.setX_1((UFO.xP + (((90.0 * this.gdUtil.TimeDelta_0()) * this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator))));
                UFOGDGameLayer.updatePosition_0();
            } catch (jcaught92v) {
                local jcaught92 = ::jcatch(jcaught92v);
                if (::jinstanceof(jcaught92, "Exception")) {
                    local e = jcaught92;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20810), this, this.commonStrings.PROCESS, e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>                } else {
                    throw jcaught92;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
::GD0Action0GDNodes_GD20901GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD20901GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20901 = null;

    function initFields_GD0Action0GDNodes_GD20901GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20901 = "B: Action nodeId=N86437 - 20901 type=Delete parameters=Bullet,,";
    }
        

        function jinit_GD0Action0GDNodes_GD20901GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20901);
            this.initFields_GD0Action0GDNodes_GD20901GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BulletRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BulletGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BulletGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local UFOGDGameLayer = gameLayerArray[15];
                local UFO = UFOGDGameLayer.gdObject;
                local BulletGDGameLayer = gameLayerArray[34];
                local Bullet = BulletGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught93v) {
                local jcaught93 = ::jcatch(jcaught93v);
                if (::jinstanceof(jcaught93, "Exception")) {
                    local e = jcaught93;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20901), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught93;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local UFOGDGameLayer = gameLayerArray[15];
                local UFO = UFOGDGameLayer.gdObject;
                local BulletGDGameLayer = gameLayerArray[34];
                local Bullet = BulletGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught94v) {
                local jcaught94 = ::jcatch(jcaught94v);
                if (::jinstanceof(jcaught94, "Exception")) {
                    local e = jcaught94;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20901), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught94;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=33 conditionEventPosition= 
::GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = null;

    function initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = "B: Action nodeId=N86589 - </xsl:text><xsl:value-of select="$node21053"/><xsl:text> type=SetNumberVariable parameters=difficultyNominator,-,50,";
    }
        

        function jinit_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node21053"/><xsl:text>);
            this.initFields_GD0Action0GDNodes_GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            this.gameGlobals.difficultyNominator -= (this.gameGlobals.difficultyNominator &gt;= -2147483598 ? 50 : 50 - 4294967296);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                this.gameGlobals.difficultyNominator -= (this.gameGlobals.difficultyNominator &gt;= -2147483598 ? 50 : 50 - 4294967296);
            } catch (jcaught95v) {
                local jcaught95 = ::jcatch(jcaught95v);
                if (::jinstanceof(jcaught95, "Exception")) {
                    local e = jcaught95;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught95;
                }
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=35 conditionEventPosition= 
::GD0Action0GDNodes_GD21100GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD21100GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_21100 = null;

    function initFields_GD0Action0GDNodes_GD21100GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_21100 = "B: Action nodeId=N86636 - 21100 type=TextObject::String parameters=ScoreNUM,=,this.gdUtil.LargeNumberToString(this.gdUtil.floor(this.gdUtil.GlobalVariable(this.gameGlobals.scoreLong) / 1000)),";
    }
        

        function jinit_GD0Action0GDNodes_GD21100GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21100);
            this.initFields_GD0Action0GDNodes_GD21100GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local size = this.globals.ScoreNUMGDGameLayerList.size_0();
            local gameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                gameLayer = this.globals.ScoreNUMGDGameLayerList.get_1(index);
                gameLayer.setText_1(this.gdUtil.LargeNumberToString_1(this.gdUtil.floor_1((this.gdUtil.GlobalVariable_1(this.gameGlobals.scoreLong) / 1000))));
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local ScoreNUMGDGameLayerList = this.globals.ScoreNUMGDGameLayerList;
            if ((ScoreNUMGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local ScoreNUMGDGameLayer = ScoreNUMGDGameLayerList.get_1(0);
            local ScoreNUM = ScoreNUMGDGameLayer.gdObject;
            ScoreNUMGDGameLayer.setText_1(this.gdUtil.LargeNumberToString_1(this.gdUtil.floor_1((this.gdUtil.GlobalVariable_1(this.gameGlobals.scoreLong) / 1000))));
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=38 conditionEventPosition= 
::GD0Action0GDNodes_GD21224GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD21224GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_21224 = null;

    function initFields_GD0Action0GDNodes_GD21224GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_21224 = "B: Action nodeId=N86760 - 21224 type=Scene parameters=,Title,,";
    }
        

        function jinit_GD0Action0GDNodes_GD21224GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21224);
            this.initFields_GD0Action0GDNodes_GD21224GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local inputOnNewScene = (this.gameGlobalsFactory.newDisplaybleTime &gt; (this.gameTickTimeDelayHelper.startTime - 250));
                if (this.gameGlobalsFactory.newCanvas) {
                    this.logUtil.putF_3((this.gdStrings.CANVAS_NEW + this.ACTION_AS_STRING_21224), this, this.commonStrings.PROCESS);
                } else if (inputOnNewScene) {
                    this.logUtil.putF_3((this.gdStrings.SCENE_NEW + this.ACTION_AS_STRING_21224), this, this.commonStrings.PROCESS);
                } else {
                    this.logUtil.putF_3(this.ACTION_AS_STRING_21224, this, this.commonStrings.PROCESS);
                    ::PathFindingThreadPool.getInstance_0().clear_0();
                    local abToGBUtil = ::ABToGBUtil.getInstance_0();
                    local abCanvas = abToGBUtil.abCanvas;
                    abCanvas.getCustomCommandListener_0().commandAction_2(::GDGameCommandFactory.getInstance_0().TITLE_GD_LAYOUT, ::ProgressCanvasFactory.getInstance_0());
                }
            } catch (jcaught96v) {
                local jcaught96 = ::jcatch(jcaught96v);
                if (::jinstanceof(jcaught96, "Exception")) {
                    local e = jcaught96;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_21224), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught96;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught97v) {
                local jcaught97 = ::jcatch(jcaught97v);
                if (::jinstanceof(jcaught97, "Exception")) {
                    local e = jcaught97;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_21224), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught97;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=40 conditionEventPosition= 
::GD0Action0GDNodes_GD21272GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD21272GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_21272 = null;

    function initFields_GD0Action0GDNodes_GD21272GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_21272 = "B: Action nodeId=N86808 - 21272 type=TextObject::String parameters=Count,=,this.gdUtil.VariableString(this.globals.enemyCount),";
    }
        

        function jinit_GD0Action0GDNodes_GD21272GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21272);
            this.initFields_GD0Action0GDNodes_GD21272GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local size = this.globals.CountGDGameLayerList.size_0();
            local gameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                gameLayer = this.globals.CountGDGameLayerList.get_1(index);
                gameLayer.setText_1(this.gdUtil.VariableString_1(this.globals.enemyCount));
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local CountGDGameLayerList = this.globals.CountGDGameLayerList;
            if ((CountGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local CountGDGameLayer = CountGDGameLayerList.get_1(0);
            local Count = CountGDGameLayer.gdObject;
            CountGDGameLayer.setText_1(this.gdUtil.VariableString_1(this.globals.enemyCount));
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=40 conditionEventPosition= 
::GD0Action0GDNodes_GD21290GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action0GDNodes_GD21290GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_21290 = null;

    function initFields_GD0Action0GDNodes_GD21290GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_21290 = "B: Action nodeId=N86826 - 21290 type=TextObject::String parameters=BombTextNUM,=,this.gdUtil.VariableString(this.globals.bombCount),";
    }
        

        function jinit_GD0Action0GDNodes_GD21290GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21290);
            this.initFields_GD0Action0GDNodes_GD21290GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local size = this.globals.BombTextNUMGDGameLayerList.size_0();
            local gameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                gameLayer = this.globals.BombTextNUMGDGameLayerList.get_1(index);
                gameLayer.setText_1(this.gdUtil.VariableString_1(this.globals.bombCount));
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local BombTextNUMGDGameLayerList = this.globals.BombTextNUMGDGameLayerList;
            if ((BombTextNUMGDGameLayerList.size_0() == 0)) {
                return false;
            }
            local BombTextNUMGDGameLayer = BombTextNUMGDGameLayerList.get_1(0);
            local BombTextNUM = BombTextNUMGDGameLayer.gdObject;
            BombTextNUMGDGameLayer.setText_1(this.gdUtil.VariableString_1(this.globals.bombCount));
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

//LayoutAction name=Phase1
::GD0Action1GDNodes &lt;- class(::JObject) {
    static jclassname = "GD0Action1GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Action1GDNodes"];
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    stringUtil = null;
    EMPTY_STRING = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    abeClientInformation = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;
    NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = null;
    NODE_17699 = null;
    NODE_17727 = null;
    NODE_17748 = null;
    NODE_17778 = null;
    NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = null;
    NODE_17885 = null;
    NODE_17915 = null;
    NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = null;
    NODE_18027 = null;
    NODE_18045 = null;
    NODE_18067 = null;
    NODE_18085 = null;
    NODE_18107 = null;
    NODE_18168 = null;
    NODE_18338 = null;
    NODE_18438 = null;
    NODE_18506 = null;
    NODE_18528 = null;
    NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = null;
    NODE_18716 = null;
    NODE_18895 = null;
    NODE_18909 = null;
    NODE_19095 = null;
    NODE_19259 = null;
    NODE_19277 = null;
    NODE_19319 = null;
    NODE_19337 = null;
    NODE_19379 = null;
    NODE_19397 = null;
    NODE_19439 = null;
    NODE_19457 = null;
    NODE_19499 = null;
    NODE_19517 = null;
    NODE_19578 = null;
    NODE_19606 = null;
    NODE_19699 = null;
    NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = null;
    NODE_19855 = null;
    NODE_19948 = null;
    NODE_20168 = null;
    NODE_20196 = null;
    NODE_20296 = null;
    NODE_20328 = null;
    NODE_20378 = null;
    NODE_20406 = null;
    NODE_20437 = null;
    NODE_20478 = null;
    NODE_20525 = null;
    NODE_20566 = null;
    NODE_20627 = null;
    NODE_20655 = null;
    NODE_20767 = null;
    NODE_20789 = null;
    NODE_20847 = null;
    NODE_20915 = null;
    NODE_20929 = null;
    NODE_20947 = null;
    NODE_20965 = null;
    NODE_21037 = null;

    function initFields_GD0Action1GDNodes() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdStrings = ::GDStrings.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globalResources = ::GDGlobalsGDResources.getInstance_0();
        this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
        this.scale = ::GD0LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = 1.0;
        this.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode_1(this);
        this.NODE_17699 = ::GD0Action1GDNodes_GD17699GDNode().jinit_GD0Action1GDNodes_GD17699GDNode_1(this);
        this.NODE_17727 = ::GD0Action1GDNodes_GD17727GDNode().jinit_GD0Action1GDNodes_GD17727GDNode_1(this);
        this.NODE_17748 = ::GD0Action1GDNodes_GD17748GDNode().jinit_GD0Action1GDNodes_GD17748GDNode_1(this);
        this.NODE_17778 = ::GD0Action1GDNodes_GD17778GDNode().jinit_GD0Action1GDNodes_GD17778GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode_1(this);
        this.NODE_17885 = ::GD0Action1GDNodes_GD17885GDNode().jinit_GD0Action1GDNodes_GD17885GDNode_1(this);
        this.NODE_17915 = ::GD0Action1GDNodes_GD17915GDNode().jinit_GD0Action1GDNodes_GD17915GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode_1(this);
        this.NODE_18027 = ::GD0Action1GDNodes_GD18027GDNode().jinit_GD0Action1GDNodes_GD18027GDNode_1(this);
        this.NODE_18045 = ::GD0Action1GDNodes_GD18045GDNode().jinit_GD0Action1GDNodes_GD18045GDNode_1(this);
        this.NODE_18067 = ::GD0Action1GDNodes_GD18067GDNode().jinit_GD0Action1GDNodes_GD18067GDNode_1(this);
        this.NODE_18085 = ::GD0Action1GDNodes_GD18085GDNode().jinit_GD0Action1GDNodes_GD18085GDNode_1(this);
        this.NODE_18107 = ::GD0Action1GDNodes_GD18107GDNode().jinit_GD0Action1GDNodes_GD18107GDNode_1(this);
        this.NODE_18168 = ::GD0Action1GDNodes_GD18168GDNode().jinit_GD0Action1GDNodes_GD18168GDNode_1(this);
        this.NODE_18338 = ::GD0Action1GDNodes_GD18338GDNode().jinit_GD0Action1GDNodes_GD18338GDNode_1(this);
        this.NODE_18438 = ::GD0Action1GDNodes_GD18438GDNode().jinit_GD0Action1GDNodes_GD18438GDNode_1(this);
        this.NODE_18506 = ::GD0Action1GDNodes_GD18506GDNode().jinit_GD0Action1GDNodes_GD18506GDNode_1(this);
        this.NODE_18528 = ::GD0Action1GDNodes_GD18528GDNode().jinit_GD0Action1GDNodes_GD18528GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode_1(this);
        this.NODE_18716 = ::GD0Action1GDNodes_GD18716GDNode().jinit_GD0Action1GDNodes_GD18716GDNode_1(this);
        this.NODE_18895 = ::GD0Action1GDNodes_GD18895GDNode().jinit_GD0Action1GDNodes_GD18895GDNode_1(this);
        this.NODE_18909 = ::GD0Action1GDNodes_GD18909GDNode().jinit_GD0Action1GDNodes_GD18909GDNode_1(this);
        this.NODE_19095 = ::GD0Action1GDNodes_GD19095GDNode().jinit_GD0Action1GDNodes_GD19095GDNode_1(this);
        this.NODE_19259 = ::GD0Action1GDNodes_GD19259GDNode().jinit_GD0Action1GDNodes_GD19259GDNode_1(this);
        this.NODE_19277 = ::GD0Action1GDNodes_GD19277GDNode().jinit_GD0Action1GDNodes_GD19277GDNode_1(this);
        this.NODE_19319 = ::GD0Action1GDNodes_GD19319GDNode().jinit_GD0Action1GDNodes_GD19319GDNode_1(this);
        this.NODE_19337 = ::GD0Action1GDNodes_GD19337GDNode().jinit_GD0Action1GDNodes_GD19337GDNode_1(this);
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>        this.NODE_19379 = ::GD0Action1GDNodes_GD19379GDNode().jinit_GD0Action1GDNodes_GD19379GDNode_1(this);
        this.NODE_19397 = ::GD0Action1GDNodes_GD19397GDNode().jinit_GD0Action1GDNodes_GD19397GDNode_1(this);
        this.NODE_19439 = ::GD0Action1GDNodes_GD19439GDNode().jinit_GD0Action1GDNodes_GD19439GDNode_1(this);
        this.NODE_19457 = ::GD0Action1GDNodes_GD19457GDNode().jinit_GD0Action1GDNodes_GD19457GDNode_1(this);
        this.NODE_19499 = ::GD0Action1GDNodes_GD19499GDNode().jinit_GD0Action1GDNodes_GD19499GDNode_1(this);
        this.NODE_19517 = ::GD0Action1GDNodes_GD19517GDNode().jinit_GD0Action1GDNodes_GD19517GDNode_1(this);
        this.NODE_19578 = ::GD0Action1GDNodes_GD19578GDNode().jinit_GD0Action1GDNodes_GD19578GDNode_1(this);
        this.NODE_19606 = ::GD0Action1GDNodes_GD19606GDNode().jinit_GD0Action1GDNodes_GD19606GDNode_1(this);
        this.NODE_19699 = ::GD0Action1GDNodes_GD19699GDNode().jinit_GD0Action1GDNodes_GD19699GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = ::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode().jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode_1(this);
        this.NODE_19855 = ::GD0Action1GDNodes_GD19855GDNode().jinit_GD0Action1GDNodes_GD19855GDNode_1(this);
        this.NODE_19948 = ::GD0Action1GDNodes_GD19948GDNode().jinit_GD0Action1GDNodes_GD19948GDNode_1(this);
        this.NODE_20168 = ::GD0Action1GDNodes_GD20168GDNode().jinit_GD0Action1GDNodes_GD20168GDNode_1(this);
        this.NODE_20196 = ::GD0Action1GDNodes_GD20196GDNode().jinit_GD0Action1GDNodes_GD20196GDNode_1(this);
        this.NODE_20296 = ::GD0Action1GDNodes_GD20296GDNode().jinit_GD0Action1GDNodes_GD20296GDNode_1(this);
        this.NODE_20328 = ::GD0Action1GDNodes_GD20328GDNode().jinit_GD0Action1GDNodes_GD20328GDNode_1(this);
        this.NODE_20378 = ::GD0Action1GDNodes_GD20378GDNode().jinit_GD0Action1GDNodes_GD20378GDNode_1(this);
        this.NODE_20406 = ::GD0Action1GDNodes_GD20406GDNode().jinit_GD0Action1GDNodes_GD20406GDNode_1(this);
        this.NODE_20437 = ::GD0Action1GDNodes_GD20437GDNode().jinit_GD0Action1GDNodes_GD20437GDNode_1(this);
        this.NODE_20478 = ::GD0Action1GDNodes_GD20478GDNode().jinit_GD0Action1GDNodes_GD20478GDNode_1(this);
        this.NODE_20525 = ::GD0Action1GDNodes_GD20525GDNode().jinit_GD0Action1GDNodes_GD20525GDNode_1(this);
        this.NODE_20566 = ::GD0Action1GDNodes_GD20566GDNode().jinit_GD0Action1GDNodes_GD20566GDNode_1(this);
        this.NODE_20627 = ::GD0Action1GDNodes_GD20627GDNode().jinit_GD0Action1GDNodes_GD20627GDNode_1(this);
        this.NODE_20655 = ::GD0Action1GDNodes_GD20655GDNode().jinit_GD0Action1GDNodes_GD20655GDNode_1(this);
        this.NODE_20767 = ::GD0Action1GDNodes_GD20767GDNode().jinit_GD0Action1GDNodes_GD20767GDNode_1(this);
        this.NODE_20789 = ::GD0Action1GDNodes_GD20789GDNode().jinit_GD0Action1GDNodes_GD20789GDNode_1(this);
        this.NODE_20847 = ::GD0Action1GDNodes_GD20847GDNode().jinit_GD0Action1GDNodes_GD20847GDNode_1(this);
        this.NODE_20915 = ::GD0Action1GDNodes_GD20915GDNode().jinit_GD0Action1GDNodes_GD20915GDNode_1(this);
        this.NODE_20929 = ::GD0Action1GDNodes_GD20929GDNode().jinit_GD0Action1GDNodes_GD20929GDNode_1(this);
        this.NODE_20947 = ::GD0Action1GDNodes_GD20947GDNode().jinit_GD0Action1GDNodes_GD20947GDNode_1(this);
        this.NODE_20965 = ::GD0Action1GDNodes_GD20965GDNode().jinit_GD0Action1GDNodes_GD20965GDNode_1(this);
        this.NODE_21037 = ::GD0Action1GDNodes_GD21037GDNode().jinit_GD0Action1GDNodes_GD21037GDNode_1(this);
    }

    function jinit_GD0Action1GDNodes_0() {
        if (::GD0Action1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0Action1GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Action1GDNodes();
        return this;
    }
    function staticGet_instance() {
        if (::GD0Action1GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0Action1GDNodes);
            if (!("GD0Action1GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0Action1GDNodes.instance"] &lt;- null;
                ::jstatic["GD0Action1GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Action1GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Action1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0Action1GDNodes);
        ::jstatic["GD0Action1GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Action1GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Action1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0Action1GDNodes);
        if ((::GD0Action1GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Action1GDNodes.staticSet_instance(::GD0Action1GDNodes().jinit_GD0Action1GDNodes_0());
        }
        return ::GD0Action1GDNodes.staticGet_instance();
    }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = "B: Action nodeId=N82694 - </xsl:text><xsl:value-of select="$node17158"/><xsl:text> type=ModVarScene parameters=enemyDirection,=,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17158"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.enemyDirection = 1;
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught0;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.enemyDirection = 1;
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught1;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = "B: Action nodeId=N82712 - </xsl:text><xsl:value-of select="$node17176"/><xsl:text> type=ModVarScene parameters=enemyRow,=,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17176"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.enemyRow = 1;
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught2;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.enemyRow = 1;
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught3;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = "B: Action nodeId=N82784 - </xsl:text><xsl:value-of select="$node17248"/><xsl:text> type=ModVarScene parameters=UFOTime,=,0,";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17248"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.UFOTime = 0;
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local e = jcaught4;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught4;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.UFOTime = 0;
            } catch (jcaught5v) {
                local jcaught5 = ::jcatch(jcaught5v);
                if (::jinstanceof(jcaught5, "Exception")) {
                    local e = jcaught5;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught5;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = "B: Action nodeId=N82802 - </xsl:text><xsl:value-of select="$node17266"/><xsl:text> type=ModVarScene parameters=delayNominator,=,600,";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17266"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.delayNominator = 600;
            } catch (jcaught6v) {
                local jcaught6 = ::jcatch(jcaught6v);
                if (::jinstanceof(jcaught6, "Exception")) {
                    local e = jcaught6;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught6;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.delayNominator = 600;
            } catch (jcaught7v) {
                local jcaught7 = ::jcatch(jcaught7v);
                if (::jinstanceof(jcaught7, "Exception")) {
                    local e = jcaught7;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught7;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = "B: Action nodeId=N82874 - </xsl:text><xsl:value-of select="$node17338"/><xsl:text> type=ModVarScene parameters=bombFrequency,=,2,";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17338"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.bombFrequency = 2;
            } catch (jcaught8v) {
                local jcaught8 = ::jcatch(jcaught8v);
                if (::jinstanceof(jcaught8, "Exception")) {
                    local e = jcaught8;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught8;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.bombFrequency = 2;
            } catch (jcaught9v) {
                local jcaught9 = ::jcatch(jcaught9v);
                if (::jinstanceof(jcaught9, "Exception")) {
                    local e = jcaught9;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught9;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=2 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>
    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = "B: Action nodeId=N82975 - </xsl:text><xsl:value-of select="$node17439"/><xsl:text> type=SetY parameters=Left,=,this.gdUtil.SceneWindowHeight() - Left.Height(null),";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17439"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local LeftGDGameLayerList = this.globals.LeftGDGameLayerList;
                local size2 = LeftGDGameLayerList.size_0();
                local LeftGDGameLayer = null;
                local Left = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    LeftGDGameLayer = LeftGDGameLayerList.get_1(index2);
                    Left = LeftGDGameLayer.gdObject;
                    Left.setY_1(::jint(this.gdUtil.SceneWindowHeight_0() - Left.Height_1(null)));
                    LeftGDGameLayer.updatePosition_0();
                }
            } catch (jcaught10v) {
                local jcaught10 = ::jcatch(jcaught10v);
                if (::jinstanceof(jcaught10, "Exception")) {
                    local e = jcaught10;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught10;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local LeftGDGameLayer = gameLayerArray[10];
                local Left = LeftGDGameLayer.gdObject;
                Left.setY_1(::jint(this.gdUtil.SceneWindowHeight_0() - Left.Height_1(null)));
                LeftGDGameLayer.updatePosition_0();
            } catch (jcaught11v) {
                local jcaught11 = ::jcatch(jcaught11v);
                if (::jinstanceof(jcaught11, "Exception")) {
                    local e = jcaught11;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught11;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=2 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = "B: Action nodeId=N83002 - </xsl:text><xsl:value-of select="$node17466"/><xsl:text> type=SetX parameters=Right,=,Right.Width(null),";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17466"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local RightGDGameLayerList = this.globals.RightGDGameLayerList;
                local size2 = RightGDGameLayerList.size_0();
                local RightGDGameLayer = null;
                local Right = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    RightGDGameLayer = RightGDGameLayerList.get_1(index2);
                    Right = RightGDGameLayer.gdObject;
                    Right.setX_1(Right.Width_1(null));
                    RightGDGameLayer.updatePosition_0();
                }
            } catch (jcaught12v) {
                local jcaught12 = ::jcatch(jcaught12v);
                if (::jinstanceof(jcaught12, "Exception")) {
                    local e = jcaught12;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught12;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local RightGDGameLayer = gameLayerArray[11];
                local Right = RightGDGameLayer.gdObject;
                Right.setX_1(Right.Width_1(null));
                RightGDGameLayer.updatePosition_0();
            } catch (jcaught13v) {
                local jcaught13 = ::jcatch(jcaught13v);
                if (::jinstanceof(jcaught13, "Exception")) {
                    local e = jcaught13;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught13;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=5 conditionEventPosition=2 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = "B: Action nodeId=N83065 - </xsl:text><xsl:value-of select="$node17529"/><xsl:text> type=SetY parameters=Fire,=,this.gdUtil.SceneWindowHeight() - Fire.Height(null),";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17529"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local FireGDGameLayerList = this.globals.FireGDGameLayerList;
                local size2 = FireGDGameLayerList.size_0();
                local FireGDGameLayer = null;
                local Fire = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    FireGDGameLayer = FireGDGameLayerList.get_1(index2);
                    Fire = FireGDGameLayer.gdObject;
                    Fire.setY_1(::jint(this.gdUtil.SceneWindowHeight_0() - Fire.Height_1(null)));
                    FireGDGameLayer.updatePosition_0();
                }
            } catch (jcaught14v) {
                local jcaught14 = ::jcatch(jcaught14v);
                if (::jinstanceof(jcaught14, "Exception")) {
                    local e = jcaught14;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught14;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local FireGDGameLayer = gameLayerArray[12];
                local Fire = FireGDGameLayer.gdObject;
                Fire.setY_1(::jint(this.gdUtil.SceneWindowHeight_0() - Fire.Height_1(null)));
                FireGDGameLayer.updatePosition_0();
            } catch (jcaught15v) {
                local jcaught15 = ::jcatch(jcaught15v);
                if (::jinstanceof(jcaught15, "Exception")) {
                    local e = jcaught15;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught15;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=6 conditionEventPosition=2 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = "B: Action nodeId=N83092 - </xsl:text><xsl:value-of select="$node17556"/><xsl:text> type=SetX parameters=Ship,=,(this.gdUtil.SceneWindowWidth() / 2) - (Ship.Width(null) / 2),";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17556"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                local size2 = ShipGDGameLayerList.size_0();
                local ShipGDGameLayer = null;
                local Ship = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    ShipGDGameLayer = ShipGDGameLayerList.get_1(index2);
                    Ship = ShipGDGameLayer.gdObject;
                    Ship.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Ship.Width_1(null) / 2))));
                    ShipGDGameLayer.updatePosition_0();
                }
            } catch (jcaught16v) {
                local jcaught16 = ::jcatch(jcaught16v);
                if (::jinstanceof(jcaught16, "Exception")) {
                    local e = jcaught16;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught16;
                }
            }
            return result;
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local ShipGDGameLayer = gameLayerArray[7];
                local Ship = ShipGDGameLayer.gdObject;
                Ship.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Ship.Width_1(null) / 2))));
                ShipGDGameLayer.updatePosition_0();
            } catch (jcaught17v) {
                local jcaught17 = ::jcatch(jcaught17v);
                if (::jinstanceof(jcaught17, "Exception")) {
                    local e = jcaught17;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught17;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=10 conditionEventPosition=2 
::GD0Action1GDNodes_GD17699GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD17699GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17699 = null;

    function initFields_GD0Action1GDNodes_GD17699GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17699 = "B: Action nodeId=N83235 - 17699 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,PortraitBases,0,0,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD17699GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17699);
            this.initFields_GD0Action1GDNodes_GD17699GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdLayoutGDNodes = ::GD0SpecialAnimationExternalLayoutGDNodes.getInstance_0();
            local LAYOUT = "PortraitBases";
            local size = gdLayoutGDNodes.layoutNameList.size_0();
            local key = null;
            local index = 0;
            while ((index &lt; size)) {
                key = gdLayoutGDNodes.layoutNameList.get_1(index);
                if ((::jcall(this.tsUtil, "compareTo_2", key, LAYOUT) == 0)) {
                    break;
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            local layoutGDNode = gdLayoutGDNodes.layoutGDNodeList.get_1(index);
            layoutGDNode.process_0();
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return this.process_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=10 
::GD0Action1GDNodes_GD17727GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD17727GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17727 = null;

    function initFields_GD0Action1GDNodes_GD17727GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17727 = "B: Action nodeId=N83263 - 17727 type=ResizableCapability::ResizableBehavior::SetSize parameters=Background,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,";
    }
        

        function jinit_GD0Action1GDNodes_GD17727GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17727);
            this.initFields_GD0Action1GDNodes_GD17727GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local BackgroundGDGameLayerList = this.globals.BackgroundGDGameLayerList;
                local size = BackgroundGDGameLayerList.size_0();
                local BackgroundGDGameLayer = null;
                local Background = null;
                for (local index = 0; (index &lt; size); index++) {
                    BackgroundGDGameLayer = BackgroundGDGameLayerList.get_1(index);
                    Background = BackgroundGDGameLayer.gdObject;
                    Background.updateSize_2(::jint(this.gdUtil.SceneWindowWidth_0() + 30), ::jint(this.gdUtil.SceneWindowHeight_0() + 30));
                    BackgroundGDGameLayer.updateSize_0();
                    BackgroundGDGameLayer.setScalable_0();
                    BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            } catch (jcaught18v) {
                local jcaught18 = ::jcatch(jcaught18v);
                if (::jinstanceof(jcaught18, "Exception")) {
                    local e = jcaught18;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17727), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught18;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            ::GDNode.processStats_0.call(this);
            try {
                local BackgroundGDGameLayerList = this.globals.BackgroundGDGameLayerList;
                local BackgroundGDGameLayer = BackgroundGDGameLayerList.get_1(index);
                local Background = BackgroundGDGameLayer.gdObject;
                Background.updateSize_2(::jint(this.gdUtil.SceneWindowWidth_0() + 30), ::jint(this.gdUtil.SceneWindowHeight_0() + 30));
                BackgroundGDGameLayer.updateSize_0();
                BackgroundGDGameLayer.setScalable_0();
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            } catch (jcaught19v) {
                local jcaught19 = ::jcatch(jcaught19v);
                if (::jinstanceof(jcaught19, "Exception")) {
                    local e = jcaught19;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17727), this, this.commonStrings.PROCESS, e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>                } else {
                    throw jcaught19;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BackgroundGDGameLayer = gameLayerArray[8];
                local Background = BackgroundGDGameLayer.gdObject;
                Background.updateSize_2(::jint(this.gdUtil.SceneWindowWidth_0() + 30), ::jint(this.gdUtil.SceneWindowHeight_0() + 30));
                BackgroundGDGameLayer.updateSize_0();
                BackgroundGDGameLayer.setScalable_0();
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            } catch (jcaught20v) {
                local jcaught20 = ::jcatch(jcaught20v);
                if (::jinstanceof(jcaught20, "Exception")) {
                    local e = jcaught20;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17727), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught20;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=10 
::GD0Action1GDNodes_GD17748GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD17748GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17748 = null;

    function initFields_GD0Action1GDNodes_GD17748GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17748 = "B: Action nodeId=N83284 - 17748 type=ScalableCapability::ScalableBehavior::SetValue parameters=Background,Scale,=,58 / 100,";
    }
        

        function jinit_GD0Action1GDNodes_GD17748GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17748);
            this.initFields_GD0Action1GDNodes_GD17748GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local size = this.globals.BackgroundGDGameLayerList.size_0();
                local BackgroundGDGameLayer = null;
                local Background = null;
                for (local index = 0; (index &lt; size); index++) {
                    BackgroundGDGameLayer = this.globals.BackgroundGDGameLayerList.get_1(index);
                    Background = BackgroundGDGameLayer.gdObject;
                    Background.scaleY = ::jtofloat(((58 / 100)));
                    Background.scaleX = Background.scaleY;
                    BackgroundGDGameLayer.setScalable_0();
                    BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            } catch (jcaught21v) {
                local jcaught21 = ::jcatch(jcaught21v);
                if (::jinstanceof(jcaught21, "Exception")) {
                    local e = jcaught21;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17748), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught21;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            ::GDNode.processStats_0.call(this);
            try {
                local BackgroundGDGameLayer = this.globals.BackgroundGDGameLayerList.get_1(index);
                local Background = BackgroundGDGameLayer.gdObject;
                Background.scaleY = ::jtofloat(((58 / 100)));
                Background.scaleX = Background.scaleY;
                BackgroundGDGameLayer.setScalable_0();
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            } catch (jcaught22v) {
                local jcaught22 = ::jcatch(jcaught22v);
                if (::jinstanceof(jcaught22, "Exception")) {
                    local e = jcaught22;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17748), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught22;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BackgroundGDGameLayer = gameLayerArray[8];
                local Background = BackgroundGDGameLayer.gdObject;
                Background.scaleY = ::jtofloat(((58 / 100)));
                Background.scaleX = Background.scaleY;
                BackgroundGDGameLayer.setScalable_0();
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            } catch (jcaught23v) {
                local jcaught23 = ::jcatch(jcaught23v);
                if (::jinstanceof(jcaught23, "Exception")) {
                    local e = jcaught23;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17748), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught23;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=10 
::GD0Action1GDNodes_GD17778GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD17778GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17778 = null;

    function initFields_GD0Action1GDNodes_GD17778GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17778 = "B: Action nodeId=N83314 - 17778 type=SetY parameters=Base,=,(Base.Y() - 362 - 156 - 444) + this.gdUtil.SceneWindowHeight(),";
    }
        

        function jinit_GD0Action1GDNodes_GD17778GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17778);
            this.initFields_GD0Action1GDNodes_GD17778GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local BaseGDGameLayerList = this.globals.BaseGDGameLayerList;
                local size2 = BaseGDGameLayerList.size_0();
                local BaseGDGameLayer = null;
                local Base = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    BaseGDGameLayer = BaseGDGameLayerList.get_1(index2);
                    Base = BaseGDGameLayer.gdObject;
                    Base.setY_1(::jint((::jint(::jint(::jint(Base.Y_0() - 362) - 156) - 444)) + this.gdUtil.SceneWindowHeight_0()));
                    BaseGDGameLayer.updatePosition_0();
                }
            } catch (jcaught24v) {
                local jcaught24 = ::jcatch(jcaught24v);
                if (::jinstanceof(jcaught24, "Exception")) {
                    local e = jcaught24;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17778), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught24;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local BaseGDGameLayer = gameLayerArray[19];
                local Base = BaseGDGameLayer.gdObject;
                Base.setY_1(::jint((::jint(::jint(::jint(Base.Y_0() - 362) - 156) - 444)) + this.gdUtil.SceneWindowHeight_0()));
                BaseGDGameLayer.updatePosition_0();
            } catch (jcaught25v) {
                local jcaught25 = ::jcatch(jcaught25v);
                if (::jinstanceof(jcaught25, "Exception")) {
                    local e = jcaught25;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17778), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught25;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=12 conditionEventPosition=2 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = "B: Action nodeId=N83372 - </xsl:text><xsl:value-of select="$node17836"/><xsl:text> type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,LandscapeBases,0,0,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17836"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdLayoutGDNodes = ::GD0SpecialAnimationExternalLayoutGDNodes.getInstance_0();
            local LAYOUT = "LandscapeBases";
            local size = gdLayoutGDNodes.layoutNameList.size_0();
            local key = null;
            local index = 0;
            while ((index &lt; size)) {
                key = gdLayoutGDNodes.layoutNameList.get_1(index);
                if ((::jcall(this.tsUtil, "compareTo_2", key, LAYOUT) == 0)) {
                    break;
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            local layoutGDNode = gdLayoutGDNodes.layoutGDNodeList.get_1(index);
            layoutGDNode.process_0();
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return this.process_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=12 
::GD0Action1GDNodes_GD17885GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD17885GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17885 = null;

    function initFields_GD0Action1GDNodes_GD17885GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17885 = "B: Action nodeId=N83421 - 17885 type=ScalableCapability::ScalableBehavior::SetValue parameters=Background,Scale,=,116 / 100,";
    }
        

        function jinit_GD0Action1GDNodes_GD17885GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17885);
            this.initFields_GD0Action1GDNodes_GD17885GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>            try {
                local size = this.globals.BackgroundGDGameLayerList.size_0();
                local BackgroundGDGameLayer = null;
                local Background = null;
                for (local index = 0; (index &lt; size); index++) {
                    BackgroundGDGameLayer = this.globals.BackgroundGDGameLayerList.get_1(index);
                    Background = BackgroundGDGameLayer.gdObject;
                    Background.scaleY = ::jtofloat(((116 / 100)));
                    Background.scaleX = Background.scaleY;
                    BackgroundGDGameLayer.setScalable_0();
                    BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            } catch (jcaught26v) {
                local jcaught26 = ::jcatch(jcaught26v);
                if (::jinstanceof(jcaught26, "Exception")) {
                    local e = jcaught26;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17885), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught26;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            ::GDNode.processStats_0.call(this);
            try {
                local BackgroundGDGameLayer = this.globals.BackgroundGDGameLayerList.get_1(index);
                local Background = BackgroundGDGameLayer.gdObject;
                Background.scaleY = ::jtofloat(((116 / 100)));
                Background.scaleX = Background.scaleY;
                BackgroundGDGameLayer.setScalable_0();
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            } catch (jcaught27v) {
                local jcaught27 = ::jcatch(jcaught27v);
                if (::jinstanceof(jcaught27, "Exception")) {
                    local e = jcaught27;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17885), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught27;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BackgroundGDGameLayer = gameLayerArray[8];
                local Background = BackgroundGDGameLayer.gdObject;
                Background.scaleY = ::jtofloat(((116 / 100)));
                Background.scaleX = Background.scaleY;
                BackgroundGDGameLayer.setScalable_0();
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            } catch (jcaught28v) {
                local jcaught28 = ::jcatch(jcaught28v);
                if (::jinstanceof(jcaught28, "Exception")) {
                    local e = jcaught28;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17885), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught28;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=12 
::GD0Action1GDNodes_GD17915GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD17915GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_17915 = null;

    function initFields_GD0Action1GDNodes_GD17915GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_17915 = "B: Action nodeId=N83451 - 17915 type=SetY parameters=Base,=,(Base.Y() - 362 - 156 - 30) + this.gdUtil.SceneWindowHeight(),";
    }
        

        function jinit_GD0Action1GDNodes_GD17915GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17915);
            this.initFields_GD0Action1GDNodes_GD17915GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local BaseGDGameLayerList = this.globals.BaseGDGameLayerList;
                local size2 = BaseGDGameLayerList.size_0();
                local BaseGDGameLayer = null;
                local Base = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    BaseGDGameLayer = BaseGDGameLayerList.get_1(index2);
                    Base = BaseGDGameLayer.gdObject;
                    Base.setY_1(::jint((::jint(::jint(::jint(Base.Y_0() - 362) - 156) - 30)) + this.gdUtil.SceneWindowHeight_0()));
                    BaseGDGameLayer.updatePosition_0();
                }
            } catch (jcaught29v) {
                local jcaught29 = ::jcatch(jcaught29v);
                if (::jinstanceof(jcaught29, "Exception")) {
                    local e = jcaught29;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17915), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught29;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local BaseGDGameLayer = gameLayerArray[19];
                local Base = BaseGDGameLayer.gdObject;
                Base.setY_1(::jint((::jint(::jint(::jint(Base.Y_0() - 362) - 156) - 30)) + this.gdUtil.SceneWindowHeight_0()));
                BaseGDGameLayer.updatePosition_0();
            } catch (jcaught30v) {
                local jcaught30 = ::jcatch(jcaught30v);
                if (::jinstanceof(jcaught30, "Exception")) {
                    local e = jcaught30;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_17915), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught30;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = null;
    createdGameLayer = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = "B: Action nodeId=N83541 - </xsl:text><xsl:value-of select="$node18005"/><xsl:text> type=Create parameters=,Invader1,this.gdUtil.Variable(this.globals.invader1Count) * 64,24,,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node18005"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader1GDGameLayerList = this.globals.Invader1GDGameLayerList;
            local Invader1 = this.gdObjectsFactory.Invader1GDObjectFactory.get_3(((this.imageResources.Invader1Height_1(0))), ((this.imageResources.Invader1Height_1(0))), this.globals.INVADER1_OBJECT_NAME);
            Invader1.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader1Count) * 64), 24, 6);
            this.processCreateWithGDObject_1(Invader1);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader1GDGameLayerList = this.globals.Invader1GDGameLayerList;
            local Invader1 = this.gdObjectsFactory.Invader1GDObjectFactory.get_3(((this.imageResources.Invader1Height_1(0))), ((this.imageResources.Invader1Height_1(0))), this.globals.INVADER1_OBJECT_NAME);
            Invader1.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader1Count) * 64), 24, 6);
            this.processCreateWithGDObject_1(Invader1);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local Invader1GDGameLayer = null;
            if ((this.globals.Invader1CacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[4] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[4] = 0;
                }
                Invader1GDGameLayer = this.resources.Invader1GDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.INVADER1_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[4]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                this.gameGlobals.creationIndex[4] = ::jint(this.gameGlobals.creationIndex[4] + 1);
            } else {
                Invader1GDGameLayer = this.globals.Invader1CacheGDGameLayerList.removeAt_1(0);
                Invader1GDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[4] = Invader1GDGameLayer;
            Invader1GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.Invader1GDGameLayerList.add_1(Invader1GDGameLayer);
            this.createdGameLayer = Invader1GDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local Invader1GDGameLayerList = this.globals.Invader1GDGameLayerList;
            local Invader1 = this.gdObjectsFactory.Invader1GDObjectFactory.get_3(((this.imageResources.Invader1Height_1(0))), ((this.imageResources.Invader1Height_1(0))), this.globals.INVADER1_OBJECT_NAME);
            Invader1.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader1Count) * 64), 24, 6);
            this.processCreateWithGDObject_1(Invader1);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader1GDGameLayerList = this.globals.Invader1GDGameLayerList;
                local Invader1 = this.gdObjectsFactory.Invader1GDObjectFactory.get_3(((this.imageResources.Invader1Height_1(0))), ((this.imageResources.Invader1Height_1(0))), this.globals.INVADER1_OBJECT_NAME);
                Invader1.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader1Count) * 64), 24, 6);
                this.processCreateWithGDObject_1(Invader1);
            } catch (jcaught31v) {
                local jcaught31 = ::jcatch(jcaught31v);
                if (::jinstanceof(jcaught31, "Exception")) {
                    local e = jcaught31;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught31;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local Invader1GDGameLayer = this.createdGameLayer;
                Invader1GDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert_1(Invader1GDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
::GD0Action1GDNodes_GD18027GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18027GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18027 = null;

    function initFields_GD0Action1GDNodes_GD18027GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18027 = "B: Action nodeId=N83563 - 18027 type=ModVarScene parameters=invader1Count,+,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD18027GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18027);
            this.initFields_GD0Action1GDNodes_GD18027GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>            ::GDNode.processStats_0.call(this);
            try {
                this.globals.invader1Count += (this.globals.invader1Count &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught32v) {
                local jcaught32 = ::jcatch(jcaught32v);
                if (::jinstanceof(jcaught32, "Exception")) {
                    local e = jcaught32;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18027), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught32;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.invader1Count += (this.globals.invader1Count &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught33v) {
                local jcaught33 = ::jcatch(jcaught33v);
                if (::jinstanceof(jcaught33, "Exception")) {
                    local e = jcaught33;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18027), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught33;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
::GD0Action1GDNodes_GD18045GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18045GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18045 = null;
    createdGameLayer = null;

    function initFields_GD0Action1GDNodes_GD18045GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18045 = "B: Action nodeId=N83581 - 18045 type=Create parameters=,Invader2,this.gdUtil.Variable(this.globals.invader2Count) * 64,88,,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action1GDNodes_GD18045GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18045);
            this.initFields_GD0Action1GDNodes_GD18045GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local Invader2GDGameLayerList = this.globals.Invader2GDGameLayerList;
            local Invader2 = this.gdObjectsFactory.Invader2GDObjectFactory.get_3(((this.imageResources.Invader2Height_1(0))), ((this.imageResources.Invader2Height_1(0))), this.globals.INVADER2_OBJECT_NAME);
            Invader2.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader2Count) * 64), 88, 6);
            this.processCreateWithGDObject_1(Invader2);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local Invader2GDGameLayerList = this.globals.Invader2GDGameLayerList;
            local Invader2 = this.gdObjectsFactory.Invader2GDObjectFactory.get_3(((this.imageResources.Invader2Height_1(0))), ((this.imageResources.Invader2Height_1(0))), this.globals.INVADER2_OBJECT_NAME);
            Invader2.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader2Count) * 64), 88, 6);
            this.processCreateWithGDObject_1(Invader2);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local Invader2GDGameLayer = null;
            if ((this.globals.Invader2CacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[5] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[5] = 0;
                }
                Invader2GDGameLayer = this.resources.Invader2GDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.INVADER2_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[5]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                this.gameGlobals.creationIndex[5] = ::jint(this.gameGlobals.creationIndex[5] + 1);
            } else {
                Invader2GDGameLayer = this.globals.Invader2CacheGDGameLayerList.removeAt_1(0);
                Invader2GDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[5] = Invader2GDGameLayer;
            Invader2GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.Invader2GDGameLayerList.add_1(Invader2GDGameLayer);
            this.createdGameLayer = Invader2GDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local Invader2GDGameLayerList = this.globals.Invader2GDGameLayerList;
            local Invader2 = this.gdObjectsFactory.Invader2GDObjectFactory.get_3(((this.imageResources.Invader2Height_1(0))), ((this.imageResources.Invader2Height_1(0))), this.globals.INVADER2_OBJECT_NAME);
            Invader2.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader2Count) * 64), 88, 6);
            this.processCreateWithGDObject_1(Invader2);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader1GDGameLayer = gameLayerArray[4];
                local Invader1 = Invader1GDGameLayer.gdObject;
                local Invader2GDGameLayerList = this.globals.Invader2GDGameLayerList;
                local Invader2 = this.gdObjectsFactory.Invader2GDObjectFactory.get_3(((this.imageResources.Invader2Height_1(0))), ((this.imageResources.Invader2Height_1(0))), this.globals.INVADER2_OBJECT_NAME);
                Invader2.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader2Count) * 64), 88, 6);
                this.processCreateWithGDObject_1(Invader2);
            } catch (jcaught34v) {
                local jcaught34 = ::jcatch(jcaught34v);
                if (::jinstanceof(jcaught34, "Exception")) {
                    local e = jcaught34;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18045), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught34;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local Invader2GDGameLayer = this.createdGameLayer;
</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>                Invader2GDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert_1(Invader2GDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
::GD0Action1GDNodes_GD18067GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18067GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18067 = null;

    function initFields_GD0Action1GDNodes_GD18067GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18067 = "B: Action nodeId=N83603 - 18067 type=ModVarScene parameters=invader2Count,+,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD18067GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18067);
            this.initFields_GD0Action1GDNodes_GD18067GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.invader2Count += (this.globals.invader2Count &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught35v) {
                local jcaught35 = ::jcatch(jcaught35v);
                if (::jinstanceof(jcaught35, "Exception")) {
                    local e = jcaught35;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18067), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught35;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.invader2Count += (this.globals.invader2Count &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught36v) {
                local jcaught36 = ::jcatch(jcaught36v);
                if (::jinstanceof(jcaught36, "Exception")) {
                    local e = jcaught36;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18067), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught36;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
::GD0Action1GDNodes_GD18085GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18085GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18085 = null;
    createdGameLayer = null;

    function initFields_GD0Action1GDNodes_GD18085GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18085 = "B: Action nodeId=N83621 - 18085 type=Create parameters=,Invader3,this.gdUtil.Variable(this.globals.invader3Count) * 64,152,,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action1GDNodes_GD18085GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18085);
            this.initFields_GD0Action1GDNodes_GD18085GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local Invader2GDGameLayer = gameLayerArray[5];
            local Invader2 = Invader2GDGameLayer.gdObject;
            local Invader3GDGameLayerList = this.globals.Invader3GDGameLayerList;
            local Invader3 = this.gdObjectsFactory.Invader3GDObjectFactory.get_3(((this.imageResources.Invader3Height_1(0))), ((this.imageResources.Invader3Height_1(0))), this.globals.INVADER3_OBJECT_NAME);
            Invader3.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader3Count) * 64), 152, 6);
            this.processCreateWithGDObject_1(Invader3);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local Invader2GDGameLayer = gameLayerArray[5];
            local Invader2 = Invader2GDGameLayer.gdObject;
            local Invader3GDGameLayerList = this.globals.Invader3GDGameLayerList;
            local Invader3 = this.gdObjectsFactory.Invader3GDObjectFactory.get_3(((this.imageResources.Invader3Height_1(0))), ((this.imageResources.Invader3Height_1(0))), this.globals.INVADER3_OBJECT_NAME);
            Invader3.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader3Count) * 64), 152, 6);
            this.processCreateWithGDObject_1(Invader3);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local Invader3GDGameLayer = null;
            if ((this.globals.Invader3CacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[6] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[6] = 0;
                }
                Invader3GDGameLayer = this.resources.Invader3GDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.INVADER3_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[6]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
<xsl:text>                this.gameGlobals.creationIndex[6] = ::jint(this.gameGlobals.creationIndex[6] + 1);
            } else {
                Invader3GDGameLayer = this.globals.Invader3CacheGDGameLayerList.removeAt_1(0);
                Invader3GDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[6] = Invader3GDGameLayer;
            Invader3GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.Invader3GDGameLayerList.add_1(Invader3GDGameLayer);
            this.createdGameLayer = Invader3GDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local Invader2GDGameLayer = gameLayerArray[5];
            local Invader2 = Invader2GDGameLayer.gdObject;
            local Invader3GDGameLayerList = this.globals.Invader3GDGameLayerList;
            local Invader3 = this.gdObjectsFactory.Invader3GDObjectFactory.get_3(((this.imageResources.Invader3Height_1(0))), ((this.imageResources.Invader3Height_1(0))), this.globals.INVADER3_OBJECT_NAME);
            Invader3.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader3Count) * 64), 152, 6);
            this.processCreateWithGDObject_1(Invader3);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader1GDGameLayer = gameLayerArray[4];
                local Invader1 = Invader1GDGameLayer.gdObject;
                local Invader2GDGameLayer = gameLayerArray[5];
                local Invader2 = Invader2GDGameLayer.gdObject;
                local Invader3GDGameLayerList = this.globals.Invader3GDGameLayerList;
                local Invader3 = this.gdObjectsFactory.Invader3GDObjectFactory.get_3(((this.imageResources.Invader3Height_1(0))), ((this.imageResources.Invader3Height_1(0))), this.globals.INVADER3_OBJECT_NAME);
                Invader3.set_4(this.stringUtil.EMPTY_STRING, (this.gdUtil.Variable_1(this.globals.invader3Count) * 64), 152, 6);
                this.processCreateWithGDObject_1(Invader3);
            } catch (jcaught37v) {
                local jcaught37 = ::jcatch(jcaught37v);
                if (::jinstanceof(jcaught37, "Exception")) {
                    local e = jcaught37;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18085), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught37;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local Invader3GDGameLayer = this.createdGameLayer;
                Invader3GDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert_1(Invader3GDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
::GD0Action1GDNodes_GD18107GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18107GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18107 = null;

    function initFields_GD0Action1GDNodes_GD18107GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18107 = "B: Action nodeId=N83643 - 18107 type=ModVarScene parameters=invader3Count,+,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD18107GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18107);
            this.initFields_GD0Action1GDNodes_GD18107GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.invader3Count += (this.globals.invader3Count &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught38v) {
                local jcaught38 = ::jcatch(jcaught38v);
                if (::jinstanceof(jcaught38, "Exception")) {
                    local e = jcaught38;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18107), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught38;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.invader3Count += (this.globals.invader3Count &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught39v) {
                local jcaught39 = ::jcatch(jcaught39v);
                if (::jinstanceof(jcaught39, "Exception")) {
                    local e = jcaught39;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18107), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught39;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
::GD0Action1GDNodes_GD18168GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18168GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18168 = null;
    __A = null;

    function initFields_GD0Action1GDNodes_GD18168GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18168 = "B: Action nodeId=N83704 - 18168 type=ModVarGlobalTxt parameters=player_turnleft_key,=,a,";
            this.__A = "a";
    }
        

        function jinit_GD0Action1GDNodes_GD18168GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18168);
            this.initFields_GD0Action1GDNodes_GD18168GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.player_turnleft_key = this.__A;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                this.gameGlobals.player_turnleft_key = "a";
            } catch (jcaught40v) {
                local jcaught40 = ::jcatch(jcaught40v);
                if (::jinstanceof(jcaught40, "Exception")) {
                    local e = jcaught40;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18168), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught40;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
::GD0Action1GDNodes_GD18338GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18338GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18338 = null;

    function initFields_GD0Action1GDNodes_GD18338GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18338 = "B: Action nodeId=N83874 - 18338 type=Hide parameters=Left,";
    }
        

        function jinit_GD0Action1GDNodes_GD18338GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18338);
            this.initFields_GD0Action1GDNodes_GD18338GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.LeftGDGameLayerList;
            local size2 = gdGameLayerList.size_0();
            local gdGameLayer = null;
            for (local index2 = 0; (index2 &lt; size2); index2++) {
                gdGameLayer = gdGameLayerList.get_1(index2);
                gdGameLayer.setVisible_1(false);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processIndexStats_1.call(this, index3);
            local gdGameLayerList = this.globals.LeftGDGameLayerList;
            local gdGameLayer = gdGameLayerList.get_1(index3);
            gdGameLayer.setVisible_1(false);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local LeftGDGameLayerList = this.globals.LeftGDGameLayerList;
                if ((LeftGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local LeftGDGameLayer = LeftGDGameLayerList.get_1(0);
                local Left = LeftGDGameLayer.gdObject;
                LeftGDGameLayer.setVisible_1(false);
            } catch (jcaught41v) {
                local jcaught41 = ::jcatch(jcaught41v);
                if (::jinstanceof(jcaught41, "Exception")) {
                    local e = jcaught41;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18338), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught41;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
::GD0Action1GDNodes_GD18438GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18438GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18438 = null;

    function initFields_GD0Action1GDNodes_GD18438GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18438 = "B: Action nodeId=N83974 - 18438 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),";
    }
        

        function jinit_GD0Action1GDNodes_GD18438GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18438);
            this.initFields_GD0Action1GDNodes_GD18438GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                { let jso1 = this.globals; jso1.randomValue = this.gdUtil.Random_1(30) };
            } catch (jcaught42v) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment48">
<xsl:text>                local jcaught42 = ::jcatch(jcaught42v);
                if (::jinstanceof(jcaught42, "Exception")) {
                    local e = jcaught42;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18438), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught42;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader1GDGameLayer = gameLayerArray[4];
                local Invader1 = Invader1GDGameLayer.gdObject;
                { let jso1 = this.globals; jso1.randomValue = this.gdUtil.Random_1(30) };
            } catch (jcaught43v) {
                local jcaught43 = ::jcatch(jcaught43v);
                if (::jinstanceof(jcaught43, "Exception")) {
                    local e = jcaught43;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18438), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught43;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
::GD0Action1GDNodes_GD18506GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18506GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18506 = null;
    createdGameLayer = null;

    function initFields_GD0Action1GDNodes_GD18506GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18506 = "B: Action nodeId=N84042 - 18506 type=Create parameters=,Bomb,Invader1.X() + (Invader1.Width(null) / 2),Invader1.Y(),,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action1GDNodes_GD18506GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18506);
            this.initFields_GD0Action1GDNodes_GD18506GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader1.X_0() + ((Invader1.Width_1(null) / 2))), Invader1.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader1.X_0() + ((Invader1.Width_1(null) / 2))), Invader1.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local BombGDGameLayer = null;
            if ((this.globals.BombCacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[16] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[16] = 0;
                }
                BombGDGameLayer = this.resources.BombGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.BOMB_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[16]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                this.gameGlobals.creationIndex[16] = ::jint(this.gameGlobals.creationIndex[16] + 1);
            } else {
                BombGDGameLayer = this.globals.BombCacheGDGameLayerList.removeAt_1(0);
                BombGDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer;
            BombGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.BombGDGameLayerList.add_1(BombGDGameLayer);
            this.createdGameLayer = BombGDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local Invader1GDGameLayer = gameLayerArray[4];
            local Invader1 = Invader1GDGameLayer.gdObject;
            local BombGDGameLayerList = this.globals.BombGDGameLayerList;
            local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
            Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader1.X_0() + ((Invader1.Width_1(null) / 2))), Invader1.Y_0(), 6);
            this.processCreateWithGDObject_1(Bomb);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader1GDGameLayer = gameLayerArray[4];
                local Invader1 = Invader1GDGameLayer.gdObject;
                local BombGDGameLayerList = this.globals.BombGDGameLayerList;
                local Bomb = this.gdObjectsFactory.BombGDObjectFactory.get_3(((this.imageResources.BombHeight_1(0))), ((this.imageResources.BombHeight_1(0))), this.globals.BOMB_OBJECT_NAME);
                Bomb.set_4(this.stringUtil.EMPTY_STRING, ::jint(Invader1.X_0() + ((Invader1.Width_1(null) / 2))), Invader1.Y_0(), 6);
                this.processCreateWithGDObject_1(Bomb);
            } catch (jcaught44v) {
                local jcaught44 = ::jcatch(jcaught44v);
                if (::jinstanceof(jcaught44, "Exception")) {
                    local e = jcaught44;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18506), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught44;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local BombGDGameLayer = this.createdGameLayer;
                BombGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
</xsl:text>
</xsl:template>

<xsl:template name="fragment49">
<xsl:text>                allBinaryGameLayerManager.insert_1(BombGDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
::GD0Action1GDNodes_GD18528GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18528GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18528 = null;

    function initFields_GD0Action1GDNodes_GD18528GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18528 = "B: Action nodeId=N84064 - 18528 type=ModVarScene parameters=bombCount,+,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD18528GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18528);
            this.initFields_GD0Action1GDNodes_GD18528GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.bombCount += (this.globals.bombCount &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught45v) {
                local jcaught45 = ::jcatch(jcaught45v);
                if (::jinstanceof(jcaught45, "Exception")) {
                    local e = jcaught45;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18528), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught45;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local Invader1GDGameLayer = gameLayerArray[4];
                local Invader1 = Invader1GDGameLayer.gdObject;
                this.globals.bombCount += (this.globals.bombCount &lt;= 2147483646 ? 1 : 1 - 4294967296);
            } catch (jcaught46v) {
                local jcaught46 = ::jcatch(jcaught46v);
                if (::jinstanceof(jcaught46, "Exception")) {
                    local e = jcaught46;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18528), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught46;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = "B: Action nodeId=N84092 - </xsl:text><xsl:value-of select="$node18556"/><xsl:text> type=MettreX parameters=Invader2,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node18556"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Invader2GDGameLayerList = this.globals.Invader2GDGameLayerList;
                local size2 = Invader2GDGameLayerList.size_0();
                local Invader2GDGameLayer = null;
                local Invader2 = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Invader2GDGameLayer = Invader2GDGameLayerList.get_1(index2);
                    Invader2 = Invader2GDGameLayer.gdObject;
                    Invader2.setX_1((Invader2.xP + (20 * this.gdUtil.Variable_1(this.globals.enemyDirection))));
                    Invader2GDGameLayer.updatePosition_0();
                }
            } catch (jcaught47v) {
                local jcaught47 = ::jcatch(jcaught47v);
                if (::jinstanceof(jcaught47, "Exception")) {
                    local e = jcaught47;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught47;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Invader2GDGameLayer = gameLayerArray[5];
                local Invader2 = Invader2GDGameLayer.gdObject;
                Invader2.setX_1((Invader2.xP + (20 * this.gdUtil.Variable_1(this.globals.enemyDirection))));
                Invader2GDGameLayer.updatePosition_0();
            } catch (jcaught48v) {
                local jcaught48 = ::jcatch(jcaught48v);
                if (::jinstanceof(jcaught48, "Exception")) {
                    local e = jcaught48;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>), this, this.commonStrings.PROCESS, e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment50">
<xsl:text>                } else {
                    throw jcaught48;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
::GD0Action1GDNodes_GD18716GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18716GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18716 = null;

    function initFields_GD0Action1GDNodes_GD18716GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18716 = "B: Action nodeId=N84252 - 18716 type=MettreX parameters=Invader3,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),";
    }
        

        function jinit_GD0Action1GDNodes_GD18716GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18716);
            this.initFields_GD0Action1GDNodes_GD18716GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Invader3GDGameLayerList = this.globals.Invader3GDGameLayerList;
                local size2 = Invader3GDGameLayerList.size_0();
                local Invader3GDGameLayer = null;
                local Invader3 = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Invader3GDGameLayer = Invader3GDGameLayerList.get_1(index2);
                    Invader3 = Invader3GDGameLayer.gdObject;
                    Invader3.setX_1((Invader3.xP + (20 * this.gdUtil.Variable_1(this.globals.enemyDirection))));
                    Invader3GDGameLayer.updatePosition_0();
                }
            } catch (jcaught49v) {
                local jcaught49 = ::jcatch(jcaught49v);
                if (::jinstanceof(jcaught49, "Exception")) {
                    local e = jcaught49;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18716), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught49;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Invader3GDGameLayer = gameLayerArray[6];
                local Invader3 = Invader3GDGameLayer.gdObject;
                Invader3.setX_1((Invader3.xP + (20 * this.gdUtil.Variable_1(this.globals.enemyDirection))));
                Invader3GDGameLayer.updatePosition_0();
            } catch (jcaught50v) {
                local jcaught50 = ::jcatch(jcaught50v);
                if (::jinstanceof(jcaught50, "Exception")) {
                    local e = jcaught50;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18716), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught50;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=7 
::GD0Action1GDNodes_GD18895GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18895GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18895 = null;

    function initFields_GD0Action1GDNodes_GD18895GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18895 = "B: Action nodeId=N84431 - 18895 type=ResetTimer parameters=,InvaderTimer,";
    }
        

        function jinit_GD0Action1GDNodes_GD18895GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18895);
            this.initFields_GD0Action1GDNodes_GD18895GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.globals.InvaderTimerTimeDelayHelper.setStartTime_1(this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime);
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught51v) {
                local jcaught51 = ::jcatch(jcaught51v);
                if (::jinstanceof(jcaught51, "Exception")) {
                    local e = jcaught51;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18895), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught51;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=7 
::GD0Action1GDNodes_GD18909GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD18909GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment51">
<xsl:text>    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_18909 = null;

    function initFields_GD0Action1GDNodes_GD18909GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_18909 = "B: Action nodeId=N84445 - 18909 type=PlaySoundOnChannel parameters=,lowrandom.ogg,0,30,100,,";
    }
        

        function jinit_GD0Action1GDNodes_GD18909GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18909);
            this.initFields_GD0Action1GDNodes_GD18909GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDLowrandomSound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[0], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[0].add_1(sound);
                }
                player.start_0();
            } catch (jcaught52v) {
                local jcaught52 = ::jcatch(jcaught52v);
                if (::jinstanceof(jcaught52, "Exception")) {
                    local e = jcaught52;
                this.logUtil.put_4(this.ACTION_AS_STRING_18909, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught52;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught53v) {
                local jcaught53 = ::jcatch(jcaught53v);
                if (::jinstanceof(jcaught53, "Exception")) {
                    local e = jcaught53;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_18909), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught53;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=6 
::GD0Action1GDNodes_GD19095GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19095GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19095 = null;

    function initFields_GD0Action1GDNodes_GD19095GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19095 = "B: Action nodeId=N84631 - 19095 type=ModVarScene parameters=enemyDirection,=,-1,";
    }
        

        function jinit_GD0Action1GDNodes_GD19095GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19095);
            this.initFields_GD0Action1GDNodes_GD19095GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.enemyDirection = ::jint(-1);
            } catch (jcaught54v) {
                local jcaught54 = ::jcatch(jcaught54v);
                if (::jinstanceof(jcaught54, "Exception")) {
                    local e = jcaught54;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19095), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught54;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local EnemyGDGameLayer = gameLayerArray[0];
                local Enemy = EnemyGDGameLayer.gdObject;
                this.globals.enemyDirection = ::jint(-1);
            } catch (jcaught55v) {
                local jcaught55 = ::jcatch(jcaught55v);
                if (::jinstanceof(jcaught55, "Exception")) {
                    local e = jcaught55;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19095), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught55;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=9 conditionEventPosition= 
::GD0Action1GDNodes_GD19259GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19259GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19259 = null;

</xsl:text>
</xsl:template>

<xsl:template name="fragment52">
<xsl:text>    function initFields_GD0Action1GDNodes_GD19259GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19259 = "B: Action nodeId=N84795 - 19259 type=ModVarScene parameters=delayNominator,=,125 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),";
    }
        

        function jinit_GD0Action1GDNodes_GD19259GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19259);
            this.initFields_GD0Action1GDNodes_GD19259GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((125 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught56v) {
                local jcaught56 = ::jcatch(jcaught56v);
                if (::jinstanceof(jcaught56, "Exception")) {
                    local e = jcaught56;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19259), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught56;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((125 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught57v) {
                local jcaught57 = ::jcatch(jcaught57v);
                if (::jinstanceof(jcaught57, "Exception")) {
                    local e = jcaught57;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19259), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught57;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=9 conditionEventPosition= 
::GD0Action1GDNodes_GD19277GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19277GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19277 = null;

    function initFields_GD0Action1GDNodes_GD19277GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19277 = "B: Action nodeId=N84813 - 19277 type=ModVarScene parameters=BOMB_MAX,=,9,";
    }
        

        function jinit_GD0Action1GDNodes_GD19277GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19277);
            this.initFields_GD0Action1GDNodes_GD19277GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.BOMB_MAX = 9;
            } catch (jcaught58v) {
                local jcaught58 = ::jcatch(jcaught58v);
                if (::jinstanceof(jcaught58, "Exception")) {
                    local e = jcaught58;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19277), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught58;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.BOMB_MAX = 9;
            } catch (jcaught59v) {
                local jcaught59 = ::jcatch(jcaught59v);
                if (::jinstanceof(jcaught59, "Exception")) {
                    local e = jcaught59;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19277), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught59;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=10 conditionEventPosition= 
::GD0Action1GDNodes_GD19319GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19319GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19319 = null;

    function initFields_GD0Action1GDNodes_GD19319GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
</xsl:text>
</xsl:template>

<xsl:template name="fragment53">
<xsl:text>            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19319 = "B: Action nodeId=N84855 - 19319 type=ModVarScene parameters=delayNominator,=,200 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),";
    }
        

        function jinit_GD0Action1GDNodes_GD19319GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19319);
            this.initFields_GD0Action1GDNodes_GD19319GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((200 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught60v) {
                local jcaught60 = ::jcatch(jcaught60v);
                if (::jinstanceof(jcaught60, "Exception")) {
                    local e = jcaught60;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19319), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught60;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((200 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught61v) {
                local jcaught61 = ::jcatch(jcaught61v);
                if (::jinstanceof(jcaught61, "Exception")) {
                    local e = jcaught61;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19319), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught61;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=10 conditionEventPosition= 
::GD0Action1GDNodes_GD19337GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19337GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19337 = null;

    function initFields_GD0Action1GDNodes_GD19337GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19337 = "B: Action nodeId=N84873 - 19337 type=ModVarScene parameters=BOMB_MAX,=,8,";
    }
        

        function jinit_GD0Action1GDNodes_GD19337GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19337);
            this.initFields_GD0Action1GDNodes_GD19337GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.BOMB_MAX = 8;
            } catch (jcaught62v) {
                local jcaught62 = ::jcatch(jcaught62v);
                if (::jinstanceof(jcaught62, "Exception")) {
                    local e = jcaught62;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19337), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught62;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.BOMB_MAX = 8;
            } catch (jcaught63v) {
                local jcaught63 = ::jcatch(jcaught63v);
                if (::jinstanceof(jcaught63, "Exception")) {
                    local e = jcaught63;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19337), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught63;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=11 conditionEventPosition= 
::GD0Action1GDNodes_GD19379GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19379GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19379 = null;

    function initFields_GD0Action1GDNodes_GD19379GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19379 = "B: Action nodeId=N84915 - 19379 type=ModVarScene parameters=delayNominator,=,300 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),";
</xsl:text>
</xsl:template>

<xsl:template name="fragment54">
<xsl:text>    }
        

        function jinit_GD0Action1GDNodes_GD19379GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19379);
            this.initFields_GD0Action1GDNodes_GD19379GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((300 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught64v) {
                local jcaught64 = ::jcatch(jcaught64v);
                if (::jinstanceof(jcaught64, "Exception")) {
                    local e = jcaught64;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19379), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught64;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((300 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught65v) {
                local jcaught65 = ::jcatch(jcaught65v);
                if (::jinstanceof(jcaught65, "Exception")) {
                    local e = jcaught65;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19379), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught65;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=11 conditionEventPosition= 
::GD0Action1GDNodes_GD19397GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19397GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19397 = null;

    function initFields_GD0Action1GDNodes_GD19397GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19397 = "B: Action nodeId=N84933 - 19397 type=ModVarScene parameters=BOMB_MAX,=,7,";
    }
        

        function jinit_GD0Action1GDNodes_GD19397GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19397);
            this.initFields_GD0Action1GDNodes_GD19397GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.BOMB_MAX = 7;
            } catch (jcaught66v) {
                local jcaught66 = ::jcatch(jcaught66v);
                if (::jinstanceof(jcaught66, "Exception")) {
                    local e = jcaught66;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19397), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught66;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.BOMB_MAX = 7;
            } catch (jcaught67v) {
                local jcaught67 = ::jcatch(jcaught67v);
                if (::jinstanceof(jcaught67, "Exception")) {
                    local e = jcaught67;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19397), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught67;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=12 conditionEventPosition= 
::GD0Action1GDNodes_GD19439GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19439GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19439 = null;

    function initFields_GD0Action1GDNodes_GD19439GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19439 = "B: Action nodeId=N84975 - 19439 type=ModVarScene parameters=delayNominator,=,400 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),";
    }
        

        function jinit_GD0Action1GDNodes_GD19439GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19439);
            this.initFields_GD0Action1GDNodes_GD19439GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((400 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught68v) {
                local jcaught68 = ::jcatch(jcaught68v);
                if (::jinstanceof(jcaught68, "Exception")) {
                    local e = jcaught68;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19439), this, this.commonStrings.PROCESS, e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment55">
<xsl:text>                } else {
                    throw jcaught68;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((400 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught69v) {
                local jcaught69 = ::jcatch(jcaught69v);
                if (::jinstanceof(jcaught69, "Exception")) {
                    local e = jcaught69;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19439), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught69;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=12 conditionEventPosition= 
::GD0Action1GDNodes_GD19457GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19457GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19457 = null;

    function initFields_GD0Action1GDNodes_GD19457GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19457 = "B: Action nodeId=N84993 - 19457 type=ModVarScene parameters=BOMB_MAX,=,6,";
    }
        

        function jinit_GD0Action1GDNodes_GD19457GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19457);
            this.initFields_GD0Action1GDNodes_GD19457GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.BOMB_MAX = 6;
            } catch (jcaught70v) {
                local jcaught70 = ::jcatch(jcaught70v);
                if (::jinstanceof(jcaught70, "Exception")) {
                    local e = jcaught70;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19457), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught70;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.BOMB_MAX = 6;
            } catch (jcaught71v) {
                local jcaught71 = ::jcatch(jcaught71v);
                if (::jinstanceof(jcaught71, "Exception")) {
                    local e = jcaught71;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19457), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught71;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=13 conditionEventPosition= 
::GD0Action1GDNodes_GD19499GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19499GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19499 = null;

    function initFields_GD0Action1GDNodes_GD19499GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19499 = "B: Action nodeId=N85035 - 19499 type=ModVarScene parameters=delayNominator,=,500 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),";
    }
        

        function jinit_GD0Action1GDNodes_GD19499GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19499);
            this.initFields_GD0Action1GDNodes_GD19499GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((500 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught72v) {
                local jcaught72 = ::jcatch(jcaught72v);
                if (::jinstanceof(jcaught72, "Exception")) {
                    local e = jcaught72;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19499), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught72;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                { let jso1 = this.globals; jso1.delayNominator = ((500 * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)) };
            } catch (jcaught73v) {
                local jcaught73 = ::jcatch(jcaught73v);
                if (::jinstanceof(jcaught73, "Exception")) {
                    local e = jcaught73;
</xsl:text>
</xsl:template>

<xsl:template name="fragment56">
<xsl:text>                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19499), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught73;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=13 conditionEventPosition= 
::GD0Action1GDNodes_GD19517GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19517GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19517 = null;

    function initFields_GD0Action1GDNodes_GD19517GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19517 = "B: Action nodeId=N85053 - 19517 type=ModVarScene parameters=BOMB_MAX,=,6,";
    }
        

        function jinit_GD0Action1GDNodes_GD19517GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19517);
            this.initFields_GD0Action1GDNodes_GD19517GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.BOMB_MAX = 6;
            } catch (jcaught74v) {
                local jcaught74 = ::jcatch(jcaught74v);
                if (::jinstanceof(jcaught74, "Exception")) {
                    local e = jcaught74;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19517), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught74;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                this.globals.BOMB_MAX = 6;
            } catch (jcaught75v) {
                local jcaught75 = ::jcatch(jcaught75v);
                if (::jinstanceof(jcaught75, "Exception")) {
                    local e = jcaught75;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19517), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught75;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
::GD0Action1GDNodes_GD19578GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19578GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19578 = null;

    function initFields_GD0Action1GDNodes_GD19578GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19578 = "B: Action nodeId=N85114 - 19578 type=ShowLayer parameters=,Overlay,";
    }
        

        function jinit_GD0Action1GDNodes_GD19578GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19578);
            this.initFields_GD0Action1GDNodes_GD19578GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught76v) {
                local jcaught76 = ::jcatch(jcaught76v);
                if (::jinstanceof(jcaught76, "Exception")) {
                    local e = jcaught76;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19578), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught76;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
::GD0Action1GDNodes_GD19606GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19606GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19606 = null;

    function initFields_GD0Action1GDNodes_GD19606GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment57">
<xsl:text>            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19606 = "B: Action nodeId=N85142 - 19606 type=Show parameters=Right,,";
    }
        

        function jinit_GD0Action1GDNodes_GD19606GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19606);
            this.initFields_GD0Action1GDNodes_GD19606GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.RightGDGameLayerList;
            local size2 = gdGameLayerList.size_0();
            local gdGameLayer = null;
            for (local index2 = 0; (index2 &lt; size2); index2++) {
                gdGameLayer = gdGameLayerList.get_1(index2);
                gdGameLayer.setVisible_1(true);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processIndexStats_1.call(this, index3);
            local gdGameLayerList = this.globals.RightGDGameLayerList;
            local gdGameLayer = gdGameLayerList.get_1(index3);
            gdGameLayer.setVisible_1(true);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local RightGDGameLayerList = this.globals.RightGDGameLayerList;
                if ((RightGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local RightGDGameLayer = RightGDGameLayerList.get_1(0);
                local Right = RightGDGameLayer.gdObject;
                RightGDGameLayer.setVisible_1(true);
            } catch (jcaught77v) {
                local jcaught77 = ::jcatch(jcaught77v);
                if (::jinstanceof(jcaught77, "Exception")) {
                    local e = jcaught77;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19606), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught77;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
::GD0Action1GDNodes_GD19699GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19699GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19699 = null;

    function initFields_GD0Action1GDNodes_GD19699GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19699 = "B: Action nodeId=N85235 - 19699 type=MettreX parameters=Ship,-,180 * this.gdUtil.TimeDelta(),";
    }
        

        function jinit_GD0Action1GDNodes_GD19699GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19699);
            this.initFields_GD0Action1GDNodes_GD19699GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                local size2 = ShipGDGameLayerList.size_0();
                local ShipGDGameLayer = null;
                local Ship = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    ShipGDGameLayer = ShipGDGameLayerList.get_1(index2);
                    Ship = ShipGDGameLayer.gdObject;
                    Ship.setX_1(((Ship.xP).tofloat() - (180.0 * this.gdUtil.TimeDelta_0())));
                    ShipGDGameLayer.updatePosition_0();
                }
            } catch (jcaught78v) {
                local jcaught78 = ::jcatch(jcaught78v);
                if (::jinstanceof(jcaught78, "Exception")) {
                    local e = jcaught78;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19699), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught78;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                if ((ShipGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
                local Ship = ShipGDGameLayer.gdObject;
                Ship.setX_1(((Ship.xP).tofloat() - (180.0 * this.gdUtil.TimeDelta_0())));
                ShipGDGameLayer.updatePosition_0();
            } catch (jcaught79v) {
                local jcaught79 = ::jcatch(jcaught79v);
                if (::jinstanceof(jcaught79, "Exception")) {
                    local e = jcaught79;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19699), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught79;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
::GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = null;

    function initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment58">
<xsl:text>            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = "B: Action nodeId=N85302 - </xsl:text><xsl:value-of select="$node19766"/><xsl:text> type=MettreX parameters=Ship,+,180 * this.gdUtil.TimeDelta(),";
    }
        

        function jinit_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node19766"/><xsl:text>);
            this.initFields_GD0Action1GDNodes_GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                local size2 = ShipGDGameLayerList.size_0();
                local ShipGDGameLayer = null;
                local Ship = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    ShipGDGameLayer = ShipGDGameLayerList.get_1(index2);
                    Ship = ShipGDGameLayer.gdObject;
                    Ship.setX_1(((Ship.xP).tofloat() + (180.0 * this.gdUtil.TimeDelta_0())));
                    ShipGDGameLayer.updatePosition_0();
                }
            } catch (jcaught80v) {
                local jcaught80 = ::jcatch(jcaught80v);
                if (::jinstanceof(jcaught80, "Exception")) {
                    local e = jcaught80;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught80;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                if ((ShipGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
                local Ship = ShipGDGameLayer.gdObject;
                Ship.setX_1(((Ship.xP).tofloat() + (180.0 * this.gdUtil.TimeDelta_0())));
                ShipGDGameLayer.updatePosition_0();
            } catch (jcaught81v) {
                local jcaught81 = ::jcatch(jcaught81v);
                if (::jinstanceof(jcaught81, "Exception")) {
                    local e = jcaught81;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught81;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
::GD0Action1GDNodes_GD19855GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19855GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19855 = null;

    function initFields_GD0Action1GDNodes_GD19855GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19855 = "B: Action nodeId=N85391 - 19855 type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,";
    }
        

        function jinit_GD0Action1GDNodes_GD19855GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19855);
            this.initFields_GD0Action1GDNodes_GD19855GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDLaserretro004Sound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[1], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[1].add_1(sound);
                }
                player.start_0();
            } catch (jcaught82v) {
                local jcaught82 = ::jcatch(jcaught82v);
                if (::jinstanceof(jcaught82, "Exception")) {
                    local e = jcaught82;
                this.logUtil.put_4(this.ACTION_AS_STRING_19855, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught82;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught83v) {
                local jcaught83 = ::jcatch(jcaught83v);
                if (::jinstanceof(jcaught83, "Exception")) {
                    local e = jcaught83;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19855), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught83;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=17 
::GD0Action1GDNodes_GD19948GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD19948GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment59">
<xsl:text>    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_19948 = null;

    function initFields_GD0Action1GDNodes_GD19948GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_19948 = "B: Action nodeId=N85484 - 19948 type=MettreX parameters=Ship,-,180 * this.gdUtil.TimeDelta(),";
    }
        

        function jinit_GD0Action1GDNodes_GD19948GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19948);
            this.initFields_GD0Action1GDNodes_GD19948GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                local size2 = ShipGDGameLayerList.size_0();
                local ShipGDGameLayer = null;
                local Ship = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    ShipGDGameLayer = ShipGDGameLayerList.get_1(index2);
                    Ship = ShipGDGameLayer.gdObject;
                    Ship.setX_1(((Ship.xP).tofloat() - (180.0 * this.gdUtil.TimeDelta_0())));
                    ShipGDGameLayer.updatePosition_0();
                }
            } catch (jcaught84v) {
                local jcaught84 = ::jcatch(jcaught84v);
                if (::jinstanceof(jcaught84, "Exception")) {
                    local e = jcaught84;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19948), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught84;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                if ((ShipGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
                local Ship = ShipGDGameLayer.gdObject;
                Ship.setX_1(((Ship.xP).tofloat() - (180.0 * this.gdUtil.TimeDelta_0())));
                ShipGDGameLayer.updatePosition_0();
            } catch (jcaught85v) {
                local jcaught85 = ::jcatch(jcaught85v);
                if (::jinstanceof(jcaught85, "Exception")) {
                    local e = jcaught85;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_19948), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught85;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
::GD0Action1GDNodes_GD20168GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20168GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20168 = null;

    function initFields_GD0Action1GDNodes_GD20168GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20168 = "B: Action nodeId=N85704 - 20168 type=Delete parameters=Bullet,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20168GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20168);
            this.initFields_GD0Action1GDNodes_GD20168GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BulletRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BulletGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BulletGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local EnemyGDGameLayer = gameLayerArray[25];
                local Enemy = EnemyGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught86v) {
                local jcaught86 = ::jcatch(jcaught86v);
                if (::jinstanceof(jcaught86, "Exception")) {
                    local e = jcaught86;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20168), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught86;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local EnemyGDGameLayer = gameLayerArray[25];
                local Enemy = EnemyGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught87v) {
                local jcaught87 = ::jcatch(jcaught87v);
                if (::jinstanceof(jcaught87, "Exception")) {
                    local e = jcaught87;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20168), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught87;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment60">
<xsl:text>        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
::GD0Action1GDNodes_GD20196GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20196GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20196 = null;

    function initFields_GD0Action1GDNodes_GD20196GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20196 = "B: Action nodeId=N85732 - 20196 type=ModVarScene parameters=enemyCount,-,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD20196GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20196);
            this.initFields_GD0Action1GDNodes_GD20196GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.enemyCount -= (this.globals.enemyCount &gt;= -2147483647 ? 1 : 1 - 4294967296);
            } catch (jcaught88v) {
                local jcaught88 = ::jcatch(jcaught88v);
                if (::jinstanceof(jcaught88, "Exception")) {
                    local e = jcaught88;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20196), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught88;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local EnemyGDGameLayer = gameLayerArray[25];
                local Enemy = EnemyGDGameLayer.gdObject;
                this.globals.enemyCount -= (this.globals.enemyCount &gt;= -2147483647 ? 1 : 1 - 4294967296);
            } catch (jcaught89v) {
                local jcaught89 = ::jcatch(jcaught89v);
                if (::jinstanceof(jcaught89, "Exception")) {
                    local e = jcaught89;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20196), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught89;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
::GD0Action1GDNodes_GD20296GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20296GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20296 = null;

    function initFields_GD0Action1GDNodes_GD20296GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20296 = "B: Action nodeId=N85832 - 20296 type=Delete parameters=Bomb,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20296GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20296);
            this.initFields_GD0Action1GDNodes_GD20296GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BombRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BombGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BombGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BombGDGameLayer = gameLayerArray[41];
                local Bomb = BombGDGameLayer.gdObject;
                BombGDGameLayer.setDestroyed_1(true);
            } catch (jcaught90v) {
                local jcaught90 = ::jcatch(jcaught90v);
                if (::jinstanceof(jcaught90, "Exception")) {
                    local e = jcaught90;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20296), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught90;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BombGDGameLayer = gameLayerArray[41];
                local Bomb = BombGDGameLayer.gdObject;
                BombGDGameLayer.setDestroyed_1(true);
            } catch (jcaught91v) {
                local jcaught91 = ::jcatch(jcaught91v);
                if (::jinstanceof(jcaught91, "Exception")) {
                    local e = jcaught91;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20296), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught91;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment61">
<xsl:text>        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
::GD0Action1GDNodes_GD20328GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20328GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20328 = null;

    function initFields_GD0Action1GDNodes_GD20328GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20328 = "B: Action nodeId=N85864 - 20328 type=PlaySoundOnChannel parameters=,retro_explosion_short_07.ogg,2,30,100,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20328GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20328);
            this.initFields_GD0Action1GDNodes_GD20328GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDRetroExplosionShort07Sound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[2], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[2].add_1(sound);
                }
                player.start_0();
            } catch (jcaught92v) {
                local jcaught92 = ::jcatch(jcaught92v);
                if (::jinstanceof(jcaught92, "Exception")) {
                    local e = jcaught92;
                this.logUtil.put_4(this.ACTION_AS_STRING_20328, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught92;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught93v) {
                local jcaught93 = ::jcatch(jcaught93v);
                if (::jinstanceof(jcaught93, "Exception")) {
                    local e = jcaught93;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20328), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught93;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
::GD0Action1GDNodes_GD20378GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20378GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20378 = null;

    function initFields_GD0Action1GDNodes_GD20378GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20378 = "B: Action nodeId=N85914 - 20378 type=Delete parameters=Bullet,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20378GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20378);
            this.initFields_GD0Action1GDNodes_GD20378GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BulletRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BulletGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BulletGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught94v) {
                local jcaught94 = ::jcatch(jcaught94v);
                if (::jinstanceof(jcaught94, "Exception")) {
                    local e = jcaught94;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20378), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught94;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught95v) {
                local jcaught95 = ::jcatch(jcaught95v);
                if (::jinstanceof(jcaught95, "Exception")) {
                    local e = jcaught95;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20378), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught95;
                }
            }
            return true;
</xsl:text>
</xsl:template>

<xsl:template name="fragment62">
<xsl:text>        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
::GD0Action1GDNodes_GD20406GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20406GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20406 = null;

    function initFields_GD0Action1GDNodes_GD20406GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20406 = "B: Action nodeId=N85942 - 20406 type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20406GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20406);
            this.initFields_GD0Action1GDNodes_GD20406GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDRetroExplosionShort10Sound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[2], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[2].add_1(sound);
                }
                player.start_0();
            } catch (jcaught96v) {
                local jcaught96 = ::jcatch(jcaught96v);
                if (::jinstanceof(jcaught96, "Exception")) {
                    local e = jcaught96;
                this.logUtil.put_4(this.ACTION_AS_STRING_20406, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught96;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught97v) {
                local jcaught97 = ::jcatch(jcaught97v);
                if (::jinstanceof(jcaught97, "Exception")) {
                    local e = jcaught97;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20406), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught97;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=24 conditionEventPosition= 
::GD0Action1GDNodes_GD20437GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20437GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20437 = null;

    function initFields_GD0Action1GDNodes_GD20437GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20437 = "B: Action nodeId=N85973 - 20437 type=MettreY parameters=Bullet,-,(340 * this.gdUtil.TimeDelta()) * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),";
    }
        

        function jinit_GD0Action1GDNodes_GD20437GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20437);
            this.initFields_GD0Action1GDNodes_GD20437GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
                local size2 = BulletGDGameLayerList.size_0();
                local BulletGDGameLayer = null;
                local Bullet = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    BulletGDGameLayer = BulletGDGameLayerList.get_1(index2);
                    Bullet = BulletGDGameLayer.gdObject;
                    Bullet.setY_1((Bullet.yP - ((((340.0 * this.gdUtil.TimeDelta_0())) * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator))));
                    BulletGDGameLayer.updatePosition_0();
                }
            } catch (jcaught98v) {
                local jcaught98 = ::jcatch(jcaught98v);
                if (::jinstanceof(jcaught98, "Exception")) {
                    local e = jcaught98;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20437), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught98;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                Bullet.setY_1((Bullet.yP - ((((340.0 * this.gdUtil.TimeDelta_0())) * this.gdUtil.GlobalVariable_1(this.gameGlobals.difficultyNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator))));
                BulletGDGameLayer.updatePosition_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment63">
<xsl:text>            } catch (jcaught99v) {
                local jcaught99 = ::jcatch(jcaught99v);
                if (::jinstanceof(jcaught99, "Exception")) {
                    local e = jcaught99;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20437), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught99;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=24 
::GD0Action1GDNodes_GD20478GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20478GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20478 = null;

    function initFields_GD0Action1GDNodes_GD20478GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20478 = "B: Action nodeId=N86014 - 20478 type=Delete parameters=Bullet,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20478GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20478);
            this.initFields_GD0Action1GDNodes_GD20478GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BulletRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BulletGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BulletGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught100v) {
                local jcaught100 = ::jcatch(jcaught100v);
                if (::jinstanceof(jcaught100, "Exception")) {
                    local e = jcaught100;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20478), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught100;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BulletGDGameLayer = gameLayerArray[9];
                local Bullet = BulletGDGameLayer.gdObject;
                BulletGDGameLayer.setDestroyed_1(true);
            } catch (jcaught101v) {
                local jcaught101 = ::jcatch(jcaught101v);
                if (::jinstanceof(jcaught101, "Exception")) {
                    local e = jcaught101;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20478), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught101;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=26 conditionEventPosition= 
::GD0Action1GDNodes_GD20525GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20525GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20525 = null;

    function initFields_GD0Action1GDNodes_GD20525GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20525 = "B: Action nodeId=N86061 - 20525 type=MettreY parameters=Bomb,+,180 * this.gdUtil.TimeDelta(),";
    }
        

        function jinit_GD0Action1GDNodes_GD20525GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20525);
            this.initFields_GD0Action1GDNodes_GD20525GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local BombGDGameLayerList = this.globals.BombGDGameLayerList;
                local size2 = BombGDGameLayerList.size_0();
                local BombGDGameLayer = null;
                local Bomb = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    BombGDGameLayer = BombGDGameLayerList.get_1(index2);
                    Bomb = BombGDGameLayer.gdObject;
                    Bomb.setY_1(((Bomb.yP).tofloat() + (180.0 * this.gdUtil.TimeDelta_0())));
                    BombGDGameLayer.updatePosition_0();
                }
            } catch (jcaught102v) {
                local jcaught102 = ::jcatch(jcaught102v);
                if (::jinstanceof(jcaught102, "Exception")) {
                    local e = jcaught102;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20525), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught102;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local BombGDGameLayer = gameLayerArray[16];
</xsl:text>
</xsl:template>

<xsl:template name="fragment64">
<xsl:text>                local Bomb = BombGDGameLayer.gdObject;
                Bomb.setY_1(((Bomb.yP).tofloat() + (180.0 * this.gdUtil.TimeDelta_0())));
                BombGDGameLayer.updatePosition_0();
            } catch (jcaught103v) {
                local jcaught103 = ::jcatch(jcaught103v);
                if (::jinstanceof(jcaught103, "Exception")) {
                    local e = jcaught103;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20525), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught103;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setY_1(y);
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=26 
::GD0Action1GDNodes_GD20566GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20566GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20566 = null;

    function initFields_GD0Action1GDNodes_GD20566GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20566 = "B: Action nodeId=N86102 - 20566 type=Delete parameters=Bomb,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20566GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20566);
            this.initFields_GD0Action1GDNodes_GD20566GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BombRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BombGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BombGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BombGDGameLayer = gameLayerArray[16];
                local Bomb = BombGDGameLayer.gdObject;
                BombGDGameLayer.setDestroyed_1(true);
            } catch (jcaught104v) {
                local jcaught104 = ::jcatch(jcaught104v);
                if (::jinstanceof(jcaught104, "Exception")) {
                    local e = jcaught104;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20566), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught104;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BombGDGameLayer = gameLayerArray[16];
                local Bomb = BombGDGameLayer.gdObject;
                BombGDGameLayer.setDestroyed_1(true);
            } catch (jcaught105v) {
                local jcaught105 = ::jcatch(jcaught105v);
                if (::jinstanceof(jcaught105, "Exception")) {
                    local e = jcaught105;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20566), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught105;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
::GD0Action1GDNodes_GD20627GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20627GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20627 = null;

    function initFields_GD0Action1GDNodes_GD20627GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20627 = "B: Action nodeId=N86163 - 20627 type=Delete parameters=Bomb,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20627GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20627);
            this.initFields_GD0Action1GDNodes_GD20627GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.BombRemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local BombGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                BombGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BombGDGameLayer = gameLayerArray[16];
                local Bomb = BombGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BombGDGameLayer.setDestroyed_1(true);
            } catch (jcaught106v) {
                local jcaught106 = ::jcatch(jcaught106v);
                if (::jinstanceof(jcaught106, "Exception")) {
                    local e = jcaught106;
</xsl:text>
</xsl:template>

<xsl:template name="fragment65">
<xsl:text>                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20627), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught106;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local BombGDGameLayer = gameLayerArray[16];
                local Bomb = BombGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                BombGDGameLayer.setDestroyed_1(true);
            } catch (jcaught107v) {
                local jcaught107 = ::jcatch(jcaught107v);
                if (::jinstanceof(jcaught107, "Exception")) {
                    local e = jcaught107;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20627), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught107;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
::GD0Action1GDNodes_GD20655GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20655GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20655 = null;

    function initFields_GD0Action1GDNodes_GD20655GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20655 = "B: Action nodeId=N86191 - 20655 type=ModVarScene parameters=bombCount,-,1,";
    }
        

        function jinit_GD0Action1GDNodes_GD20655GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20655);
            this.initFields_GD0Action1GDNodes_GD20655GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.bombCount -= (this.globals.bombCount &gt;= -2147483647 ? 1 : 1 - 4294967296);
            } catch (jcaught108v) {
                local jcaught108 = ::jcatch(jcaught108v);
                if (::jinstanceof(jcaught108, "Exception")) {
                    local e = jcaught108;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20655), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught108;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local BombGDGameLayer = gameLayerArray[16];
                local Bomb = BombGDGameLayer.gdObject;
                local BaseGDGameLayer = gameLayerArray[44];
                local Base = BaseGDGameLayer.gdObject;
                this.globals.bombCount -= (this.globals.bombCount &gt;= -2147483647 ? 1 : 1 - 4294967296);
            } catch (jcaught109v) {
                local jcaught109 = ::jcatch(jcaught109v);
                if (::jinstanceof(jcaught109, "Exception")) {
                    local e = jcaught109;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20655), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught109;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=29 
::GD0Action1GDNodes_GD20767GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20767GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20767 = null;
    createdGameLayer = null;

    function initFields_GD0Action1GDNodes_GD20767GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20767 = "B: Action nodeId=N86303 - 20767 type=Create parameters=,UFO,0,30,,";
            this.createdGameLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
        

        function jinit_GD0Action1GDNodes_GD20767GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20767);
            this.initFields_GD0Action1GDNodes_GD20767GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local UFOGDGameLayerList = this.globals.UFOGDGameLayerList;
            local UFO = this.gdObjectsFactory.UFOGDObjectFactory.get_3(((this.imageResources.UFOHeight_1(0))), ((this.imageResources.UFOHeight_1(0))), this.globals.UFO_OBJECT_NAME);
            UFO.set_4(this.stringUtil.EMPTY_STRING, 0, 30, 6);
            this.processCreateWithGDObject_1(UFO);
            this.processEnd_0();
            return true;
        }
        

        function processCreate_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local UFOGDGameLayerList = this.globals.UFOGDGameLayerList;
            local UFO = this.gdObjectsFactory.UFOGDObjectFactory.get_3(((this.imageResources.UFOHeight_1(0))), ((this.imageResources.UFOHeight_1(0))), this.globals.UFO_OBJECT_NAME);
            UFO.set_4(this.stringUtil.EMPTY_STRING, 0, 30, 6);
            this.processCreateWithGDObject_1(UFO);
            return true;
        }
        

        function processCreateWithGDObject_1(gdObject) {
            ::GDNode.processCreateStats_1.call(this, gdObject);
</xsl:text>
</xsl:template>

<xsl:template name="fragment66">
<xsl:text>            local stringBuilder = ::StringMaker().jinit_StringMaker_0();
            local UFOGDGameLayer = null;
            if ((this.globals.UFOCacheGDGameLayerList.size_0() &lt; 1)) {
                if ((this.gameGlobals.creationIndex[15] == ::Integer.staticGet_MAX_VALUE())) {
                    this.gameGlobals.creationIndex[15] = 0;
                }
                UFOGDGameLayer = this.resources.UFOGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.UFO_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(this.gameGlobals.creationIndex[15]), "toString_0"), gdObject, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                this.gameGlobals.creationIndex[15] = ::jint(this.gameGlobals.creationIndex[15] + 1);
            } else {
                UFOGDGameLayer = this.globals.UFOCacheGDGameLayerList.removeAt_1(0);
                UFOGDGameLayer.setGDObject_1(gdObject);
            }
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            this.gameGlobals.tempGameLayerArray[15] = UFOGDGameLayer;
            UFOGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            this.globals.UFOGDGameLayerList.add_1(UFOGDGameLayer);
            this.createdGameLayer = UFOGDGameLayer;
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processCreateGD_1(gameLayerArray) {
            local UFOGDGameLayerList = this.globals.UFOGDGameLayerList;
            local UFO = this.gdObjectsFactory.UFOGDObjectFactory.get_3(((this.imageResources.UFOHeight_1(0))), ((this.imageResources.UFOHeight_1(0))), this.globals.UFO_OBJECT_NAME);
            UFO.set_4(this.stringUtil.EMPTY_STRING, 0, 30, 6);
            this.processCreateWithGDObject_1(UFO);
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local UFOGDGameLayerList = this.globals.UFOGDGameLayerList;
                local UFO = this.gdObjectsFactory.UFOGDObjectFactory.get_3(((this.imageResources.UFOHeight_1(0))), ((this.imageResources.UFOHeight_1(0))), this.globals.UFO_OBJECT_NAME);
                UFO.set_4(this.stringUtil.EMPTY_STRING, 0, 30, 6);
                this.processCreateWithGDObject_1(UFO);
            } catch (jcaught110v) {
                local jcaught110 = ::jcatch(jcaught110v);
                if (::jinstanceof(jcaught110, "Exception")) {
                    local e = jcaught110;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20767), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught110;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        

        function processEnd_0() {
            ::GDNode.processEndStats_0.call(this);
            if ((this.createdGameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                local UFOGDGameLayer = this.createdGameLayer;
                UFOGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                local abToGBUtil = ::ABToGBUtil.getInstance_0();
                local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert_1(UFOGDGameLayer);
            } else {
            }
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=29 
::GD0Action1GDNodes_GD20789GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20789GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20789 = null;

    function initFields_GD0Action1GDNodes_GD20789GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20789 = "B: Action nodeId=N86325 - 20789 type=ResetTimer parameters=,UFOTimer,";
    }
        

        function jinit_GD0Action1GDNodes_GD20789GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20789);
            this.initFields_GD0Action1GDNodes_GD20789GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.globals.UFOTimerTimeDelayHelper.setStartTime_1(this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime);
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught111v) {
                local jcaught111 = ::jcatch(jcaught111v);
                if (::jinstanceof(jcaught111, "Exception")) {
                    local e = jcaught111;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20789), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught111;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=30 
::GD0Action1GDNodes_GD20847GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20847GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20847 = null;

    function initFields_GD0Action1GDNodes_GD20847GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment67">
<xsl:text>            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20847 = "B: Action nodeId=N86383 - 20847 type=PlaySoundOnChannel parameters=,twotone2.ogg,5,5,100,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20847GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20847);
            this.initFields_GD0Action1GDNodes_GD20847GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDTwotone2Sound.getInstance_0();
                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[5], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[5].add_1(sound);
                }
                player.start_0();
            } catch (jcaught112v) {
                local jcaught112 = ::jcatch(jcaught112v);
                if (::jinstanceof(jcaught112, "Exception")) {
                    local e = jcaught112;
                this.logUtil.put_4(this.ACTION_AS_STRING_20847, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught112;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught113v) {
                local jcaught113 = ::jcatch(jcaught113v);
                if (::jinstanceof(jcaught113, "Exception")) {
                    local e = jcaught113;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20847), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught113;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
::GD0Action1GDNodes_GD20915GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20915GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20915 = null;

    function initFields_GD0Action1GDNodes_GD20915GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20915 = "B: Action nodeId=N86451 - 20915 type=Delete parameters=UFO,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20915GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20915);
            this.initFields_GD0Action1GDNodes_GD20915GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local gdGameLayerRemoveList = this.globals.UFORemoveList;
            local size = gdGameLayerRemoveList.size_0();
            local UFOGDGameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                UFOGDGameLayer = gdGameLayerRemoveList.get_1(index);
                this.gameGlobals.tempGameLayerArray[15] = UFOGDGameLayer;
                this.processGD2_1(this.gameGlobals.tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local UFOGDGameLayer = gameLayerArray[15];
                local UFO = UFOGDGameLayer.gdObject;
                local BulletGDGameLayer = gameLayerArray[34];
                local Bullet = BulletGDGameLayer.gdObject;
                UFOGDGameLayer.setDestroyed_1(true);
            } catch (jcaught114v) {
                local jcaught114 = ::jcatch(jcaught114v);
                if (::jinstanceof(jcaught114, "Exception")) {
                    local e = jcaught114;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20915), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught114;
                }
            }
            return true;
        }
        

        function processGD2_1(gameLayerArray) {
            try {
                local UFOGDGameLayer = gameLayerArray[15];
                local UFO = UFOGDGameLayer.gdObject;
                local BulletGDGameLayer = gameLayerArray[34];
                local Bullet = BulletGDGameLayer.gdObject;
                UFOGDGameLayer.setDestroyed_1(true);
            } catch (jcaught115v) {
                local jcaught115 = ::jcatch(jcaught115v);
                if (::jinstanceof(jcaught115, "Exception")) {
                    local e = jcaught115;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20915), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught115;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
::GD0Action1GDNodes_GD20929GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20929GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20929 = null;

    function initFields_GD0Action1GDNodes_GD20929GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment68">
<xsl:text>            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20929 = "B: Action nodeId=N86465 - 20929 type=ModVarGlobal parameters=scoreLong,+,200000,";
    }
        

        function jinit_GD0Action1GDNodes_GD20929GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20929);
            this.initFields_GD0Action1GDNodes_GD20929GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            local UFOGDGameLayer = gameLayerArray[15];
            local UFO = UFOGDGameLayer.gdObject;
            local BulletGDGameLayer = gameLayerArray[34];
            local Bullet = BulletGDGameLayer.gdObject;
            this.gameGlobals.scoreLong = (this.gameGlobals.scoreLong + 200000);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local UFOGDGameLayer = gameLayerArray[15];
                local UFO = UFOGDGameLayer.gdObject;
                local BulletGDGameLayer = gameLayerArray[34];
                local Bullet = BulletGDGameLayer.gdObject;
                this.gameGlobals.scoreLong = (this.gameGlobals.scoreLong + 200000);
            } catch (jcaught116v) {
                local jcaught116 = ::jcatch(jcaught116v);
                if (::jinstanceof(jcaught116, "Exception")) {
                    local e = jcaught116;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20929), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught116;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
::GD0Action1GDNodes_GD20947GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20947GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20947 = null;

    function initFields_GD0Action1GDNodes_GD20947GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20947 = "B: Action nodeId=N86483 - 20947 type=ModVarScene parameters=UFOTime,=,0,";
    }
        

        function jinit_GD0Action1GDNodes_GD20947GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20947);
            this.initFields_GD0Action1GDNodes_GD20947GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                this.globals.UFOTime = 0;
            } catch (jcaught117v) {
                local jcaught117 = ::jcatch(jcaught117v);
                if (::jinstanceof(jcaught117, "Exception")) {
                    local e = jcaught117;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20947), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught117;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                local UFOGDGameLayer = gameLayerArray[15];
                local UFO = UFOGDGameLayer.gdObject;
                local BulletGDGameLayer = gameLayerArray[34];
                local Bullet = BulletGDGameLayer.gdObject;
                this.globals.UFOTime = 0;
            } catch (jcaught118v) {
                local jcaught118 = ::jcatch(jcaught118v);
                if (::jinstanceof(jcaught118, "Exception")) {
                    local e = jcaught118;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20947), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught118;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
::GD0Action1GDNodes_GD20965GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD20965GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_20965 = null;

    function initFields_GD0Action1GDNodes_GD20965GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_20965 = "B: Action nodeId=N86501 - 20965 type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,";
    }
        

        function jinit_GD0Action1GDNodes_GD20965GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20965);
            this.initFields_GD0Action1GDNodes_GD20965GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local sound = ::GDRetroExplosionShort08Sound.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment69">
<xsl:text>                local player = sound.getPlayerP_0();
                local leftVolume = 100;
                local rightVolume = 100;
                local volume = 100;
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume_2(leftVolume, rightVolume);
                if (!::jcall(this.gameGlobals.channelSoundArray[2], "contains_1", sound)) {
                    this.gameGlobals.channelSoundArray[2].add_1(sound);
                }
                player.start_0();
            } catch (jcaught119v) {
                local jcaught119 = ::jcatch(jcaught119v);
                if (::jinstanceof(jcaught119, "Exception")) {
                    local e = jcaught119;
                this.logUtil.put_4(this.ACTION_AS_STRING_20965, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught119;
                }
            }
            return true;
        }
        

        function processIndex_1(index) {
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught120v) {
                local jcaught120 = ::jcatch(jcaught120v);
                if (::jinstanceof(jcaught120, "Exception")) {
                    local e = jcaught120;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_20965), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught120;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=33 conditionEventPosition= 
::GD0Action1GDNodes_GD21037GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0Action1GDNodes_GD21037GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_21037 = null;

    function initFields_GD0Action1GDNodes_GD21037GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD0LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_21037 = "B: Action nodeId=N86573 - 21037 type=Scene parameters=,Phase1,,";
    }
        

        function jinit_GD0Action1GDNodes_GD21037GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21037);
            this.initFields_GD0Action1GDNodes_GD21037GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local inputOnNewScene = (this.gameGlobalsFactory.newDisplaybleTime &gt; (this.gameTickTimeDelayHelper.startTime - 250));
                if (this.gameGlobalsFactory.newCanvas) {
                    this.logUtil.putF_3((this.gdStrings.CANVAS_NEW + this.ACTION_AS_STRING_21037), this, this.commonStrings.PROCESS);
                } else if (inputOnNewScene) {
                    this.logUtil.putF_3((this.gdStrings.SCENE_NEW + this.ACTION_AS_STRING_21037), this, this.commonStrings.PROCESS);
                } else {
                    this.logUtil.putF_3(this.ACTION_AS_STRING_21037, this, this.commonStrings.PROCESS);
                    ::PathFindingThreadPool.getInstance_0().clear_0();
                    local abToGBUtil = ::ABToGBUtil.getInstance_0();
                    local abCanvas = abToGBUtil.abCanvas;
                    abCanvas.getCustomCommandListener_0().commandAction_2(::GDGameCommandFactory.getInstance_0().PHASE1_GD_LAYOUT, ::ProgressCanvasFactory.getInstance_0());
                }
            } catch (jcaught121v) {
                local jcaught121 = ::jcatch(jcaught121v);
                if (::jinstanceof(jcaught121, "Exception")) {
                    local e = jcaught121;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_21037), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught121;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught122v) {
                local jcaught122 = ::jcatch(jcaught122v);
                if (::jinstanceof(jcaught122, "Exception")) {
                    local e = jcaught122;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_21037), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught122;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment70">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

//LayoutAction name=Title
::GD1Action0GDNodes &lt;- class(::JObject) {
    static jclassname = "GD1Action0GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1Action0GDNodes"];
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    stringUtil = null;
    EMPTY_STRING = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    abeClientInformation = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;
    NODE_22284 = null;
    NODE_22302 = null;
    NODE_22320 = null;
    NODE_22440 = null;

    function initFields_GD1Action0GDNodes() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdStrings = ::GDStrings.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globalResources = ::GDGlobalsGDResources.getInstance_0();
        this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
        this.scale = ::GD1LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        this.NODE_22284 = ::GD1Action0GDNodes_GD22284GDNode().jinit_GD1Action0GDNodes_GD22284GDNode_1(this);
        this.NODE_22302 = ::GD1Action0GDNodes_GD22302GDNode().jinit_GD1Action0GDNodes_GD22302GDNode_1(this);
        this.NODE_22320 = ::GD1Action0GDNodes_GD22320GDNode().jinit_GD1Action0GDNodes_GD22320GDNode_1(this);
        this.NODE_22440 = ::GD1Action0GDNodes_GD22440GDNode().jinit_GD1Action0GDNodes_GD22440GDNode_1(this);
    }

    function jinit_GD1Action0GDNodes_0() {
        if (::GD1Action0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1Action0GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1Action0GDNodes();
        return this;
    }
    function staticGet_instance() {
        if (::GD1Action0GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1Action0GDNodes);
            if (!("GD1Action0GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1Action0GDNodes.instance"] &lt;- null;
                ::jstatic["GD1Action0GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1Action0GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1Action0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1Action0GDNodes);
        ::jstatic["GD1Action0GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1Action0GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1Action0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1Action0GDNodes);
        if ((::GD1Action0GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1Action0GDNodes.staticSet_instance(::GD1Action0GDNodes().jinit_GD1Action0GDNodes_0());
        }
        return ::GD1Action0GDNodes.staticGet_instance();
    }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
::GD1Action0GDNodes_GD22284GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1Action0GDNodes_GD22284GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_22284 = null;

    function initFields_GD1Action0GDNodes_GD22284GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD1LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_22284 = "B: Action nodeId=N87820 - 22284 type=SetX parameters=Title,=,(this.gdUtil.SceneWindowWidth() / 2) - (Title.Width(null) / 2),";
    }
        

        function jinit_GD1Action0GDNodes_GD22284GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22284);
            this.initFields_GD1Action0GDNodes_GD22284GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local TitleGDGameLayerList = this.globals.TitleGDGameLayerList;
                local size2 = TitleGDGameLayerList.size_0();
                local TitleGDGameLayer = null;
                local Title = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    TitleGDGameLayer = TitleGDGameLayerList.get_1(index2);
                    Title = TitleGDGameLayer.gdObject;
                    Title.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Title.Width_1(null) / 2))));
                    TitleGDGameLayer.updatePosition_0();
                }
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22284), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught0;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local TitleGDGameLayerList = this.globals.TitleGDGameLayerList;
                if ((TitleGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local TitleGDGameLayer = TitleGDGameLayerList.get_1(0);
                local Title = TitleGDGameLayer.gdObject;
                Title.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Title.Width_1(null) / 2))));
                TitleGDGameLayer.updatePosition_0();
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22284), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught1;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
</xsl:text>
</xsl:template>

<xsl:template name="fragment71">
<xsl:text>::GD1Action0GDNodes_GD22302GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1Action0GDNodes_GD22302GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_22302 = null;

    function initFields_GD1Action0GDNodes_GD22302GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD1LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_22302 = "B: Action nodeId=N87838 - 22302 type=SetX parameters=Instruction1,=,(this.gdUtil.SceneWindowWidth() / 2) - (Instruction1.Width(null) / 2),";
    }
        

        function jinit_GD1Action0GDNodes_GD22302GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22302);
            this.initFields_GD1Action0GDNodes_GD22302GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Instruction1GDGameLayerList = this.globals.Instruction1GDGameLayerList;
                local size2 = Instruction1GDGameLayerList.size_0();
                local Instruction1GDGameLayer = null;
                local Instruction1 = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Instruction1GDGameLayer = Instruction1GDGameLayerList.get_1(index2);
                    Instruction1 = Instruction1GDGameLayer.gdObject;
                    Instruction1.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Instruction1.Width_1(null) / 2))));
                    Instruction1GDGameLayer.updatePosition_0();
                }
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22302), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught2;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Instruction1GDGameLayerList = this.globals.Instruction1GDGameLayerList;
                if ((Instruction1GDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local Instruction1GDGameLayer = Instruction1GDGameLayerList.get_1(0);
                local Instruction1 = Instruction1GDGameLayer.gdObject;
                Instruction1.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Instruction1.Width_1(null) / 2))));
                Instruction1GDGameLayer.updatePosition_0();
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22302), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught3;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
::GD1Action0GDNodes_GD22320GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1Action0GDNodes_GD22320GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_22320 = null;

    function initFields_GD1Action0GDNodes_GD22320GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD1LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_22320 = "B: Action nodeId=N87856 - 22320 type=SetX parameters=Instruction1b,=,(this.gdUtil.SceneWindowWidth() / 2) - (Instruction1b.Width(null) / 2),";
    }
        

        function jinit_GD1Action0GDNodes_GD22320GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22320);
            this.initFields_GD1Action0GDNodes_GD22320GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Instruction1bGDGameLayerList = this.globals.Instruction1bGDGameLayerList;
                local size2 = Instruction1bGDGameLayerList.size_0();
                local Instruction1bGDGameLayer = null;
                local Instruction1b = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Instruction1bGDGameLayer = Instruction1bGDGameLayerList.get_1(index2);
                    Instruction1b = Instruction1bGDGameLayer.gdObject;
                    Instruction1b.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Instruction1b.Width_1(null) / 2))));
                    Instruction1bGDGameLayer.updatePosition_0();
                }
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local e = jcaught4;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22320), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught4;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Instruction1bGDGameLayerList = this.globals.Instruction1bGDGameLayerList;
                if ((Instruction1bGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local Instruction1bGDGameLayer = Instruction1bGDGameLayerList.get_1(0);
                local Instruction1b = Instruction1bGDGameLayer.gdObject;
</xsl:text>
</xsl:template>

<xsl:template name="fragment72">
<xsl:text>                Instruction1b.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Instruction1b.Width_1(null) / 2))));
                Instruction1bGDGameLayer.updatePosition_0();
            } catch (jcaught5v) {
                local jcaught5 = ::jcatch(jcaught5v);
                if (::jinstanceof(jcaught5, "Exception")) {
                    local e = jcaught5;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22320), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught5;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=4 conditionEventPosition= 
::GD1Action0GDNodes_GD22440GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1Action0GDNodes_GD22440GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_22440 = null;

    function initFields_GD1Action0GDNodes_GD22440GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD1LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_22440 = "B: Action nodeId=N87976 - 22440 type=Scene parameters=,Phase1,yes,";
    }
        

        function jinit_GD1Action0GDNodes_GD22440GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22440);
            this.initFields_GD1Action0GDNodes_GD22440GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local inputOnNewScene = (this.gameGlobalsFactory.newDisplaybleTime &gt; (this.gameTickTimeDelayHelper.startTime - 250));
                if (this.gameGlobalsFactory.newCanvas) {
                    this.logUtil.putF_3((this.gdStrings.CANVAS_NEW + this.ACTION_AS_STRING_22440), this, this.commonStrings.PROCESS);
                } else if (inputOnNewScene) {
                    this.logUtil.putF_3((this.gdStrings.SCENE_NEW + this.ACTION_AS_STRING_22440), this, this.commonStrings.PROCESS);
                } else {
                    this.logUtil.putF_3(this.ACTION_AS_STRING_22440, this, this.commonStrings.PROCESS);
                    ::PathFindingThreadPool.getInstance_0().clear_0();
                    local abToGBUtil = ::ABToGBUtil.getInstance_0();
                    local abCanvas = abToGBUtil.abCanvas;
                    abCanvas.getCustomCommandListener_0().commandAction_2(::GDGameCommandFactory.getInstance_0().PHASE1_GD_LAYOUT, ::ProgressCanvasFactory.getInstance_0());
                }
            } catch (jcaught6v) {
                local jcaught6 = ::jcatch(jcaught6v);
                if (::jinstanceof(jcaught6, "Exception")) {
                    local e = jcaught6;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22440), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught6;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught7v) {
                local jcaught7 = ::jcatch(jcaught7v);
                if (::jinstanceof(jcaught7, "Exception")) {
                    local e = jcaught7;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22440), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught7;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment73">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

//LayoutAction name=Title
::GD1Action1GDNodes &lt;- class(::JObject) {
    static jclassname = "GD1Action1GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1Action1GDNodes"];
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    stringUtil = null;
    EMPTY_STRING = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    abeClientInformation = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;
    NODE_22266 = null;
    NODE_22338 = null;
    NODE_22406 = null;

    function initFields_GD1Action1GDNodes() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdStrings = ::GDStrings.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globalResources = ::GDGlobalsGDResources.getInstance_0();
        this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
        this.scale = ::GD1LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        this.NODE_22266 = ::GD1Action1GDNodes_GD22266GDNode().jinit_GD1Action1GDNodes_GD22266GDNode_1(this);
        this.NODE_22338 = ::GD1Action1GDNodes_GD22338GDNode().jinit_GD1Action1GDNodes_GD22338GDNode_1(this);
        this.NODE_22406 = ::GD1Action1GDNodes_GD22406GDNode().jinit_GD1Action1GDNodes_GD22406GDNode_1(this);
    }

    function jinit_GD1Action1GDNodes_0() {
        if (::GD1Action1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1Action1GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1Action1GDNodes();
        return this;
    }
    function staticGet_instance() {
        if (::GD1Action1GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1Action1GDNodes);
            if (!("GD1Action1GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1Action1GDNodes.instance"] &lt;- null;
                ::jstatic["GD1Action1GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1Action1GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1Action1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1Action1GDNodes);
        ::jstatic["GD1Action1GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1Action1GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1Action1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1Action1GDNodes);
        if ((::GD1Action1GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1Action1GDNodes.staticSet_instance(::GD1Action1GDNodes().jinit_GD1Action1GDNodes_0());
        }
        return ::GD1Action1GDNodes.staticGet_instance();
    }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
::GD1Action1GDNodes_GD22266GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1Action1GDNodes_GD22266GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_22266 = null;

    function initFields_GD1Action1GDNodes_GD22266GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD1LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_22266 = "B: Action nodeId=N87802 - 22266 type=ModVarGlobal parameters=scoreLong,=,0,";
    }
        

        function jinit_GD1Action1GDNodes_GD22266GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22266);
            this.initFields_GD1Action1GDNodes_GD22266GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gameLayerArray = this.gameGlobals.tempGameLayerArray;
            this.gameGlobals.scoreLong = 0;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                this.gameGlobals.scoreLong = 0;
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22266), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught0;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
::GD1Action1GDNodes_GD22338GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1Action1GDNodes_GD22338GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_22338 = null;

    function initFields_GD1Action1GDNodes_GD22338GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment74">
<xsl:text>            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD1LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_22338 = "B: Action nodeId=N87874 - 22338 type=SetX parameters=Instruction2,=,(this.gdUtil.SceneWindowWidth() / 2) - (Instruction2.Width(null) / 2),";
    }
        

        function jinit_GD1Action1GDNodes_GD22338GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22338);
            this.initFields_GD1Action1GDNodes_GD22338GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            local result = true;
            try {
                local gameLayerArray = this.gameGlobals.tempGameLayerArray;
                local Instruction2GDGameLayerList = this.globals.Instruction2GDGameLayerList;
                local size2 = Instruction2GDGameLayerList.size_0();
                local Instruction2GDGameLayer = null;
                local Instruction2 = null;
                for (local index2 = 0; (index2 &lt; size2); index2++) {
                    Instruction2GDGameLayer = Instruction2GDGameLayerList.get_1(index2);
                    Instruction2 = Instruction2GDGameLayer.gdObject;
                    Instruction2.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Instruction2.Width_1(null) / 2))));
                    Instruction2GDGameLayer.updatePosition_0();
                }
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22338), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught1;
                }
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            try {
                local Instruction2GDGameLayerList = this.globals.Instruction2GDGameLayerList;
                if ((Instruction2GDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local Instruction2GDGameLayer = Instruction2GDGameLayerList.get_1(0);
                local Instruction2 = Instruction2GDGameLayer.gdObject;
                Instruction2.setX_1(::jint(((this.gdUtil.SceneWindowWidth_0() / 2)) - ((Instruction2.Width_1(null) / 2))));
                Instruction2GDGameLayer.updatePosition_0();
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22338), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught2;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            gdObject.setX_1(x);
        }
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=3 conditionEventPosition= 
::GD1Action1GDNodes_GD22406GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1Action1GDNodes_GD22406GDNode";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    tsUtil = null;
    basicColorUtil = null;
    virtualKeyboardEventHandler = null;
    smallBasicColorCacheFactory = null;
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;
    gdStrings = null;
    gdBehaviorUtil = null;
    abeClientInformation = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globalResources = null;
    gdGlobalsObjectsFactory = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    scale = 0.0;
    ACTION_AS_STRING_22406 = null;

    function initFields_GD1Action1GDNodes_GD22406GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.arrayUtil = ::ArrayUtil.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.basicColorUtil = ::BasicColorUtil.getInstance_0();
            this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
            this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globalResources = ::GDGlobalsGDResources.getInstance_0();
            this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
            this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
            this.scale = ::GD1LayoutUtil.getInstance_0().scale;
            this.ACTION_AS_STRING_22406 = "B: Action nodeId=N87942 - 22406 type=Scene parameters=,Phase1,yes,";
    }
        

        function jinit_GD1Action1GDNodes_GD22406GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22406);
            this.initFields_GD1Action1GDNodes_GD22406GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            try {
                local inputOnNewScene = (this.gameGlobalsFactory.newDisplaybleTime &gt; (this.gameTickTimeDelayHelper.startTime - 250));
                if (this.gameGlobalsFactory.newCanvas) {
                    this.logUtil.putF_3((this.gdStrings.CANVAS_NEW + this.ACTION_AS_STRING_22406), this, this.commonStrings.PROCESS);
                } else if (inputOnNewScene) {
                    this.logUtil.putF_3((this.gdStrings.SCENE_NEW + this.ACTION_AS_STRING_22406), this, this.commonStrings.PROCESS);
                } else {
                    this.logUtil.putF_3(this.ACTION_AS_STRING_22406, this, this.commonStrings.PROCESS);
                    ::PathFindingThreadPool.getInstance_0().clear_0();
                    local abToGBUtil = ::ABToGBUtil.getInstance_0();
                    local abCanvas = abToGBUtil.abCanvas;
                    abCanvas.getCustomCommandListener_0().commandAction_2(::GDGameCommandFactory.getInstance_0().PHASE1_GD_LAYOUT, ::ProgressCanvasFactory.getInstance_0());
                }
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22406), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught3;
                }
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local e = jcaught4;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_22406), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught4;
                }
            }
            return true;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
