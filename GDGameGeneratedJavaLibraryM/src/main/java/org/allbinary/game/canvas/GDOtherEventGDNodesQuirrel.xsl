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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment30"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin

//selectedNodeIdSet=1
::GD0BuiltIn0GDNodes &lt;- class(::JObject) {
    static jclassname = "GD0BuiltIn0GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0BuiltIn0GDNodes"];
    logUtil = null;
    commonStrings = null;
    nullUtil = null;
    arrayUtil = null;
    smallIntegerSingletonFactory = null;
    gameTickDisplayInfoSingleton = null;
    gameGlobalsFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    gdObjectsFactory = null;
    globals = null;
    imageResources = null;
    NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = null;
    NODE_17722 = null;
    NODE_17773 = null;
    NODE_17801 = null;
    NODE_17831 = null;
    NODE_17910 = null;
    NODE_18211 = null;
    NODE_18241 = null;
    NODE_18301 = null;
    NODE_18551 = null;
    NODE_18610 = null;
    NODE_18701 = null;
    NODE_18711 = null;
    NODE_18770 = null;
    NODE_18890 = null;
    NODE_18970 = null;
    NODE_19072 = null;
    NODE_19652 = null;
    NODE_19743 = null;
    NODE_19810 = null;
    NODE_19883 = null;
    NODE_20030 = null;
    NODE_20121 = null;
    NODE_20144 = null;
    NODE_20354 = null;
    NODE_20432 = null;
    NODE_20520 = null;
    NODE_20543 = null;
    NODE_20603 = null;
    NODE_20722 = null;
    NODE_20744 = null;
    NODE_20991 = null;
    NODE_21014 = null;
    NODE_21072 = null;
    NODE_21142 = null;
    NODE_21172 = null;
    NODE_21241 = null;

    function initFields_GD0BuiltIn0GDNodes() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = ::GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode().jinit_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = ::GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode().jinit_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = ::GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode().jinit_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = ::GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode().jinit_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode_1(this);
        this.NODE_17722 = ::GD0BuiltIn0GDNodes_GD17722GDNode().jinit_GD0BuiltIn0GDNodes_GD17722GDNode_1(this);
        this.NODE_17773 = ::GD0BuiltIn0GDNodes_GD17773GDNode().jinit_GD0BuiltIn0GDNodes_GD17773GDNode_1(this);
        this.NODE_17801 = ::GD0BuiltIn0GDNodes_GD17801GDNode().jinit_GD0BuiltIn0GDNodes_GD17801GDNode_1(this);
        this.NODE_17831 = ::GD0BuiltIn0GDNodes_GD17831GDNode().jinit_GD0BuiltIn0GDNodes_GD17831GDNode_1(this);
        this.NODE_17910 = ::GD0BuiltIn0GDNodes_GD17910GDNode().jinit_GD0BuiltIn0GDNodes_GD17910GDNode_1(this);
        this.NODE_18211 = ::GD0BuiltIn0GDNodes_GD18211GDNode().jinit_GD0BuiltIn0GDNodes_GD18211GDNode_1(this);
        this.NODE_18241 = ::GD0BuiltIn0GDNodes_GD18241GDNode().jinit_GD0BuiltIn0GDNodes_GD18241GDNode_1(this);
        this.NODE_18301 = ::GD0BuiltIn0GDNodes_GD18301GDNode().jinit_GD0BuiltIn0GDNodes_GD18301GDNode_1(this);
        this.NODE_18551 = ::GD0BuiltIn0GDNodes_GD18551GDNode().jinit_GD0BuiltIn0GDNodes_GD18551GDNode_1(this);
        this.NODE_18610 = ::GD0BuiltIn0GDNodes_GD18610GDNode().jinit_GD0BuiltIn0GDNodes_GD18610GDNode_1(this);
        this.NODE_18701 = ::GD0BuiltIn0GDNodes_GD18701GDNode().jinit_GD0BuiltIn0GDNodes_GD18701GDNode_1(this);
        this.NODE_18711 = ::GD0BuiltIn0GDNodes_GD18711GDNode().jinit_GD0BuiltIn0GDNodes_GD18711GDNode_1(this);
        this.NODE_18770 = ::GD0BuiltIn0GDNodes_GD18770GDNode().jinit_GD0BuiltIn0GDNodes_GD18770GDNode_1(this);
        this.NODE_18890 = ::GD0BuiltIn0GDNodes_GD18890GDNode().jinit_GD0BuiltIn0GDNodes_GD18890GDNode_1(this);
        this.NODE_18970 = ::GD0BuiltIn0GDNodes_GD18970GDNode().jinit_GD0BuiltIn0GDNodes_GD18970GDNode_1(this);
        this.NODE_19072 = ::GD0BuiltIn0GDNodes_GD19072GDNode().jinit_GD0BuiltIn0GDNodes_GD19072GDNode_1(this);
        this.NODE_19652 = ::GD0BuiltIn0GDNodes_GD19652GDNode().jinit_GD0BuiltIn0GDNodes_GD19652GDNode_1(this);
        this.NODE_19743 = ::GD0BuiltIn0GDNodes_GD19743GDNode().jinit_GD0BuiltIn0GDNodes_GD19743GDNode_1(this);
        this.NODE_19810 = ::GD0BuiltIn0GDNodes_GD19810GDNode().jinit_GD0BuiltIn0GDNodes_GD19810GDNode_1(this);
        this.NODE_19883 = ::GD0BuiltIn0GDNodes_GD19883GDNode().jinit_GD0BuiltIn0GDNodes_GD19883GDNode_1(this);
        this.NODE_20030 = ::GD0BuiltIn0GDNodes_GD20030GDNode().jinit_GD0BuiltIn0GDNodes_GD20030GDNode_1(this);
        this.NODE_20121 = ::GD0BuiltIn0GDNodes_GD20121GDNode().jinit_GD0BuiltIn0GDNodes_GD20121GDNode_1(this);
        this.NODE_20144 = ::GD0BuiltIn0GDNodes_GD20144GDNode().jinit_GD0BuiltIn0GDNodes_GD20144GDNode_1(this);
        this.NODE_20354 = ::GD0BuiltIn0GDNodes_GD20354GDNode().jinit_GD0BuiltIn0GDNodes_GD20354GDNode_1(this);
        this.NODE_20432 = ::GD0BuiltIn0GDNodes_GD20432GDNode().jinit_GD0BuiltIn0GDNodes_GD20432GDNode_1(this);
        this.NODE_20520 = ::GD0BuiltIn0GDNodes_GD20520GDNode().jinit_GD0BuiltIn0GDNodes_GD20520GDNode_1(this);
        this.NODE_20543 = ::GD0BuiltIn0GDNodes_GD20543GDNode().jinit_GD0BuiltIn0GDNodes_GD20543GDNode_1(this);
        this.NODE_20603 = ::GD0BuiltIn0GDNodes_GD20603GDNode().jinit_GD0BuiltIn0GDNodes_GD20603GDNode_1(this);
        this.NODE_20722 = ::GD0BuiltIn0GDNodes_GD20722GDNode().jinit_GD0BuiltIn0GDNodes_GD20722GDNode_1(this);
        this.NODE_20744 = ::GD0BuiltIn0GDNodes_GD20744GDNode().jinit_GD0BuiltIn0GDNodes_GD20744GDNode_1(this);
        this.NODE_20991 = ::GD0BuiltIn0GDNodes_GD20991GDNode().jinit_GD0BuiltIn0GDNodes_GD20991GDNode_1(this);
        this.NODE_21014 = ::GD0BuiltIn0GDNodes_GD21014GDNode().jinit_GD0BuiltIn0GDNodes_GD21014GDNode_1(this);
        this.NODE_21072 = ::GD0BuiltIn0GDNodes_GD21072GDNode().jinit_GD0BuiltIn0GDNodes_GD21072GDNode_1(this);
        this.NODE_21142 = ::GD0BuiltIn0GDNodes_GD21142GDNode().jinit_GD0BuiltIn0GDNodes_GD21142GDNode_1(this);
        this.NODE_21172 = ::GD0BuiltIn0GDNodes_GD21172GDNode().jinit_GD0BuiltIn0GDNodes_GD21172GDNode_1(this);
        this.NODE_21241 = ::GD0BuiltIn0GDNodes_GD21241GDNode().jinit_GD0BuiltIn0GDNodes_GD21241GDNode_1(this);
    }
    function staticGet_instance() {
        if (::GD0BuiltIn0GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0BuiltIn0GDNodes);
            if (!("GD0BuiltIn0GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0BuiltIn0GDNodes.instance"] &lt;- null;
                ::jstatic["GD0BuiltIn0GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0BuiltIn0GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0BuiltIn0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0BuiltIn0GDNodes);
        ::jstatic["GD0BuiltIn0GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0BuiltIn0GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0BuiltIn0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0BuiltIn0GDNodes);
        if ((::GD0BuiltIn0GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0BuiltIn0GDNodes.staticSet_instance(::GD0BuiltIn0GDNodes().jinit_GD0BuiltIn0GDNodes_0());
        }
        return ::GD0BuiltIn0GDNodes.staticGet_instance();
    }
    

    function jinit_GD0BuiltIn0GDNodes_0() {
        if (::GD0BuiltIn0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0BuiltIn0GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0BuiltIn0GDNodes();
        return this;
    }
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = null;

    function initFields_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17091"/><xsl:text>);
            this.initFields_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = null;

    function initFields_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17114"/><xsl:text>);
            this.initFields_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = null;

    function initFields_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17461"/><xsl:text>);
            this.initFields_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.RightGDGameLayerList;
            this.processList_1(gdGameLayerList);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.RightGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local RightGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                RightGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[11] = RightGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = null;

    function initFields_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17551"/><xsl:text>);
            this.initFields_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.ShipGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.ShipGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local ShipGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                ShipGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[7] = ShipGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD17722GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD17722GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_17722 = null;

    function initFields_GD0BuiltIn0GDNodes_GD17722GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_17722 = "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD17722GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17722);
            this.initFields_GD0BuiltIn0GDNodes_GD17722GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.BackgroundGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.BackgroundGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local BackgroundGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                BackgroundGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[8] = BackgroundGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17727].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17748].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD17773GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD17773GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_17773 = null;

    function initFields_GD0BuiltIn0GDNodes_GD17773GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_17773 = "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD17773GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17773);
            this.initFields_GD0BuiltIn0GDNodes_GD17773GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.BaseGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.BaseGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local BaseGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                BaseGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17778].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD17801GDNode &lt;- class(::GDNode) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    static jclassname = "GD0BuiltIn0GDNodes_GD17801GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn0GDNodes_GD17801GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD17801GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17801);
            this.initFields_GD0BuiltIn0GDNodes_GD17801GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD17831GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD17831GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_17831 = null;

    function initFields_GD0BuiltIn0GDNodes_GD17831GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_17831 = "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD17831GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17831);
            this.initFields_GD0BuiltIn0GDNodes_GD17831GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].process_0();
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processIndex_1(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].processIndex_1(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processReleased_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].processReleased_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].processReleased_0();
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD17910GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD17910GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_17910 = null;

    function initFields_GD0BuiltIn0GDNodes_GD17910GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_17910 = "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD17910GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17910);
            this.initFields_GD0BuiltIn0GDNodes_GD17910GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.BaseGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.BaseGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local BaseGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                BaseGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17915].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17933].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18211GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18211GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn0GDNodes_GD18211GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18211GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18211);
            this.initFields_GD0BuiltIn0GDNodes_GD18211GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18241GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18241GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18241 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18241GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18241 = "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18241GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18241);
            this.initFields_GD0BuiltIn0GDNodes_GD18241GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18301GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18301GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18301 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18301GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18301 = "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18301GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18301);
            this.initFields_GD0BuiltIn0GDNodes_GD18301GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18551GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18551GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18551 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18551GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18551 = "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18551GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18551);
            this.initFields_GD0BuiltIn0GDNodes_GD18551GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.Invader2GDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.Invader2GDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local Invader2GDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                Invader2GDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[5] = Invader2GDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18574].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18592].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18610].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18701].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18610GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18610GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18610 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18610GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18610 = "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18610GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18610);
            this.initFields_GD0BuiltIn0GDNodes_GD18610GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].process_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].processReleased_0();
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18701GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18701GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18701 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18701GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18701 = "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18701GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18701);
            this.initFields_GD0BuiltIn0GDNodes_GD18701GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18711GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18711GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18711 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18711GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18711 = "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18711GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18711);
            this.initFields_GD0BuiltIn0GDNodes_GD18711GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.Invader3GDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.Invader3GDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local Invader3GDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                Invader3GDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[6] = Invader3GDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18716].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18734].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18752].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18770].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18770GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18770GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18770 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18770GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18770 = "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18770GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18770);
            this.initFields_GD0BuiltIn0GDNodes_GD18770GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].process_0();
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].processReleased_0();
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18890GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18890GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18890 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18890GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18890 = "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18890GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18890);
            this.initFields_GD0BuiltIn0GDNodes_GD18890GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].process_0();
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].processIndex_1(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].processReleased_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].processReleased_0();
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD18970GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD18970GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18970 = null;

    function initFields_GD0BuiltIn0GDNodes_GD18970GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18970 = "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD18970GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18970);
            this.initFields_GD0BuiltIn0GDNodes_GD18970GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD19072GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD19072GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19072 = null;

    function initFields_GD0BuiltIn0GDNodes_GD19072GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19072 = "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD19072GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19072);
            this.initFields_GD0BuiltIn0GDNodes_GD19072GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD19652GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD19652GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19652 = null;

    function initFields_GD0BuiltIn0GDNodes_GD19652GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19652 = "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD19652GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19652);
            this.initFields_GD0BuiltIn0GDNodes_GD19652GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD19743GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD19743GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19743 = null;

    function initFields_GD0BuiltIn0GDNodes_GD19743GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19743 = "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD19743GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19743);
            this.initFields_GD0BuiltIn0GDNodes_GD19743GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD19810GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD19810GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19810 = null;

    function initFields_GD0BuiltIn0GDNodes_GD19810GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19810 = "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD19810GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19810);
            this.initFields_GD0BuiltIn0GDNodes_GD19810GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processEnd_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processEnd_0();
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processEnd_0();
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processEnd_0();
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD19883GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD19883GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19883 = null;

    function initFields_GD0BuiltIn0GDNodes_GD19883GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19883 = "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD19883GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19883);
            this.initFields_GD0BuiltIn0GDNodes_GD19883GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20030GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20030GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20030 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20030GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20030 = "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20030GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20030);
            this.initFields_GD0BuiltIn0GDNodes_GD20030GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20121GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20121GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20121 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20121GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20121 = "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20121GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20121);
            this.initFields_GD0BuiltIn0GDNodes_GD20121GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20144GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20144GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20144 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20144GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20144 = "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20144GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20144);
            this.initFields_GD0BuiltIn0GDNodes_GD20144GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processGD_1(this.gameGlobals.tempGameLayerArray);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20354GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20354GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20354 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20354GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20354 = "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20354GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20354);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            this.initFields_GD0BuiltIn0GDNodes_GD20354GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processGD_1(this.gameGlobals.tempGameLayerArray);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20432GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20432GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20432 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20432GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20432 = "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20432GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20432);
            this.initFields_GD0BuiltIn0GDNodes_GD20432GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.BulletGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.BulletGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local BulletGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                BulletGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20437].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20455].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20520GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20520GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20520 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20520GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20520 = "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20520GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20520);
            this.initFields_GD0BuiltIn0GDNodes_GD20520GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.BombGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.BombGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local BombGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                BombGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20525].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20543].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20543GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20543GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20543 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20543GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20543 = "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20543GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20543);
            this.initFields_GD0BuiltIn0GDNodes_GD20543GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].processIndex_1(index3);
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20603GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20603GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20603 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20603GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20603 = "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20603GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20603);
            this.initFields_GD0BuiltIn0GDNodes_GD20603GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processGD_1(this.gameGlobals.tempGameLayerArray);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20722GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20722GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20722 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20722GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20722GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20722);
            this.initFields_GD0BuiltIn0GDNodes_GD20722GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20744GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20744GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20744 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20744GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20744 = "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20744GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20744);
            this.initFields_GD0BuiltIn0GDNodes_GD20744GDNode();
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processEnd_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processEnd_0();
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processEnd_0();
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processEnd_0();
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD20991GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD20991GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20991 = null;

    function initFields_GD0BuiltIn0GDNodes_GD20991GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20991 = "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD20991GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20991);
            this.initFields_GD0BuiltIn0GDNodes_GD20991GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD21014GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD21014GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_21014 = null;

    function initFields_GD0BuiltIn0GDNodes_GD21014GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_21014 = "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD21014GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21014);
            this.initFields_GD0BuiltIn0GDNodes_GD21014GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD21072GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD21072GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_21072 = null;

    function initFields_GD0BuiltIn0GDNodes_GD21072GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_21072 = "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD21072GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21072);
            this.initFields_GD0BuiltIn0GDNodes_GD21072GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>::GD0BuiltIn0GDNodes_GD21142GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD21142GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn0GDNodes_GD21142GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD21142GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21142);
            this.initFields_GD0BuiltIn0GDNodes_GD21142GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD21172GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD21172GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_21172 = null;

    function initFields_GD0BuiltIn0GDNodes_GD21172GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_21172 = "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD21172GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21172);
            this.initFields_GD0BuiltIn0GDNodes_GD21172GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].process_0();
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].processReleased_0();
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn0GDNodes_GD21241GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn0GDNodes_GD21241GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_21241 = null;

    function initFields_GD0BuiltIn0GDNodes_GD21241GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_21241 = "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true";
    }
        

        function jinit_GD0BuiltIn0GDNodes_GD21241GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21241);
            this.initFields_GD0BuiltIn0GDNodes_GD21241GDNode();
            this.jouter = jouter;
            return this;
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin

//selectedNodeIdSet=7
::GD0BuiltIn1GDNodes &lt;- class(::JObject) {
    static jclassname = "GD0BuiltIn1GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0BuiltIn1GDNodes"];
    logUtil = null;
    commonStrings = null;
    nullUtil = null;
    arrayUtil = null;
    smallIntegerSingletonFactory = null;
    gameTickDisplayInfoSingleton = null;
    gameGlobalsFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    gdObjectsFactory = null;
    globals = null;
    imageResources = null;
    NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = null;
    NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = null;
    NODE_17658 = null;
    NODE_17688 = null;
    NODE_17859 = null;
    NODE_17956 = null;
    NODE_17979 = null;
    NODE_18127 = null;
    NODE_18188 = null;
    NODE_18375 = null;
    NODE_18397 = null;
    NODE_18456 = null;
    NODE_18935 = null;
    NODE_18965 = null;
    NODE_19029 = null;
    NODE_19136 = null;
    NODE_19166 = null;
    NODE_19206 = null;
    NODE_19236 = null;
    NODE_19296 = null;
    NODE_19356 = null;
    NODE_19416 = null;
    NODE_19476 = null;
    NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = null;
    NODE_19559 = null;
    NODE_19676 = null;
    NODE_19719 = null;
    NODE_19786 = null;
    NODE_19906 = null;
    NODE_19925 = null;
    NODE_19968 = null;
    NODE_19987 = null;
    NODE_20049 = null;
    NODE_20258 = null;
    NODE_20455 = null;
    NODE_20497 = null;
    NODE_20699 = null;
    NODE_20805 = null;
    NODE_20828 = null;
    NODE_20877 = null;
    NODE_21095 = null;
    NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = null;
    NODE_21267 = null;

    function initFields_GD0BuiltIn1GDNodes() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = ::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode().jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = ::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode().jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = ::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode().jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = ::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode().jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = ::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode().jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = ::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode().jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode_1(this);
        this.NODE_17658 = ::GD0BuiltIn1GDNodes_GD17658GDNode().jinit_GD0BuiltIn1GDNodes_GD17658GDNode_1(this);
        this.NODE_17688 = ::GD0BuiltIn1GDNodes_GD17688GDNode().jinit_GD0BuiltIn1GDNodes_GD17688GDNode_1(this);
        this.NODE_17859 = ::GD0BuiltIn1GDNodes_GD17859GDNode().jinit_GD0BuiltIn1GDNodes_GD17859GDNode_1(this);
        this.NODE_17956 = ::GD0BuiltIn1GDNodes_GD17956GDNode().jinit_GD0BuiltIn1GDNodes_GD17956GDNode_1(this);
        this.NODE_17979 = ::GD0BuiltIn1GDNodes_GD17979GDNode().jinit_GD0BuiltIn1GDNodes_GD17979GDNode_1(this);
        this.NODE_18127 = ::GD0BuiltIn1GDNodes_GD18127GDNode().jinit_GD0BuiltIn1GDNodes_GD18127GDNode_1(this);
        this.NODE_18188 = ::GD0BuiltIn1GDNodes_GD18188GDNode().jinit_GD0BuiltIn1GDNodes_GD18188GDNode_1(this);
        this.NODE_18375 = ::GD0BuiltIn1GDNodes_GD18375GDNode().jinit_GD0BuiltIn1GDNodes_GD18375GDNode_1(this);
        this.NODE_18397 = ::GD0BuiltIn1GDNodes_GD18397GDNode().jinit_GD0BuiltIn1GDNodes_GD18397GDNode_1(this);
        this.NODE_18456 = ::GD0BuiltIn1GDNodes_GD18456GDNode().jinit_GD0BuiltIn1GDNodes_GD18456GDNode_1(this);
        this.NODE_18935 = ::GD0BuiltIn1GDNodes_GD18935GDNode().jinit_GD0BuiltIn1GDNodes_GD18935GDNode_1(this);
        this.NODE_18965 = ::GD0BuiltIn1GDNodes_GD18965GDNode().jinit_GD0BuiltIn1GDNodes_GD18965GDNode_1(this);
        this.NODE_19029 = ::GD0BuiltIn1GDNodes_GD19029GDNode().jinit_GD0BuiltIn1GDNodes_GD19029GDNode_1(this);
        this.NODE_19136 = ::GD0BuiltIn1GDNodes_GD19136GDNode().jinit_GD0BuiltIn1GDNodes_GD19136GDNode_1(this);
        this.NODE_19166 = ::GD0BuiltIn1GDNodes_GD19166GDNode().jinit_GD0BuiltIn1GDNodes_GD19166GDNode_1(this);
        this.NODE_19206 = ::GD0BuiltIn1GDNodes_GD19206GDNode().jinit_GD0BuiltIn1GDNodes_GD19206GDNode_1(this);
        this.NODE_19236 = ::GD0BuiltIn1GDNodes_GD19236GDNode().jinit_GD0BuiltIn1GDNodes_GD19236GDNode_1(this);
        this.NODE_19296 = ::GD0BuiltIn1GDNodes_GD19296GDNode().jinit_GD0BuiltIn1GDNodes_GD19296GDNode_1(this);
        this.NODE_19356 = ::GD0BuiltIn1GDNodes_GD19356GDNode().jinit_GD0BuiltIn1GDNodes_GD19356GDNode_1(this);
        this.NODE_19416 = ::GD0BuiltIn1GDNodes_GD19416GDNode().jinit_GD0BuiltIn1GDNodes_GD19416GDNode_1(this);
        this.NODE_19476 = ::GD0BuiltIn1GDNodes_GD19476GDNode().jinit_GD0BuiltIn1GDNodes_GD19476GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = ::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode().jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode_1(this);
        this.NODE_19559 = ::GD0BuiltIn1GDNodes_GD19559GDNode().jinit_GD0BuiltIn1GDNodes_GD19559GDNode_1(this);
        this.NODE_19676 = ::GD0BuiltIn1GDNodes_GD19676GDNode().jinit_GD0BuiltIn1GDNodes_GD19676GDNode_1(this);
        this.NODE_19719 = ::GD0BuiltIn1GDNodes_GD19719GDNode().jinit_GD0BuiltIn1GDNodes_GD19719GDNode_1(this);
        this.NODE_19786 = ::GD0BuiltIn1GDNodes_GD19786GDNode().jinit_GD0BuiltIn1GDNodes_GD19786GDNode_1(this);
        this.NODE_19906 = ::GD0BuiltIn1GDNodes_GD19906GDNode().jinit_GD0BuiltIn1GDNodes_GD19906GDNode_1(this);
        this.NODE_19925 = ::GD0BuiltIn1GDNodes_GD19925GDNode().jinit_GD0BuiltIn1GDNodes_GD19925GDNode_1(this);
        this.NODE_19968 = ::GD0BuiltIn1GDNodes_GD19968GDNode().jinit_GD0BuiltIn1GDNodes_GD19968GDNode_1(this);
        this.NODE_19987 = ::GD0BuiltIn1GDNodes_GD19987GDNode().jinit_GD0BuiltIn1GDNodes_GD19987GDNode_1(this);
        this.NODE_20049 = ::GD0BuiltIn1GDNodes_GD20049GDNode().jinit_GD0BuiltIn1GDNodes_GD20049GDNode_1(this);
        this.NODE_20258 = ::GD0BuiltIn1GDNodes_GD20258GDNode().jinit_GD0BuiltIn1GDNodes_GD20258GDNode_1(this);
        this.NODE_20455 = ::GD0BuiltIn1GDNodes_GD20455GDNode().jinit_GD0BuiltIn1GDNodes_GD20455GDNode_1(this);
        this.NODE_20497 = ::GD0BuiltIn1GDNodes_GD20497GDNode().jinit_GD0BuiltIn1GDNodes_GD20497GDNode_1(this);
        this.NODE_20699 = ::GD0BuiltIn1GDNodes_GD20699GDNode().jinit_GD0BuiltIn1GDNodes_GD20699GDNode_1(this);
        this.NODE_20805 = ::GD0BuiltIn1GDNodes_GD20805GDNode().jinit_GD0BuiltIn1GDNodes_GD20805GDNode_1(this);
        this.NODE_20828 = ::GD0BuiltIn1GDNodes_GD20828GDNode().jinit_GD0BuiltIn1GDNodes_GD20828GDNode_1(this);
        this.NODE_20877 = ::GD0BuiltIn1GDNodes_GD20877GDNode().jinit_GD0BuiltIn1GDNodes_GD20877GDNode_1(this);
        this.NODE_21095 = ::GD0BuiltIn1GDNodes_GD21095GDNode().jinit_GD0BuiltIn1GDNodes_GD21095GDNode_1(this);
        this.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = ::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode().jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode_1(this);
        this.NODE_21267 = ::GD0BuiltIn1GDNodes_GD21267GDNode().jinit_GD0BuiltIn1GDNodes_GD21267GDNode_1(this);
    }
    function staticGet_instance() {
        if (::GD0BuiltIn1GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0BuiltIn1GDNodes);
            if (!("GD0BuiltIn1GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0BuiltIn1GDNodes.instance"] &lt;- null;
                ::jstatic["GD0BuiltIn1GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0BuiltIn1GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0BuiltIn1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0BuiltIn1GDNodes);
        ::jstatic["GD0BuiltIn1GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0BuiltIn1GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0BuiltIn1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0BuiltIn1GDNodes);
        if ((::GD0BuiltIn1GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0BuiltIn1GDNodes.staticSet_instance(::GD0BuiltIn1GDNodes().jinit_GD0BuiltIn1GDNodes_0());
        }
        return ::GD0BuiltIn1GDNodes.staticGet_instance();
    }
    

    function jinit_GD0BuiltIn1GDNodes_0() {
        if (::GD0BuiltIn1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0BuiltIn1GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0BuiltIn1GDNodes();
        return this;
    }
}
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17356"/><xsl:text>);
            this.initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17386"/><xsl:text>);
            this.initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = null;

    function initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17416"/><xsl:text>);
            this.initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.LeftGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.LeftGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local LeftGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                LeftGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[10] = LeftGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = null;

    function initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17506"/><xsl:text>);
            this.initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.FireGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.FireGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local FireGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                FireGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[12] = FireGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17596"/><xsl:text>);
            this.initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = null;

    function initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node17626"/><xsl:text>);
            this.initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD17658GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD17658GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn1GDNodes_GD17658GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD17658GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17658);
            this.initFields_GD0BuiltIn1GDNodes_GD17658GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD17688GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD17688GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_17688 = null;

    function initFields_GD0BuiltIn1GDNodes_GD17688GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_17688 = "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD17688GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17688);
            this.initFields_GD0BuiltIn1GDNodes_GD17688GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD17859GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD17859GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_17859 = null;

    function initFields_GD0BuiltIn1GDNodes_GD17859GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_17859 = "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD17859GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17859);
            this.initFields_GD0BuiltIn1GDNodes_GD17859GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.BackgroundGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.BackgroundGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local BackgroundGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                BackgroundGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[8] = BackgroundGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17864].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17885].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD17956GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD17956GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_17956 = null;

    function initFields_GD0BuiltIn1GDNodes_GD17956GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_17956 = "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD17956GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17956);
            this.initFields_GD0BuiltIn1GDNodes_GD17956GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>::GD0BuiltIn1GDNodes_GD17979GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD17979GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdStrings = null;
    EVENT_AS_STRING_17979 = null;
    iterationTotal = 0;

    function initFields_GD0BuiltIn1GDNodes_GD17979GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.gdStrings = ::GDStrings.getInstance_0();
            this.EVENT_AS_STRING_17979 = "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=";
            ;
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD17979GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 17979);
            this.initFields_GD0BuiltIn1GDNodes_GD17979GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.iterationTotal = 0;
            while (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981].process_0()) {
                this.iterationTotal++;
                if (((this.iterationTotal % 10000) == 0)) {
                    this.logUtil.putF_3(((this.EVENT_AS_STRING_17979 + this.gdStrings.LONG_RUNNING_WHILE_LOOP) + ::jstr(this.iterationTotal)), this, this.commonStrings.PROCESS);
                }
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processEnd_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processEnd_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.iterationTotal = 0;
            while (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981].processIndex_1(index3)) {
                this.iterationTotal++;
                if (((this.iterationTotal % 10000) == 0)) {
                    this.logUtil.putF_3(((this.EVENT_AS_STRING_17979 + this.gdStrings.LONG_RUNNING_WHILE_LOOP) + ::jstr(this.iterationTotal)), this, this.commonStrings.PROCESS);
                }
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processEnd_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processEnd_0();
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.iterationTotal = 0;
            while (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.iterationTotal++;
                if (((this.iterationTotal % 10000) == 0)) {
                    this.logUtil.putF_3(((this.EVENT_AS_STRING_17979 + this.gdStrings.LONG_RUNNING_WHILE_LOOP) + ::jstr(this.iterationTotal)), this, this.commonStrings.PROCESS);
                }
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processEnd_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processEnd_0();
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.iterationTotal = 0;
            while (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981].processGD_1(gameLayerArray)) {
                this.iterationTotal++;
                if (((this.iterationTotal % 10000) == 0)) {
                    this.logUtil.putF_3(((this.EVENT_AS_STRING_17979 + this.gdStrings.LONG_RUNNING_WHILE_LOOP) + ::jstr(this.iterationTotal)), this, this.commonStrings.PROCESS);
                }
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processEnd_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processEnd_0();
            }
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD18127GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD18127GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18127 = null;

    function initFields_GD0BuiltIn1GDNodes_GD18127GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18127 = "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD18127GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18127);
            this.initFields_GD0BuiltIn1GDNodes_GD18127GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].process_0();
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].processIndex_1(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].processIndex_1(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].processReleased_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].processReleased_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].processReleased_0();
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD18188GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD18188GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18188 = null;

    function initFields_GD0BuiltIn1GDNodes_GD18188GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18188 = "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD18188GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18188);
            this.initFields_GD0BuiltIn1GDNodes_GD18188GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD18375GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD18375GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18375 = null;

    function initFields_GD0BuiltIn1GDNodes_GD18375GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD18375GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18375);
            this.initFields_GD0BuiltIn1GDNodes_GD18375GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD18397GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD18397GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18397 = null;

    function initFields_GD0BuiltIn1GDNodes_GD18397GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18397 = "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD18397GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18397);
            this.initFields_GD0BuiltIn1GDNodes_GD18397GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.Invader1GDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.Invader1GDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local Invader1GDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                Invader1GDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[4] = Invader1GDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18402].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18420].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18438].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18456].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD18456GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD18456GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18456 = null;

    function initFields_GD0BuiltIn1GDNodes_GD18456GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18456 = "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD18456GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18456);
            this.initFields_GD0BuiltIn1GDNodes_GD18456GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].process_0();
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].processReleased_0();
            return false;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD18935GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD18935GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn1GDNodes_GD18935GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD18935GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18935);
            this.initFields_GD0BuiltIn1GDNodes_GD18935GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD18965GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD18965GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_18965 = null;

    function initFields_GD0BuiltIn1GDNodes_GD18965GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_18965 = "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD18965GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 18965);
            this.initFields_GD0BuiltIn1GDNodes_GD18965GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local size3 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local index3 = 0; (index3 &lt; size3); index3++) {
                local gdGameLayerList = this.globals.EnemyGDGameLayerListOfList.get_1(index3);
                this.processList_1(gdGameLayerList);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local size3 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local index3 = 0; (index3 &lt; size3); index3++) {
                local gdGameLayerList = this.globals.EnemyGDGameLayerListOfList.get_1(index3);
                this.processList_1(gdGameLayerList);
            }
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local EnemyGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                EnemyGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[0] = EnemyGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_18970].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19072].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19029GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19029GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19029 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19029GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19029 = "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19029GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19029);
            this.initFields_GD0BuiltIn1GDNodes_GD19029GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19136GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19136GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn1GDNodes_GD19136GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19136GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19136);
            this.initFields_GD0BuiltIn1GDNodes_GD19136GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19166GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19166GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19166 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19166GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19166 = "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19166GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19166);
            this.initFields_GD0BuiltIn1GDNodes_GD19166GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processGD_1(this.gameGlobals.tempGameLayerArray);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19206GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19206GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0BuiltIn1GDNodes_GD19206GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19206GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19206);
            this.initFields_GD0BuiltIn1GDNodes_GD19206GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19236GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19236GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19236 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19236GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19236 = "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19236GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19236);
            this.initFields_GD0BuiltIn1GDNodes_GD19236GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19296GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19296GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19296 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19296GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19296 = "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19296GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19296);
            this.initFields_GD0BuiltIn1GDNodes_GD19296GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].processMotion_2(motionGestureEvent, lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19356GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19356GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19356 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19356GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19356 = "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19356GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19356);
            this.initFields_GD0BuiltIn1GDNodes_GD19356GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19416GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19416GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19416 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19416GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19416 = "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19416GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19416);
            this.initFields_GD0BuiltIn1GDNodes_GD19416GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19476GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19476GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19476 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19476GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19476 = "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19476GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19476);
            this.initFields_GD0BuiltIn1GDNodes_GD19476GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = null;

    function initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node19536"/><xsl:text>);
            this.initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19559GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19559GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19559 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19559GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19559 = "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19559GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19559);
            this.initFields_GD0BuiltIn1GDNodes_GD19559GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19676GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19676GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19676 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19676GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19676 = "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19676GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19676);
            this.initFields_GD0BuiltIn1GDNodes_GD19676GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19719GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19719GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19719 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19719GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19719 = "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19719GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19719);
            this.initFields_GD0BuiltIn1GDNodes_GD19719GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19786GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19786GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19786 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19786GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19786 = "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19786GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19786);
            this.initFields_GD0BuiltIn1GDNodes_GD19786GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19906GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19906GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19906 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19906GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19906 = "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19906GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19906);
            this.initFields_GD0BuiltIn1GDNodes_GD19906GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19925GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19925GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19925 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19925GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19925 = "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19925GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19925);
            this.initFields_GD0BuiltIn1GDNodes_GD19925GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].process_0()) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19968GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19968GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19968 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19968GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19968 = "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19968GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19968);
            this.initFields_GD0BuiltIn1GDNodes_GD19968GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD19987GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD19987GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_19987 = null;

    function initFields_GD0BuiltIn1GDNodes_GD19987GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_19987 = "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD19987GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 19987);
            this.initFields_GD0BuiltIn1GDNodes_GD19987GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD20049GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD20049GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20049 = null;

    function initFields_GD0BuiltIn1GDNodes_GD20049GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20049 = "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD20049GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20049);
            this.initFields_GD0BuiltIn1GDNodes_GD20049GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processEnd_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processEnd_0();
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processEnd_0();
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processGD_1(this.gameGlobals.tempGameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processEnd_0();
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD20258GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD20258GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20258 = null;

    function initFields_GD0BuiltIn1GDNodes_GD20258GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20258 = "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD20258GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20258);
            this.initFields_GD0BuiltIn1GDNodes_GD20258GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processGD_1(this.gameGlobals.tempGameLayerArray);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD20455GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD20455GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20455 = null;

    function initFields_GD0BuiltIn1GDNodes_GD20455GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20455 = "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD20455GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20455);
            this.initFields_GD0BuiltIn1GDNodes_GD20455GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD20497GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD20497GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20497 = null;

    function initFields_GD0BuiltIn1GDNodes_GD20497GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20497 = "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD20497GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20497);
            this.initFields_GD0BuiltIn1GDNodes_GD20497GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD20699GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD20699GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20699 = null;

    function initFields_GD0BuiltIn1GDNodes_GD20699GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20699 = "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD20699GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20699);
            this.initFields_GD0BuiltIn1GDNodes_GD20699GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD20805GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD20805GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20805 = null;

    function initFields_GD0BuiltIn1GDNodes_GD20805GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20805 = "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD20805GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20805);
            this.initFields_GD0BuiltIn1GDNodes_GD20805GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local gdGameLayerList = this.globals.UFOGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local gdGameLayerList = this.globals.UFOGDGameLayerList;
            this.processList_1(gdGameLayerList);
            return true;
        }
        

        function processList_1(gdGameLayerList) {
            local UFOGDGameLayer = null;
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                UFOGDGameLayer = gdGameLayerList.get_1(index);
                this.gameGlobals.tempGameLayerArray[15] = UFOGDGameLayer;
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20810].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20828].processGD_1(this.gameGlobals.tempGameLayerArray);
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD20828GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD20828GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20828 = null;

    function initFields_GD0BuiltIn1GDNodes_GD20828GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20828 = "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD20828GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20828);
            this.initFields_GD0BuiltIn1GDNodes_GD20828GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD20877GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD20877GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_20877 = null;

    function initFields_GD0BuiltIn1GDNodes_GD20877GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_20877 = "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD20877GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 20877);
            this.initFields_GD0BuiltIn1GDNodes_GD20877GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processGD_1(this.gameGlobals.tempGameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processGD_1(this.gameGlobals.tempGameLayerArray);
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processIndex_1(index3);
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD21095GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD21095GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_21095 = null;

    function initFields_GD0BuiltIn1GDNodes_GD21095GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_21095 = "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD21095GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21095);
            this.initFields_GD0BuiltIn1GDNodes_GD21095GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].process_0();
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].processReleased_0();
            return false;
        }
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = null;

    function initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, </xsl:text><xsl:value-of select="$node21119"/><xsl:text>);
            this.initFields_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            return true;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD0BuiltIn1GDNodes_GD21267GDNode &lt;- class(::GDNode) {
    static jclassname = "GD0BuiltIn1GDNodes_GD21267GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_21267 = null;

    function initFields_GD0BuiltIn1GDNodes_GD21267GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_21267 = "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD0BuiltIn1GDNodes_GD21267GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 21267);
            this.initFields_GD0BuiltIn1GDNodes_GD21267GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].process_0();
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].processIndex_1(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].processIndex_1(index3);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].processGD_1(gameLayerArray);
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].processReleased_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].processReleased_0();
            return false;
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin

//selectedNodeIdSet=4
::GD1BuiltIn0GDNodes &lt;- class(::JObject) {
    static jclassname = "GD1BuiltIn0GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1BuiltIn0GDNodes"];
    logUtil = null;
    commonStrings = null;
    nullUtil = null;
    arrayUtil = null;
    smallIntegerSingletonFactory = null;
    gameTickDisplayInfoSingleton = null;
    gameGlobalsFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    gdObjectsFactory = null;
    globals = null;
    imageResources = null;
    NODE_22250 = null;
    NODE_22424 = null;

    function initFields_GD1BuiltIn0GDNodes() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.NODE_22250 = ::GD1BuiltIn0GDNodes_GD22250GDNode().jinit_GD1BuiltIn0GDNodes_GD22250GDNode_1(this);
        this.NODE_22424 = ::GD1BuiltIn0GDNodes_GD22424GDNode().jinit_GD1BuiltIn0GDNodes_GD22424GDNode_1(this);
    }
    function staticGet_instance() {
        if (::GD1BuiltIn0GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1BuiltIn0GDNodes);
            if (!("GD1BuiltIn0GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1BuiltIn0GDNodes.instance"] &lt;- null;
                ::jstatic["GD1BuiltIn0GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1BuiltIn0GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1BuiltIn0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1BuiltIn0GDNodes);
        ::jstatic["GD1BuiltIn0GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1BuiltIn0GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1BuiltIn0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1BuiltIn0GDNodes);
        if ((::GD1BuiltIn0GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1BuiltIn0GDNodes.staticSet_instance(::GD1BuiltIn0GDNodes().jinit_GD1BuiltIn0GDNodes_0());
        }
        return ::GD1BuiltIn0GDNodes.staticGet_instance();
    }
    

    function jinit_GD1BuiltIn0GDNodes_0() {
        if (::GD1BuiltIn0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1BuiltIn0GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1BuiltIn0GDNodes();
        return this;
    }
}

//BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD1BuiltIn0GDNodes_GD22250GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1BuiltIn0GDNodes_GD22250GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_22250 = null;

    function initFields_GD1BuiltIn0GDNodes_GD22250GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_22250 = "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD1BuiltIn0GDNodes_GD22250GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22250);
            this.initFields_GD1BuiltIn0GDNodes_GD22250GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].process_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].process_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].process_0();
            }
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].processIndex_1(index3)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].processIndex_1(index3);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].processIndex_1(index3);
            }
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].processMotion_2(motionGestureEvent, lastMotionGestureInput);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].processGD_1(gameLayerArray);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].processReleased_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].processReleased_0();
                return true;
            }
            return false;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD1BuiltIn0GDNodes_GD22424GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1BuiltIn0GDNodes_GD22424GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_22424 = null;

    function initFields_GD1BuiltIn0GDNodes_GD22424GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_22424 = "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD1BuiltIn0GDNodes_GD22424GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22424);
            this.initFields_GD1BuiltIn0GDNodes_GD22424GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].processGD_1(gameLayerArray);
            }
            return true;
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].processReleased_0();
                return true;
            }
            return false;
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin

//selectedNodeIdSet=7
::GD1BuiltIn1GDNodes &lt;- class(::JObject) {
    static jclassname = "GD1BuiltIn1GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1BuiltIn1GDNodes"];
    logUtil = null;
    commonStrings = null;
    nullUtil = null;
    arrayUtil = null;
    smallIntegerSingletonFactory = null;
    gameTickDisplayInfoSingleton = null;
    gameGlobalsFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    gdObjectsFactory = null;
    globals = null;
    imageResources = null;
    NODE_22357 = null;
    NODE_22387 = null;

    function initFields_GD1BuiltIn1GDNodes() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.NODE_22357 = ::GD1BuiltIn1GDNodes_GD22357GDNode().jinit_GD1BuiltIn1GDNodes_GD22357GDNode_1(this);
        this.NODE_22387 = ::GD1BuiltIn1GDNodes_GD22387GDNode().jinit_GD1BuiltIn1GDNodes_GD22387GDNode_1(this);
    }
    function staticGet_instance() {
        if (::GD1BuiltIn1GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1BuiltIn1GDNodes);
            if (!("GD1BuiltIn1GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1BuiltIn1GDNodes.instance"] &lt;- null;
                ::jstatic["GD1BuiltIn1GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1BuiltIn1GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1BuiltIn1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1BuiltIn1GDNodes);
        ::jstatic["GD1BuiltIn1GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1BuiltIn1GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1BuiltIn1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1BuiltIn1GDNodes);
        if ((::GD1BuiltIn1GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1BuiltIn1GDNodes.staticSet_instance(::GD1BuiltIn1GDNodes().jinit_GD1BuiltIn1GDNodes_0());
        }
        return ::GD1BuiltIn1GDNodes.staticGet_instance();
    }
    

    function jinit_GD1BuiltIn1GDNodes_0() {
        if (::GD1BuiltIn1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1BuiltIn1GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1BuiltIn1GDNodes();
        return this;
    }
}

//BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD1BuiltIn1GDNodes_GD22357GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1BuiltIn1GDNodes_GD22357GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD1BuiltIn1GDNodes_GD22357GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
    }
        

        function jinit_GD1BuiltIn1GDNodes_GD22357GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22357);
            this.initFields_GD1BuiltIn1GDNodes_GD22357GDNode();
            this.jouter = jouter;
            return this;
        }
}

//BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
::GD1BuiltIn1GDNodes_GD22387GDNode &lt;- class(::GDNode) {
    static jclassname = "GD1BuiltIn1GDNodes_GD22387GDNode";
    static jpackage = "org.allbinary.game.canvas.node.builtin";
    static jinterfaces = " ";
    jouter = null;
    nullUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    EVENT_AS_STRING_22387 = null;

    function initFields_GD1BuiltIn1GDNodes_GD22387GDNode() {
            ;
            this.nullUtil = ::NullUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.EVENT_AS_STRING_22387 = "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
        

        function jinit_GD1BuiltIn1GDNodes_GD22387GDNode_1(jouter) {
            ::GDNode.jinit_GDNode_1.call(this, 22387);
            this.initFields_GD1BuiltIn1GDNodes_GD22387GDNode();
            this.jouter = jouter;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processGD_1(gameLayerArray)) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processGD_1(gameLayerArray);
            }
            return true;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processReleased_0()) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processReleased_0();
                return true;
            }
            return false;
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
