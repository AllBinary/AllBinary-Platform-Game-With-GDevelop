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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutCondition name=Phase1
::GD0SpecialAnimationConditionGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationConditionGDNodes"];
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    EMPTY_STRING = null;
    touchScreenFactory = null;
    touchMotionGestureFactory = null;
    rectangleCollisionUtil = null;
    smallIntegerSingletonFactory = null;
    groupLayerManagerListener = null;
    gameGlobalsFactory = null;
    gdNodes = null;
    objectStrings = null;
    gdNodeStatsFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;

    function initFields_GD0SpecialAnimationConditionGDNodes() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.touchScreenFactory = ::TouchScreenFactory.getInstance_0();
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdNodes = ::GDNodeUtil.getInstance_0().getOrCreateInstance_1(0);
        this.objectStrings = ::GDObjectStrings.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationConditionGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationConditionGDNodes);
            if (!("GD0SpecialAnimationConditionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationConditionGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationConditionGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationConditionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationConditionGDNodes);
        ::jstatic["GD0SpecialAnimationConditionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationConditionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationConditionGDNodes);
        if ((::GD0SpecialAnimationConditionGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationConditionGDNodes.staticSet_instance(::GD0SpecialAnimationConditionGDNodes().jinit_GD0SpecialAnimationConditionGDNodes_0());
        }
        return ::GD0SpecialAnimationConditionGDNodes.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationConditionGDNodes_0() {
        if (::GD0SpecialAnimationConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationConditionGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationConditionGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_1().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_1_1(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>;
            local NODE_17961 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_2().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_2_1(17961);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17961");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961] = NODE_17961;
            local NODE_17981 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_3().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_3_1(17981);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17981");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981] = NODE_17981;
            local NODE_18246 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_4().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_4_1(18246);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18246");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246] = NODE_18246;
            local NODE_18306 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_5().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_5_1(18306);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18306");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306] = NODE_18306;
            local NODE_18380 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_6().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_6_1(18380);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18380");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380] = NODE_18380;
            local NODE_18461 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_7().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_7_1(18461);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18461");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461] = NODE_18461;
            local NODE_18463 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_8().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_8_1(18463);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18463");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463] = NODE_18463;
            local NODE_18481 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_9().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_9_1(18481);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18481");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481] = NODE_18481;
            local NODE_18615 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_10().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_10_1(18615);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18615");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615] = NODE_18615;
            local NODE_18617 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_11().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_11_1(18617);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18617");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617] = NODE_18617;
            local NODE_18635 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_12().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_12_1(18635);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18635");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635] = NODE_18635;
            local NODE_18775 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_13().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_13_1(18775);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18775");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775] = NODE_18775;
            local NODE_18777 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_14().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_14_1(18777);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18777");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777] = NODE_18777;
            local NODE_18795 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_15().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_15_1(18795);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18795");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795] = NODE_18795;
            local NODE_18975 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_16().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_16_1(18975);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18975");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975] = NODE_18975;
            local NODE_19034 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_17().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_17_1(19034);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19034");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034] = NODE_19034;
            local NODE_19077 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_18().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_18_1(19077);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19077");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077] = NODE_19077;
            local NODE_19171 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_19().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_19_1(19171);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19171");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171] = NODE_19171;
            local NODE_19241 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_20().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_20_1(19241);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19241");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241] = NODE_19241;
            local NODE_19301 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_21().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_21_1(19301);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19301");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301] = NODE_19301;
            local NODE_19361 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_22().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_22_1(19361);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19361");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361] = NODE_19361;
            local NODE_19421 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_23().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_23_1(19421);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19421");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421] = NODE_19421;
            local NODE_19481 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_24().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_24_1(19481);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19481");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481] = NODE_19481;
            local NODE_19564 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_25().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_25_1(19564);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19564");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564] = NODE_19564;
            local NODE_19657 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_1(19657);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19657");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657] = NODE_19657;
            this.gdNodes.runnableList.add_1(this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657]);
            local NODE_19681 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_27().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_27_1(19681);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19681");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681] = NODE_19681;
            local NODE_19724 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_1(19724);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19724");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724] = NODE_19724;
            this.gdNodes.runnableList.add_1(this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724]);
            local NODE_19748 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_29().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_29_1(19748);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19748");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748] = NODE_19748;
            local NODE_19791 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_1(19791);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19791");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791] = NODE_19791;
            this.gdNodes.runnableList.add_1(this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791]);
            local NODE_19815 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_31().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_31_1(19815);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19815");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815] = NODE_19815;
            local NODE_19911 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_1(19911);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19911");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911] = NODE_19911;
            local NODE_19930 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_33().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_33_1(19930);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19930");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930] = NODE_19930;
            local NODE_19973 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_1(19973);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19973");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973] = NODE_19973;
            local NODE_19992 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_35().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_35_1(19992);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19992");
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992] = NODE_19992;
            local NODE_20035 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_1(20035);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20035");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035] = NODE_20035;
            local NODE_20054 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_37().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_37_1(20054);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20054");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054] = NODE_20054;
            local NODE_20149 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_38().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_38_1(20149);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20149");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149] = NODE_20149;
            local NODE_20263 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_39().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_39_1(20263);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20263");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263] = NODE_20263;
            local NODE_20359 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_40().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_40_1(20359);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20359");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359] = NODE_20359;
            local NODE_20460 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_41().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_41_1(20460);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20460");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460] = NODE_20460;
            local NODE_20548 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_42().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_42_1(20548);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20548");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548] = NODE_20548;
            local NODE_20608 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_43().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_43_1(20608);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20608");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608] = NODE_20608;
            local NODE_20727 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_44().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_44_1(20727);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20727");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727] = NODE_20727;
            local NODE_20749 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_45().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_45_1(20749);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20749");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749] = NODE_20749;
            local NODE_20833 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_46().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_46_1(20833);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20833");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833] = NODE_20833;
            local NODE_20882 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_47().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_47_1(20882);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20882");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882] = NODE_20882;
            local NODE_21019 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_48().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_48_1(21019);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21019");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019] = NODE_21019;
            local NODE_21177 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_49().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_49_1(21177);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21177");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177] = NODE_21177;
            local NODE_21179 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_50().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_50_1(21179);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21179");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179] = NODE_21179;
            local NODE_21198 = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_51().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_51_1(21198);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21198");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198] = NODE_21198;
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_1 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gameGlobalsFactory = null;
    CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_1() {
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_1_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_1();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobalsFactory.newCanvas) {
                this.logUtil.putF_3(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, this, this.commonStrings.PROCESS);
                return true;
            }
            return false;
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
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>), this, this.commonStrings.PROCESS, e);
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_2 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_2";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_17961 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_2() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_2_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_2();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_17961 = "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.invader1Count &lt; 9)) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if ((this.globals.invader1Count &lt; 9)) {
                    return true;
                }
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_17961), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught2;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_3 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_3";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_17981 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_3() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_3_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_3();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_17981 = "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.invader1Count &lt; 9)) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if ((this.globals.invader1Count &lt; 9)) {
                    return true;
                }
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_17981), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught3;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_4 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_4";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gameTickTimeDelayHelper = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_18246 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_4() {
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_4_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_4();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18246 = "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            if ((this.gameGlobals.controlsTimeoutTime == -1)) {
                result = true;
            } else {
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index) {
            ::GDNode.processIndexStats_1.call(this, index);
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
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local e = jcaught4;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18246), this, this.commonStrings.PROCESS, e);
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_5 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_5";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gameTickTimeDelayHelper = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_18306 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_5() {
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_5_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_5();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18306 = "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            if ((this.gameGlobals.controlsTimeoutTime &lt; (this.gameTickTimeDelayHelper.startTime - 3000))) {
                result = true;
            } else {
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index) {
            ::GDNode.processIndexStats_1.call(this, index);
            return this.process_0();
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught5v) {
                local jcaught5 = ::jcatch(jcaught5v);
                if (::jinstanceof(jcaught5, "Exception")) {
                    local e = jcaught5;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18306), this, this.commonStrings.PROCESS, e);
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_6 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_6";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gameTickTimeDelayHelper = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    resources = null;
    EVENT_AS_STRING_18375 = null;
    CONDITION_AS_STRING_18380 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_6() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_6_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_6();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=";
            this.CONDITION_AS_STRING_18380 = "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            { let jso1 = this.globals.InvaderTimerTimeDelayHelper; jso1.delay = ::jint((((1000 * this.gdUtil.Variable_1(this.globals.delayNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)))) };
            if (this.globals.InvaderTimerTimeDelayHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
                return true;
            } else {
                return false;
            }
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught6v) {
                local jcaught6 = ::jcatch(jcaught6v);
                if (::jinstanceof(jcaught6, "Exception")) {
                    local e = jcaught6;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18380), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught6;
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_7 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_7";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18461 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_7() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_7_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_7();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18461 = "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463].process_0()) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481].process_0()) {
                result = false;
            }
            if (result) {
                this.processSub_0();
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                result = false;
            }
            if (result) {
                this.processMotionSub_2(motionGestureEvent, lastMotionGestureInput);
            }
            return result;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463].processGD_1(gameLayerArray)) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481].processGD_1(gameLayerArray)) {
                result = false;
            }
            if (result) {
                this.processArraySub_1(gameLayerArray);
            }
            return result;
        }
        

        function processSub_0() {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processCreate_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processEnd_0();
        }
        

        function processMotionSub_2(motionGestureEvent, lastMotionGestureInput) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processCreate_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processEnd_0();
        }
        

        function processArraySub_1(gameLayerArray) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processGD_1(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processEnd_0();
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_8 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_8";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18463 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_8() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_8_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_8();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18463 = "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.bombCount &lt; this.gdUtil.Variable_1(this.globals.BOMB_MAX))) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                if ((this.globals.bombCount &lt; this.gdUtil.Variable_1(this.globals.BOMB_MAX))) {
                    return true;
                }
            } catch (jcaught7v) {
                local jcaught7 = ::jcatch(jcaught7v);
                if (::jinstanceof(jcaught7, "Exception")) {
                    local e = jcaught7;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18463), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught7;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_9 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_9";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18481 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_9() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_9_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_9();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18481 = "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.randomValue &lt; this.gdUtil.Variable_1(this.globals.bombFrequency))) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((this.globals.randomValue &lt; this.gdUtil.Variable_1(this.globals.bombFrequency))) {
                    return true;
                }
            } catch (jcaught8v) {
                local jcaught8 = ::jcatch(jcaught8v);
                if (::jinstanceof(jcaught8, "Exception")) {
                    local e = jcaught8;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18481), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught8;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_10 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_10";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18615 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_10() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_10_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_10();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18615 = "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617].process_0()) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635].process_0()) {
                result = false;
            }
            if (result) {
                this.processSub_0();
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                result = false;
            }
            if (result) {
                this.processMotionSub_2(motionGestureEvent, lastMotionGestureInput);
            }
            return result;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617].processGD_1(gameLayerArray)) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635].processGD_1(gameLayerArray)) {
                result = false;
            }
            if (result) {
                this.processArraySub_1(gameLayerArray);
            }
            return result;
        }
        

        function processSub_0() {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processCreate_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processEnd_0();
        }
        

        function processMotionSub_2(motionGestureEvent, lastMotionGestureInput) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processCreate_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processEnd_0();
        }
        

        function processArraySub_1(gameLayerArray) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processGD_1(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processEnd_0();
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_11 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_11";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18617 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_11() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_11_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_11();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18617 = "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.bombCount &lt; this.gdUtil.Variable_1(this.globals.BOMB_MAX))) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((this.globals.bombCount &lt; this.gdUtil.Variable_1(this.globals.BOMB_MAX))) {
                    return true;
                }
            } catch (jcaught9v) {
                local jcaught9 = ::jcatch(jcaught9v);
                if (::jinstanceof(jcaught9, "Exception")) {
                    local e = jcaught9;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18617), this, this.commonStrings.PROCESS, e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                } else {
                    throw jcaught9;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_12 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_12";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18635 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_12() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_12_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_12();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18635 = "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.randomValue &lt; this.gdUtil.Variable_1(this.globals.bombFrequency))) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((this.globals.randomValue &lt; this.gdUtil.Variable_1(this.globals.bombFrequency))) {
                    return true;
                }
            } catch (jcaught10v) {
                local jcaught10 = ::jcatch(jcaught10v);
                if (::jinstanceof(jcaught10, "Exception")) {
                    local e = jcaught10;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18635), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught10;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_13 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_13";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18775 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_13() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_13_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_13();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18775 = "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777].process_0()) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795].process_0()) {
                result = false;
            }
            if (result) {
                this.processSub_0();
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                result = false;
            }
            if (result) {
                this.processMotionSub_2(motionGestureEvent, lastMotionGestureInput);
            }
            return result;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            local result = true;
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777].processGD_1(gameLayerArray)) {
                result = false;
            }
            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795].processGD_1(gameLayerArray)) {
                result = false;
            }
            if (result) {
                this.processArraySub_1(gameLayerArray);
            }
            return result;
        }
        

        function processSub_0() {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processCreate_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd_0();
        }
        

        function processMotionSub_2(motionGestureEvent, lastMotionGestureInput) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processCreate_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd_0();
        }
        

        function processArraySub_1(gameLayerArray) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processGD_1(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860].processGD_1(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd_0();
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_14 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_14";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18777 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_14() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_14_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_14();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18777 = "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.bombCount &lt; this.gdUtil.Variable_1(this.globals.BOMB_MAX))) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((this.globals.bombCount &lt; this.gdUtil.Variable_1(this.globals.BOMB_MAX))) {
                    return true;
                }
            } catch (jcaught11v) {
                local jcaught11 = ::jcatch(jcaught11v);
                if (::jinstanceof(jcaught11, "Exception")) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                    local e = jcaught11;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18777), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught11;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_15 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_15";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_18795 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_15() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_15_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_15();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18795 = "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.randomValue &lt; this.gdUtil.Variable_1(this.globals.bombFrequency))) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((this.globals.randomValue &lt; this.gdUtil.Variable_1(this.globals.bombFrequency))) {
                    return true;
                }
            } catch (jcaught12v) {
                local jcaught12 = ::jcatch(jcaught12v);
                if (::jinstanceof(jcaught12, "Exception")) {
                    local e = jcaught12;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18795), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught12;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_16 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_16";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_18975 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_16() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_16_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_16();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_18975 = "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((EnemyGDGameLayer.getXP_0() &lt; 60)) {
                    return true;
                }
            } catch (jcaught13v) {
                local jcaught13 = ::jcatch(jcaught13v);
                if (::jinstanceof(jcaught13, "Exception")) {
                    local e = jcaught13;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_18975), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught13;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_17 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_17";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19034 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_17() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_17_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_17();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19034 = "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (((this.globals.delayNominator).tofloat() &gt; 0.1)) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if (((this.globals.delayNominator).tofloat() &gt; 0.1)) {
                    return true;
                }
            } catch (jcaught14v) {
                local jcaught14 = ::jcatch(jcaught14v);
                if (::jinstanceof(jcaught14, "Exception")) {
                    local e = jcaught14;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19034), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught14;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_18 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_18";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_19077 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_18() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_18_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_18();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19077 = "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((EnemyGDGameLayer.getXP_0() &gt; this.gdUtil.SceneWindowWidth_0())) {
                    return true;
                }
            } catch (jcaught15v) {
                local jcaught15 = ::jcatch(jcaught15v);
                if (::jinstanceof(jcaught15, "Exception")) {
                    local e = jcaught15;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19077), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught15;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_19 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_19";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19171 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_19() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_19_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_19();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19171 = "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local EnemySize2 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local EnemyIndex2 = 0; (EnemyIndex2 &lt; EnemySize2); EnemyIndex2++) {
                local gdGameLayerList2 = (this.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex2));
                local gdGameLayerList = this.globals.BaseGDGameLayerList;
                local index2 = 0;
                while ((index2 &lt; gdGameLayerList2.size_0())) {
                    local initialSize2 = gdGameLayerList2.size_0();
                    local gameLayer2 = gdGameLayerList2.get_1(index2);
                    local index = 0;
                    while ((index &lt; gdGameLayerList.size_0())) {
                        local initialSize = gdGameLayerList.size_0();
                        local gameLayer = gdGameLayerList.get_1(index);
                        if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                            if (gameLayer2.isDestroyed_0()) {
                                this.logUtil.putF_3((this.CONDITION_AS_STRING_19171 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                                return result;
                            }
                            this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                            this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                            this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                            this.gameGlobals.tempGameLayerArray[44] = gameLayer;
                            result = true;
                        }
                        if ((initialSize &gt; gdGameLayerList.size_0())) {
                            index -= (index != -2147483648 ? 1 : -4294967295);
                        }
                        index += (index != 2147483647 ? 1 : -4294967295);
                    }
                    if ((initialSize2 &gt; gdGameLayerList2.size_0())) {
                        index2 -= (index2 != -2147483648 ? 1 : -4294967295);
                    }
                    index2 += (index2 != 2147483647 ? 1 : -4294967295);
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local EnemySize2 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local EnemyIndex2 = 0; (EnemyIndex2 &lt; EnemySize2); EnemyIndex2++) {
                local gdGameLayerList2 = (this.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex2));
                local gdGameLayerList = this.globals.BaseGDGameLayerList;
                local gameLayer2 = gdGameLayerList2.get_1(index3);
                local index = 0;
                while ((index &lt; gdGameLayerList.size_0())) {
                    local initialSize = gdGameLayerList.size_0();
                    local gameLayer = gdGameLayerList.get_1(index);
                    if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_19171 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[44] = gameLayer;
                        result = true;
                    }
                    if ((initialSize &gt; gdGameLayerList.size_0())) {
                        index -= (index != -2147483648 ? 1 : -4294967295);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            local result = false;
            try {
                local BaseGDGameLayerList = this.globals.BaseGDGameLayerList;
                if ((BaseGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BaseGDGameLayer25 = BaseGDGameLayerList.get_1(0);
                local Base25 = BaseGDGameLayer25.gdObject;
                local sizeG = this.globals.EnemyGDGameLayerListOfList.size_0();
                for (local indexG = 0; (indexG &lt; sizeG); indexG++) {
                    local EnemyGDGameLayerList = this.globals.EnemyGDGameLayerListOfList.get_1(indexG);
                    if ((EnemyGDGameLayerList.size_0() == 0)) {
                        return false;
                    }
                    local EnemyGDGameLayer = EnemyGDGameLayerList.get_1(0);
                    local Enemy = EnemyGDGameLayer.gdObject;
                    if (BaseGDGameLayer25.getCollidableInferface_0().isCollision_2(BaseGDGameLayer25, EnemyGDGameLayer)) {
                        if (BaseGDGameLayer25.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_19171 + " GD Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        gameLayerArray[0] = EnemyGDGameLayer;
                        gameLayerArray[44] = BaseGDGameLayer25;
                        result = true;
                    }
                }
            } catch (jcaught16v) {
                local jcaught16 = ::jcatch(jcaught16v);
                if (::jinstanceof(jcaught16, "Exception")) {
                    local e = jcaught16;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19171), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught16;
                }
            }
            return result;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_20 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_20";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19241 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_20() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_20_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_20();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19241 = "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.enemyCount &lt; 3)) {
                ::GDNode.processStatsE_0.call(this);
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if ((this.globals.enemyCount &lt; 3)) {
                    return true;
                }
            } catch (jcaught17v) {
                local jcaught17 = ::jcatch(jcaught17v);
                if (::jinstanceof(jcaught17, "Exception")) {
                    local e = jcaught17;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19241), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught17;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_21 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_21";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19301 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_21() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_21_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_21();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19301 = "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.enemyCount &lt; 7)) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if ((this.globals.enemyCount &lt; 7)) {
                    return true;
                }
            } catch (jcaught18v) {
                local jcaught18 = ::jcatch(jcaught18v);
                if (::jinstanceof(jcaught18, "Exception")) {
                    local e = jcaught18;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19301), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught18;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_22 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_22";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19361 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_22() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_22_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_22();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19361 = "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.enemyCount &lt; 12)) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if ((this.globals.enemyCount &lt; 12)) {
                    return true;
                }
            } catch (jcaught19v) {
                local jcaught19 = ::jcatch(jcaught19v);
                if (::jinstanceof(jcaught19, "Exception")) {
                    local e = jcaught19;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19361), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught19;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_23 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_23";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19421 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_23() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_23_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_23();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19421 = "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.enemyCount &lt; 18)) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if ((this.globals.enemyCount &lt; 18)) {
                    return true;
                }
            } catch (jcaught20v) {
                local jcaught20 = ::jcatch(jcaught20v);
                if (::jinstanceof(jcaught20, "Exception")) {
                    local e = jcaught20;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19421), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught20;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_24 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_24";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19481 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_24() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_24_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_24();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19481 = "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ";
            return this;
        }
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if ((this.globals.enemyCount &lt; 23)) {
                ::GDNode.processStatsE_0.call(this);
                return true;
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if ((this.globals.enemyCount &lt; 23)) {
                    return true;
                }
            } catch (jcaught21v) {
                local jcaught21 = ::jcatch(jcaught21v);
                if (::jinstanceof(jcaught21, "Exception")) {
                    local e = jcaught21;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19481), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught21;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_25 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_25";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    touchMotionGestureFactory = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19564 = null;
    released = false;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_25() {
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_25_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_25();
            this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19564 = "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,";
            this.released = true;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].process_0();
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if ((motionGestureEvent.getMotionGesture_0() == this.touchMotionGestureFactory.RELEASED)) {
                this.released = true;
                return false;
            }
            if ((motionGestureEvent.getMotionGesture_0() == this.touchMotionGestureFactory.PRESSED)) {
                this.released = false;
            }
            if (this.released) {
                return false;
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processReleased_0() {
            this.processReleasedStats_0();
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
        

        function processGD_1(gameLayerArray) {
            try {
                return this.process_0();
            } catch (jcaught22v) {
                local jcaught22 = ::jcatch(jcaught22v);
                if (::jinstanceof(jcaught22, "Exception")) {
                    local e = jcaught22;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19564), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught22;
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    touchMotionGestureFactory = null;
    rectangleCollisionUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19657 = null;
    runnable = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26();
            this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19657 = "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,";
            this.runnable = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1_0();
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.currentRunnable = this.runnable;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            local size = this.globals.LeftGDGameLayerList.size_0();
            local gameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                gameLayer = this.globals.LeftGDGameLayerList.get_1(index);
                local point = motionGestureEvent.getCurrentPoint_0();
                if (this.rectangleCollisionUtil.isInside_6(gameLayer.getXP_0(), ::jint(gameLayer.getYP_0() - 2), gameLayer.getX2_0(), ::jint(gameLayer.getY2_0() + 2), point.getX_0(), point.getY_0())) {
                    if ((lastMotionGestureInput == this.touchMotionGestureFactory.PRESSED)) {
                        return this.process_0();
                    } else if ((lastMotionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                        this.processReleased_0();
                    }
                } else {
                    this.processReleased_0();
                }
            }
            return false;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if ((this.currentRunnable != ::NullRunnable.getInstance_0())) {
                this.currentRunnable = ::NullRunnable.getInstance_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].processReleased_0();
            } else {
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught23v) {
                local jcaught23 = ::jcatch(jcaught23v);
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                if (::jinstanceof(jcaught23, "Exception")) {
                    local e = jcaught23;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19657), this, this.commonStrings.PROCESS, e);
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1 &lt;- class(::ABRunnable) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    globals = null;
    logUtil = null;
    commonStrings = null;
    gdNodeStatsFactory = null;
    gdUtil = null;
    gameGlobals = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1() {
                ;
                ;
                ;
                ;
                ;
                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1_0() {
                ::ABRunnable.jinit_ABRunnable_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_26_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1();
                this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
                this.logUtil = ::LogUtil.getInstance_0();
                this.commonStrings = ::CommonStrings.getInstance_0();
                this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                return this;
            }
            

            function run_0() {
                try {
                    this.gdNodeStatsFactory.push_2(0, 19657);
                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].process_0();
                    this.gdNodeStatsFactory.push_2(1, 19657);
                } catch (jcaught24v) {
                    local jcaught24 = ::jcatch(jcaught24v);
                    if (::jinstanceof(jcaught24, "Exception")) {
                        local e = jcaught24;
                    this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "Runnable"), this, this.commonStrings.RUN, e);
                    } else {
                        throw jcaught24;
                    }
                }
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_27 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_27";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_19681 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_27() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_27_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_27();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19681 = "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local size = this.globals.ShipGDGameLayerList.size_0();
            local ShipGDGameLayer = null;
            local Ship = null;
            for (local index = 0; (index &lt; size); index++) {
                ShipGDGameLayer = this.globals.ShipGDGameLayerList.get_1(index);
                Ship = ShipGDGameLayer.gdObject;
                if ((ShipGDGameLayer.getXP_0() &gt; 50)) {
                    return true;
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if (true) {
                    throw ::RuntimeException().jinit_RuntimeException_0();
                }
            } catch (jcaught25v) {
                local jcaught25 = ::jcatch(jcaught25v);
                if (::jinstanceof(jcaught25, "Exception")) {
                    local e = jcaught25;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19681), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught25;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    touchMotionGestureFactory = null;
    rectangleCollisionUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19724 = null;
    runnable = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28();
            this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19724 = "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,";
            this.runnable = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1_0();
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.currentRunnable = this.runnable;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            local size = this.globals.RightGDGameLayerList.size_0();
            local gameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                gameLayer = this.globals.RightGDGameLayerList.get_1(index);
                local point = motionGestureEvent.getCurrentPoint_0();
                if (this.rectangleCollisionUtil.isInside_6(gameLayer.getXP_0(), ::jint(gameLayer.getYP_0() - 2), gameLayer.getX2_0(), ::jint(gameLayer.getY2_0() + 2), point.getX_0(), point.getY_0())) {
                    if ((lastMotionGestureInput == this.touchMotionGestureFactory.PRESSED)) {
                        return this.process_0();
                    } else if ((lastMotionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                        this.processReleased_0();
                    }
                } else {
                    this.processReleased_0();
                }
            }
            return false;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if ((this.currentRunnable != ::NullRunnable.getInstance_0())) {
                this.currentRunnable = ::NullRunnable.getInstance_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].processReleased_0();
            } else {
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught26v) {
                local jcaught26 = ::jcatch(jcaught26v);
                if (::jinstanceof(jcaught26, "Exception")) {
                    local e = jcaught26;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19724), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught26;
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1 &lt;- class(::ABRunnable) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    globals = null;
    logUtil = null;
    commonStrings = null;
    gdNodeStatsFactory = null;
    gdUtil = null;
    gameGlobals = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1() {
                ;
                ;
                ;
                ;
                ;
                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1_0() {
                ::ABRunnable.jinit_ABRunnable_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_28_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1();
                this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
                this.logUtil = ::LogUtil.getInstance_0();
                this.commonStrings = ::CommonStrings.getInstance_0();
                this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                return this;
            }
            

            function run_0() {
                try {
                    this.gdNodeStatsFactory.push_2(0, 19724);
                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].process_0();
                    this.gdNodeStatsFactory.push_2(1, 19724);
                } catch (jcaught27v) {
                    local jcaught27 = ::jcatch(jcaught27v);
                    if (::jinstanceof(jcaught27, "Exception")) {
                        local e = jcaught27;
                    this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "Runnable"), this, this.commonStrings.RUN, e);
                    } else {
                        throw jcaught27;
                    }
                }
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_29 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_29";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_19748 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_29() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_29_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_29();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19748 = "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local size = this.globals.ShipGDGameLayerList.size_0();
            local ShipGDGameLayer = null;
            local Ship = null;
            for (local index = 0; (index &lt; size); index++) {
                ShipGDGameLayer = this.globals.ShipGDGameLayerList.get_1(index);
                Ship = ShipGDGameLayer.gdObject;
                if ((ShipGDGameLayer.getXP_0() &lt; this.gdUtil.SceneWindowWidth_0())) {
                    return true;
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if (true) {
                    throw ::RuntimeException().jinit_RuntimeException_0();
                }
            } catch (jcaught28v) {
                local jcaught28 = ::jcatch(jcaught28v);
                if (::jinstanceof(jcaught28, "Exception")) {
                    local e = jcaught28;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19748), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught28;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    touchMotionGestureFactory = null;
    rectangleCollisionUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19791 = null;
    runnable = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30();
            this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19791 = "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,";
            this.runnable = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1_0();
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.currentRunnable = this.runnable;
            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            local size = this.globals.FireGDGameLayerList.size_0();
            local gameLayer = null;
            for (local index = 0; (index &lt; size); index++) {
                gameLayer = this.globals.FireGDGameLayerList.get_1(index);
                local point = motionGestureEvent.getCurrentPoint_0();
                if (this.rectangleCollisionUtil.isInside_6(gameLayer.getXP_0(), ::jint(gameLayer.getYP_0() - 2), gameLayer.getX2_0(), ::jint(gameLayer.getY2_0() + 2), point.getX_0(), point.getY_0())) {
                    if ((lastMotionGestureInput == this.touchMotionGestureFactory.PRESSED)) {
                        return this.process_0();
                    } else if ((lastMotionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                        this.processReleased_0();
                    }
                } else {
                    this.processReleased_0();
                }
            }
            return false;
        }
        

        function processReleased_0() {
            ::GDNode.processReleasedStats_0.call(this);
            if ((this.currentRunnable != ::NullRunnable.getInstance_0())) {
                this.currentRunnable = ::NullRunnable.getInstance_0();
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].processReleased_0();
            } else {
            }
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught29v) {
                local jcaught29 = ::jcatch(jcaught29v);
                if (::jinstanceof(jcaught29, "Exception")) {
                    local e = jcaught29;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19791), this, this.commonStrings.PROCESS, e);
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1 &lt;- class(::ABRunnable) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    globals = null;
    logUtil = null;
    commonStrings = null;
    gdNodeStatsFactory = null;
    gdUtil = null;
    gameGlobals = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1() {
                ;
                ;
                ;
                ;
                ;
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1_0() {
                ::ABRunnable.jinit_ABRunnable_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_30_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1();
                this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
                this.logUtil = ::LogUtil.getInstance_0();
                this.commonStrings = ::CommonStrings.getInstance_0();
                this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                return this;
            }
            

            function run_0() {
                try {
                    this.gdNodeStatsFactory.push_2(0, 19791);
                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].process_0();
                    this.gdNodeStatsFactory.push_2(1, 19791);
                } catch (jcaught30v) {
                    local jcaught30 = ::jcatch(jcaught30v);
                    if (::jinstanceof(jcaught30, "Exception")) {
                        local e = jcaught30;
                    this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "Runnable"), this, this.commonStrings.RUN, e);
                    } else {
                        throw jcaught30;
                    }
                }
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_31 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_31";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    groupLayerManagerListener = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19815 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_31() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_31_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_31();
            this.groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19815 = "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = this.processC_0();
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught31v) {
                local jcaught31 = ::jcatch(jcaught31v);
                if (::jinstanceof(jcaught31, "Exception")) {
                    local e = jcaught31;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19815), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught31;
                }
            }
            return true;
        }
        

        function processC_0() {
            local size = this.groupLayerManagerListener.getGroupSize_1(this.globals.BulletGroupInterface);
            if ((size &lt; 1)) {
                return true;
            } else {
                return false;
            }
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19911 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19911 = "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.logUtil.putF_3(this.CONDITION_AS_STRING_19911, this, this.commonStrings.PROCESS);
            { let jix1 = ::Canvas.staticGet_LEFT(); this.globals.inputProcessorArray[jix1] = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1_0() };
            local size = ::InputFactory.getInstance_0().MAX;
            for (local index = 0; (index &lt; size); index++) {
                if ((index != ::Canvas.staticGet_LEFT())) {
                    this.globals.unmappedInputProcessorArray[index] = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2_0();
                }
            }
            { let jix1 = this.gameGlobals.NODE_19911; this.gameGlobals.nodeArray[jix1] = ::GDNode().jinit_GDNode_1(19911) };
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
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19911), this, this.commonStrings.PROCESS, e);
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1 &lt;- class(::GDRGameInputProcessor) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    hasPressed = false;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1() {
                ;
                ;
                ;
                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1_0() {
                ::GDRGameInputProcessor.jinit_GDRGameInputProcessor_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
                this.hasPressed = false;
                return this;
            }
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                this.releasedGameInputProcessor.processEvent_2(allbinaryLayerManager, gameKeyEvent);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].process_0();
            }
            

            function processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].processReleased_0();
                this.releasedGameInputProcessor.processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent);
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2 &lt;- class(::GameInputProcessor) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2";
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    hasPressed = false;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2() {
                ;
                ;
                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2_0() {
                ::GameInputProcessor.jinit_GameInputProcessor_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_32_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                this.hasPressed = false;
                return this;
            }
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
            }
            

            function processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent) {
            }
            

            function process_2(allbinaryLayerManager, keyAsInteger) {
            }
            

            function processReleased_2(allbinaryLayerManager, keyAsInteger) {
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_33 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_33";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_19930 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_33() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_33_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_33();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19930 = "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local size = this.globals.ShipGDGameLayerList.size_0();
            local ShipGDGameLayer = null;
            local Ship = null;
            for (local index = 0; (index &lt; size); index++) {
                ShipGDGameLayer = this.globals.ShipGDGameLayerList.get_1(index);
                Ship = ShipGDGameLayer.gdObject;
                if ((ShipGDGameLayer.getXP_0() &gt; 50)) {
                    return true;
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if (true) {
                    throw ::RuntimeException().jinit_RuntimeException_0();
                }
            } catch (jcaught33v) {
                local jcaught33 = ::jcatch(jcaught33v);
                if (::jinstanceof(jcaught33, "Exception")) {
                    local e = jcaught33;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19930), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught33;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_19973 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19973 = "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.logUtil.putF_3(this.CONDITION_AS_STRING_19973, this, this.commonStrings.PROCESS);
            { let jix1 = ::Canvas.staticGet_RIGHT(); this.globals.inputProcessorArray[jix1] = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1_0() };
            local size = ::InputFactory.getInstance_0().MAX;
            for (local index = 0; (index &lt; size); index++) {
                if ((index != ::Canvas.staticGet_RIGHT())) {
                    this.globals.unmappedInputProcessorArray[index] = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2_0();
                }
            }
            { let jix1 = this.gameGlobals.NODE_19973; this.gameGlobals.nodeArray[jix1] = ::GDNode().jinit_GDNode_1(19973) };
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
            } catch (jcaught34v) {
                local jcaught34 = ::jcatch(jcaught34v);
                if (::jinstanceof(jcaught34, "Exception")) {
                    local e = jcaught34;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19973), this, this.commonStrings.PROCESS, e);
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1 &lt;- class(::GDRGameInputProcessor) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    hasPressed = false;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1() {
                ;
                ;
                ;
                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1_0() {
                ::GDRGameInputProcessor.jinit_GDRGameInputProcessor_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
                this.hasPressed = false;
                return this;
            }
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                this.releasedGameInputProcessor.processEvent_2(allbinaryLayerManager, gameKeyEvent);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].process_0();
            }
            

            function processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].processReleased_0();
                this.releasedGameInputProcessor.processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent);
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2 &lt;- class(::GameInputProcessor) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2";
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    hasPressed = false;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2() {
                ;
                ;
                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2_0() {
                ::GameInputProcessor.jinit_GameInputProcessor_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_34_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                this.hasPressed = false;
                return this;
            }
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
            }
            

            function processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent) {
            }
            

            function process_2(allbinaryLayerManager, keyAsInteger) {
            }
            

            function processReleased_2(allbinaryLayerManager, keyAsInteger) {
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_35 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_35";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_19992 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_35() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_35_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_35();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_19992 = "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local size = this.globals.ShipGDGameLayerList.size_0();
            local ShipGDGameLayer = null;
            local Ship = null;
            for (local index = 0; (index &lt; size); index++) {
                ShipGDGameLayer = this.globals.ShipGDGameLayerList.get_1(index);
                Ship = ShipGDGameLayer.gdObject;
                if ((ShipGDGameLayer.getXP_0() &lt; ::jint(this.gdUtil.SceneWindowWidth_0() - 50))) {
                    return true;
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return false;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                if (true) {
                    throw ::RuntimeException().jinit_RuntimeException_0();
                }
            } catch (jcaught35v) {
                local jcaught35 = ::jcatch(jcaught35v);
                if (::jinstanceof(jcaught35, "Exception")) {
                    local e = jcaught35;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_19992), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught35;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_20035 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20035 = "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.logUtil.putF_3(this.CONDITION_AS_STRING_20035, this, this.commonStrings.PROCESS);
            { let jix1 = ::Canvas.staticGet_KEY_NUM0(); this.globals.inputProcessorArray[jix1] = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1_0() };
            local size = ::InputFactory.getInstance_0().MAX;
            for (local index = 0; (index &lt; size); index++) {
                if ((index != ::Canvas.staticGet_KEY_NUM0())) {
                    this.globals.unmappedInputProcessorArray[index] = ::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2().jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2_0();
                }
            }
            { let jix1 = this.gameGlobals.NODE_20035; this.gameGlobals.nodeArray[jix1] = ::GDNode().jinit_GDNode_1(20035) };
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
            } catch (jcaught36v) {
                local jcaught36 = ::jcatch(jcaught36v);
                if (::jinstanceof(jcaught36, "Exception")) {
                    local e = jcaught36;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20035), this, this.commonStrings.PROCESS, e);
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1 &lt;- class(::GDRGameInputProcessor) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    hasPressed = false;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1() {
                ;
                ;
                ;
                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1_0() {
                ::GDRGameInputProcessor.jinit_GDRGameInputProcessor_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
                this.hasPressed = false;
                return this;
            }
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                this.releasedGameInputProcessor.processEvent_2(allbinaryLayerManager, gameKeyEvent);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].process_0();
            }
            

            function processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].processReleased_0();
                this.releasedGameInputProcessor.processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent);
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2 &lt;- class(::GameInputProcessor) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2";
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    hasPressed = false;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2() {
                ;
                ;
                ;
    }
            

            function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2_0() {
                ::GameInputProcessor.jinit_GameInputProcessor_0.call(this);
                this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_36_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                this.hasPressed = false;
                return this;
            }
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
            }
            

            function processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent) {
            }
            

            function process_2(allbinaryLayerManager, keyAsInteger) {
            }
            

            function processReleased_2(allbinaryLayerManager, keyAsInteger) {
            }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_37 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_37";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    groupLayerManagerListener = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_20054 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_37() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_37_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_37();
            this.groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20054 = "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = this.processC_0();
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught37v) {
                local jcaught37 = ::jcatch(jcaught37v);
                if (::jinstanceof(jcaught37, "Exception")) {
                    local e = jcaught37;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20054), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught37;
                }
            }
            return true;
        }
        

        function processC_0() {
            local size = this.groupLayerManagerListener.getGroupSize_1(this.globals.BulletGroupInterface);
            if ((size &lt; 1)) {
                return true;
            } else {
                return false;
            }
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_38 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_38";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_20149 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_38() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_38_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_38();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20149 = "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.BulletGDGameLayerList;
            local EnemySize3 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local EnemyIndex3 = 0; (EnemyIndex3 &lt; EnemySize3); EnemyIndex3++) {
                local gdGameLayerList = (this.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex3));
                local index2 = 0;
                while ((index2 &lt; gdGameLayerList2.size_0())) {
                    local initialSize2 = gdGameLayerList2.size_0();
                    local gameLayer2 = gdGameLayerList2.get_1(index2);
                    local index = 0;
                    while ((index &lt; gdGameLayerList.size_0())) {
                        local initialSize = gdGameLayerList.size_0();
                        local gameLayer = gdGameLayerList.get_1(index);
                        if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                            if (gameLayer2.isDestroyed_0()) {
                                this.logUtil.putF_3((this.CONDITION_AS_STRING_20149 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                                return result;
                            }
                            this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                            this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                            this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                            this.gameGlobals.tempGameLayerArray[25] = gameLayer;
                            result = true;
                        }
                        if ((initialSize &gt; gdGameLayerList.size_0())) {
                            index -= (index != -2147483648 ? 1 : -4294967295);
                        }
                        index += (index != 2147483647 ? 1 : -4294967295);
                    }
                    if ((initialSize2 &gt; gdGameLayerList2.size_0())) {
                        index2 -= (index2 != -2147483648 ? 1 : -4294967295);
                    }
                    index2 += (index2 != 2147483647 ? 1 : -4294967295);
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.BulletGDGameLayerList;
            local EnemySize3 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local EnemyIndex3 = 0; (EnemyIndex3 &lt; EnemySize3); EnemyIndex3++) {
                local gdGameLayerList = (this.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex3));
                local gameLayer2 = gdGameLayerList2.get_1(index3);
                local index = 0;
                while ((index &lt; gdGameLayerList.size_0())) {
                    local initialSize = gdGameLayerList.size_0();
                    local gameLayer = gdGameLayerList.get_1(index);
                    if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_20149 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[25] = gameLayer;
                        result = true;
                    }
                    if ((initialSize &gt; gdGameLayerList.size_0())) {
                        index -= (index != -2147483648 ? 1 : -4294967295);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            local result = false;
            try {
                local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
                if ((BulletGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BulletGDGameLayer = BulletGDGameLayerList.get_1(0);
                local Bullet = BulletGDGameLayer.gdObject;
                local sizeG25 = this.globals.EnemyGDGameLayerListOfList.size_0();
                for (local indexG25 = 0; (indexG25 &lt; sizeG25); indexG25++) {
                    local EnemyGDGameLayerList25 = this.globals.EnemyGDGameLayerListOfList.get_1(indexG25);
                    if ((EnemyGDGameLayerList25.size_0() == 0)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                        return false;
                    }
                    local EnemyGDGameLayer25 = EnemyGDGameLayerList25.get_1(0);
                    local Enemy25 = EnemyGDGameLayer25.gdObject;
                    if (EnemyGDGameLayer25.getCollidableInferface_0().isCollision_2(EnemyGDGameLayer25, BulletGDGameLayer)) {
                        if (EnemyGDGameLayer25.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_20149 + " GD Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        gameLayerArray[9] = BulletGDGameLayer;
                        gameLayerArray[25] = EnemyGDGameLayer25;
                        result = true;
                    }
                }
            } catch (jcaught38v) {
                local jcaught38 = ::jcatch(jcaught38v);
                if (::jinstanceof(jcaught38, "Exception")) {
                    local e = jcaught38;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20149), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught38;
                }
            }
            return result;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_39 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_39";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_20263 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_39() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_39_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_39();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20263 = "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.BulletGDGameLayerList;
            local gdGameLayerList = this.globals.BombGDGameLayerList;
            local index2 = 0;
            while ((index2 &lt; gdGameLayerList2.size_0())) {
                local initialSize2 = gdGameLayerList2.size_0();
                local gameLayer2 = gdGameLayerList2.get_1(index2);
                local index = 0;
                while ((index &lt; gdGameLayerList.size_0())) {
                    local initialSize = gdGameLayerList.size_0();
                    local gameLayer = gdGameLayerList.get_1(index);
                    if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_20263 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[41] = gameLayer;
                        result = true;
                    }
                    if ((initialSize &gt; gdGameLayerList.size_0())) {
                        index -= (index != -2147483648 ? 1 : -4294967295);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
                if ((initialSize2 &gt; gdGameLayerList2.size_0())) {
                    index2 -= (index2 != -2147483648 ? 1 : -4294967295);
                }
                index2 += (index2 != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.BulletGDGameLayerList;
            local gdGameLayerList = this.globals.BombGDGameLayerList;
            local gameLayer2 = gdGameLayerList2.get_1(index3);
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                local gameLayer = gdGameLayerList.get_1(index);
                if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_20263 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[41] = gameLayer;
                    result = true;
                }
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            local result = false;
            try {
                local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
                if ((BulletGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BulletGDGameLayer = BulletGDGameLayerList.get_1(0);
                local Bullet = BulletGDGameLayer.gdObject;
                local BombGDGameLayerList = this.globals.BombGDGameLayerList;
                if ((BombGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BombGDGameLayer25 = BombGDGameLayerList.get_1(0);
                local Bomb25 = BombGDGameLayer25.gdObject;
                if (BombGDGameLayer25.getCollidableInferface_0().isCollision_2(BombGDGameLayer25, BulletGDGameLayer)) {
                    if (BombGDGameLayer25.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_20263 + " GD Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    gameLayerArray[9] = BulletGDGameLayer;
                    gameLayerArray[41] = BombGDGameLayer25;
                    result = true;
                }
            } catch (jcaught39v) {
                local jcaught39 = ::jcatch(jcaught39v);
                if (::jinstanceof(jcaught39, "Exception")) {
                    local e = jcaught39;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20263), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught39;
                }
            }
            return result;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_40 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_40";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_20359 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_40() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_40_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_40();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20359 = "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.BulletGDGameLayerList;
            local gdGameLayerList = this.globals.BaseGDGameLayerList;
            local index2 = 0;
            while ((index2 &lt; gdGameLayerList2.size_0())) {
                local initialSize2 = gdGameLayerList2.size_0();
                local gameLayer2 = gdGameLayerList2.get_1(index2);
                local index = 0;
                while ((index &lt; gdGameLayerList.size_0())) {
                    local initialSize = gdGameLayerList.size_0();
                    local gameLayer = gdGameLayerList.get_1(index);
                    if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_20359 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[44] = gameLayer;
                        result = true;
                    }
                    if ((initialSize &gt; gdGameLayerList.size_0())) {
                        index -= (index != -2147483648 ? 1 : -4294967295);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
                if ((initialSize2 &gt; gdGameLayerList2.size_0())) {
                    index2 -= (index2 != -2147483648 ? 1 : -4294967295);
                }
                index2 += (index2 != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.BulletGDGameLayerList;
            local gdGameLayerList = this.globals.BaseGDGameLayerList;
            local gameLayer2 = gdGameLayerList2.get_1(index3);
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                local gameLayer = gdGameLayerList.get_1(index);
                if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_20359 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[44] = gameLayer;
                    result = true;
                }
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            local result = false;
            try {
                local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
                if ((BulletGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BulletGDGameLayer = BulletGDGameLayerList.get_1(0);
                local Bullet = BulletGDGameLayer.gdObject;
                local BaseGDGameLayerList = this.globals.BaseGDGameLayerList;
                if ((BaseGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BaseGDGameLayer25 = BaseGDGameLayerList.get_1(0);
                local Base25 = BaseGDGameLayer25.gdObject;
                if (BaseGDGameLayer25.getCollidableInferface_0().isCollision_2(BaseGDGameLayer25, BulletGDGameLayer)) {
                    if (BaseGDGameLayer25.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_20359 + " GD Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    gameLayerArray[9] = BulletGDGameLayer;
                    gameLayerArray[44] = BaseGDGameLayer25;
                    result = true;
                }
            } catch (jcaught40v) {
                local jcaught40 = ::jcatch(jcaught40v);
                if (::jinstanceof(jcaught40, "Exception")) {
                    local e = jcaught40;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20359), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught40;
                }
            }
            return result;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_41 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_41";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_20460 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_41() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_41_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_41();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20460 = "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((BulletGDGameLayer.getYP_0() &lt; ::jint(-Bullet.Height_1(null)))) {
                    return true;
                }
            } catch (jcaught41v) {
                local jcaught41 = ::jcatch(jcaught41v);
                if (::jinstanceof(jcaught41, "Exception")) {
                    local e = jcaught41;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20460), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught41;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_42 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_42";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    CONDITION_AS_STRING_20548 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_42() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_42_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_42();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20548 = "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            ::GDNode.processStatsE_0.call(this);
            return false;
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
                if ((BombGDGameLayer.getYP_0() &gt; this.gdUtil.SceneWindowHeight_0())) {
                    return true;
                }
            } catch (jcaught42v) {
                local jcaught42 = ::jcatch(jcaught42v);
                if (::jinstanceof(jcaught42, "Exception")) {
                    local e = jcaught42;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20548), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught42;
                }
            }
            return false;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_43 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_43";
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_20608 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_43() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_43_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_43();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20608 = "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.BombGDGameLayerList;
            local gdGameLayerList = this.globals.BaseGDGameLayerList;
            local index2 = 0;
            while ((index2 &lt; gdGameLayerList2.size_0())) {
                local initialSize2 = gdGameLayerList2.size_0();
                local gameLayer2 = gdGameLayerList2.get_1(index2);
                local index = 0;
                while ((index &lt; gdGameLayerList.size_0())) {
                    local initialSize = gdGameLayerList.size_0();
                    local gameLayer = gdGameLayerList.get_1(index);
                    if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_20608 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[16] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[44] = gameLayer;
                        result = true;
                    }
                    if ((initialSize &gt; gdGameLayerList.size_0())) {
                        index -= (index != -2147483648 ? 1 : -4294967295);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
                if ((initialSize2 &gt; gdGameLayerList2.size_0())) {
                    index2 -= (index2 != -2147483648 ? 1 : -4294967295);
                }
                index2 += (index2 != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.BombGDGameLayerList;
            local gdGameLayerList = this.globals.BaseGDGameLayerList;
            local gameLayer2 = gdGameLayerList2.get_1(index3);
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                local gameLayer = gdGameLayerList.get_1(index);
                if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_20608 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[16] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[44] = gameLayer;
                    result = true;
                }
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            local result = false;
            try {
                local BombGDGameLayerList = this.globals.BombGDGameLayerList;
                if ((BombGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BombGDGameLayer = BombGDGameLayerList.get_1(0);
                local Bomb = BombGDGameLayer.gdObject;
                local BaseGDGameLayerList = this.globals.BaseGDGameLayerList;
                if ((BaseGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BaseGDGameLayer25 = BaseGDGameLayerList.get_1(0);
                local Base25 = BaseGDGameLayer25.gdObject;
                if (BaseGDGameLayer25.getCollidableInferface_0().isCollision_2(BaseGDGameLayer25, BombGDGameLayer)) {
                    if (BaseGDGameLayer25.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_20608 + " GD Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    gameLayerArray[16] = BombGDGameLayer;
                    gameLayerArray[44] = BaseGDGameLayer25;
                    result = true;
                }
            } catch (jcaught43v) {
                local jcaught43 = ::jcatch(jcaught43v);
                if (::jinstanceof(jcaught43, "Exception")) {
                    local e = jcaught43;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20608), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught43;
                }
            }
            return result;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_44 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_44";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gameTickTimeDelayHelper = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    resources = null;
    EVENT_AS_STRING_20722 = null;
    CONDITION_AS_STRING_20727 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_44() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_44_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_44();
            this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=";
            this.CONDITION_AS_STRING_20727 = "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.globals.UFOTimerTimeDelayHelper.delay = (::jint(1000 * 15));
            if (this.globals.UFOTimerTimeDelayHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
                return true;
            } else {
                return false;
            }
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught44v) {
                local jcaught44 = ::jcatch(jcaught44v);
                if (::jinstanceof(jcaught44, "Exception")) {
                    local e = jcaught44;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20727), this, this.commonStrings.PROCESS, e);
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
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_45 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_45";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    groupLayerManagerListener = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_20749 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_45() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_45_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_45();
            this.groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20749 = "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = this.processC_0();
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught45v) {
                local jcaught45 = ::jcatch(jcaught45v);
                if (::jinstanceof(jcaught45, "Exception")) {
                    local e = jcaught45;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20749), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught45;
                }
            }
            return true;
        }
        

        function processC_0() {
            local size = this.groupLayerManagerListener.getGroupSize_1(this.globals.UFOGroupInterface);
            if ((size &lt; 1)) {
                return true;
            } else {
                return false;
            }
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_46 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_46";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    CONDITION_AS_STRING_20833 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_46() {
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_46_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_46();
            this.CONDITION_AS_STRING_20833 = "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,";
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
            } catch (jcaught46v) {
                local jcaught46 = ::jcatch(jcaught46v);
                if (::jinstanceof(jcaught46, "Exception")) {
                    local e = jcaught46;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20833), this, this.commonStrings.PROCESS, e);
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

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_47 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_47";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_20882 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_47() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_47_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_47();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_20882 = "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.UFOGDGameLayerList;
            local gdGameLayerList = this.globals.BulletGDGameLayerList;
            local index2 = 0;
            while ((index2 &lt; gdGameLayerList2.size_0())) {
                local initialSize2 = gdGameLayerList2.size_0();
                local gameLayer2 = gdGameLayerList2.get_1(index2);
                local index = 0;
                while ((index &lt; gdGameLayerList.size_0())) {
                    local initialSize = gdGameLayerList.size_0();
                    local gameLayer = gdGameLayerList.get_1(index);
                    if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_20882 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[15] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[34] = gameLayer;
                        result = true;
                    }
                    if ((initialSize &gt; gdGameLayerList.size_0())) {
                        index -= (index != -2147483648 ? 1 : -4294967295);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
                if ((initialSize2 &gt; gdGameLayerList2.size_0())) {
                    index2 -= (index2 != -2147483648 ? 1 : -4294967295);
                }
                index2 += (index2 != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.UFOGDGameLayerList;
            local gdGameLayerList = this.globals.BulletGDGameLayerList;
            local gameLayer2 = gdGameLayerList2.get_1(index3);
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                local gameLayer = gdGameLayerList.get_1(index);
                if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_20882 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[15] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[34] = gameLayer;
                    result = true;
                }
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            local result = false;
            try {
                local BulletGDGameLayerList = this.globals.BulletGDGameLayerList;
                if ((BulletGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BulletGDGameLayer25 = BulletGDGameLayerList.get_1(0);
                local Bullet25 = BulletGDGameLayer25.gdObject;
                local UFOGDGameLayerList = this.globals.UFOGDGameLayerList;
                if ((UFOGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local UFOGDGameLayer = UFOGDGameLayerList.get_1(0);
                local UFO = UFOGDGameLayer.gdObject;
                if (BulletGDGameLayer25.getCollidableInferface_0().isCollision_2(BulletGDGameLayer25, UFOGDGameLayer)) {
                    if (BulletGDGameLayer25.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_20882 + " GD Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    gameLayerArray[15] = UFOGDGameLayer;
                    gameLayerArray[34] = BulletGDGameLayer25;
                    result = true;
                }
            } catch (jcaught47v) {
                local jcaught47 = ::jcatch(jcaught47v);
                if (::jinstanceof(jcaught47, "Exception")) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                    local e = jcaught47;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_20882), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught47;
                }
            }
            return result;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_48 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_48";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    groupLayerManagerListener = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_21019 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_48() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_48_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_48();
            this.groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_21019 = "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = this.processC_0();
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            try {
                return this.process_0();
            } catch (jcaught48v) {
                local jcaught48 = ::jcatch(jcaught48v);
                if (::jinstanceof(jcaught48, "Exception")) {
                    local e = jcaught48;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_21019), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught48;
                }
            }
            return true;
        }
        

        function processC_0() {
            local size = this.groupLayerManagerListener.getGroupSize_1(this.globals.EnemyGroupInterface);
            if ((size == 0)) {
                return true;
            } else {
                return false;
            }
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_49 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_49";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_21177 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_49() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_49_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_49();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_21177 = "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179].process_0()) {
                result = true;
            }
            if (result) {
                this.processSub_0();
                return result;
            }
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198].process_0()) {
                result = true;
            }
            if (result) {
                this.processSub_0();
                return result;
            }
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.processMotionSub_2(motionGestureEvent, lastMotionGestureInput);
                return true;
            }
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198].processMotion_2(motionGestureEvent, lastMotionGestureInput)) {
                this.processMotionSub_2(motionGestureEvent, lastMotionGestureInput);
                return true;
            }
            return false;
        }
        

        function processGD_1(gameLayerArray) {
            ::GDNode.processGDStats_1.call(this, gameLayerArray);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179].processGD_1(gameLayerArray)) {
                this.processArraySub_1(gameLayerArray);
                return true;
            }
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198].processGD_1(gameLayerArray)) {
                this.processArraySub_1(gameLayerArray);
                return true;
            }
            return false;
        }
        

        function processSub_0() {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224].process_0();
        }
        

        function processMotionSub_2(motionGestureEvent, lastMotionGestureInput) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224].processMotion_2(motionGestureEvent, lastMotionGestureInput);
        }
        

        function processArraySub_1(gameLayerArray) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224].processGD_1(gameLayerArray);
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_50 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_50";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_21179 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_50() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_50_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_50();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_21179 = "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.ShipGDGameLayerList;
            local EnemySize3 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local EnemyIndex3 = 0; (EnemyIndex3 &lt; EnemySize3); EnemyIndex3++) {
                local gdGameLayerList = (this.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex3));
                local index2 = 0;
                while ((index2 &lt; gdGameLayerList2.size_0())) {
                    local initialSize2 = gdGameLayerList2.size_0();
                    local gameLayer2 = gdGameLayerList2.get_1(index2);
                    local index = 0;
                    while ((index &lt; gdGameLayerList.size_0())) {
                        local initialSize = gdGameLayerList.size_0();
                        local gameLayer = gdGameLayerList.get_1(index);
                        if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                            if (gameLayer2.isDestroyed_0()) {
                                this.logUtil.putF_3((this.CONDITION_AS_STRING_21179 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                                return result;
                            }
                            this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                            this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                            this.gameGlobals.tempGameLayerArray[7] = gameLayer2;
                            this.gameGlobals.tempGameLayerArray[25] = gameLayer;
                            result = true;
                        }
                        if ((initialSize &gt; gdGameLayerList.size_0())) {
                            index -= (index != -2147483648 ? 1 : -4294967295);
                        }
                        index += (index != 2147483647 ? 1 : -4294967295);
                    }
                    if ((initialSize2 &gt; gdGameLayerList2.size_0())) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                        index2 -= (index2 != -2147483648 ? 1 : -4294967295);
                    }
                    index2 += (index2 != 2147483647 ? 1 : -4294967295);
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.ShipGDGameLayerList;
            local EnemySize3 = this.globals.EnemyGDGameLayerListOfList.size_0();
            for (local EnemyIndex3 = 0; (EnemyIndex3 &lt; EnemySize3); EnemyIndex3++) {
                local gdGameLayerList = (this.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex3));
                local gameLayer2 = gdGameLayerList2.get_1(index3);
                local index = 0;
                while ((index &lt; gdGameLayerList.size_0())) {
                    local initialSize = gdGameLayerList.size_0();
                    local gameLayer = gdGameLayerList.get_1(index);
                    if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_21179 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[7] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[25] = gameLayer;
                        result = true;
                    }
                    if ((initialSize &gt; gdGameLayerList.size_0())) {
                        index -= (index != -2147483648 ? 1 : -4294967295);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            local result = false;
            try {
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                if ((ShipGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
                local Ship = ShipGDGameLayer.gdObject;
                local sizeG25 = this.globals.EnemyGDGameLayerListOfList.size_0();
                for (local indexG25 = 0; (indexG25 &lt; sizeG25); indexG25++) {
                    local EnemyGDGameLayerList25 = this.globals.EnemyGDGameLayerListOfList.get_1(indexG25);
                    if ((EnemyGDGameLayerList25.size_0() == 0)) {
                        return false;
                    }
                    local EnemyGDGameLayer25 = EnemyGDGameLayerList25.get_1(0);
                    local Enemy25 = EnemyGDGameLayer25.gdObject;
                    if (EnemyGDGameLayer25.getCollidableInferface_0().isCollision_2(EnemyGDGameLayer25, ShipGDGameLayer)) {
                        if (EnemyGDGameLayer25.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_21179 + " GD Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        gameLayerArray[7] = ShipGDGameLayer;
                        gameLayerArray[25] = EnemyGDGameLayer25;
                        result = true;
                    }
                }
            } catch (jcaught49v) {
                local jcaught49 = ::jcatch(jcaught49v);
                if (::jinstanceof(jcaught49, "Exception")) {
                    local e = jcaught49;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_21179), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught49;
                }
            }
            return result;
        }
        

        function processGDGameLayer_3(gameLayer, x, y) {
            local gdObject = gameLayer.gdObject;
            this.processGDObject_3(gdObject, x, y);
        }
        

        function processGDObject_3(gdObject, x, y) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_51 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_51";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_21198 = null;

    function initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_51() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_51_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationConditionGDNodes_GD0SpecialAnimationConditionGDNodes_Anon_init_51();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_21198 = "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.ShipGDGameLayerList;
            local gdGameLayerList = this.globals.BombGDGameLayerList;
            local index2 = 0;
            while ((index2 &lt; gdGameLayerList2.size_0())) {
                local initialSize2 = gdGameLayerList2.size_0();
                local gameLayer2 = gdGameLayerList2.get_1(index2);
                local index = 0;
                while ((index &lt; gdGameLayerList.size_0())) {
                    local initialSize = gdGameLayerList.size_0();
                    local gameLayer = gdGameLayerList.get_1(index);
                    if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed_0()) {
                            this.logUtil.putF_3((this.CONDITION_AS_STRING_21198 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[7] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[41] = gameLayer;
                        result = true;
                    }
                    if ((initialSize &gt; gdGameLayerList.size_0())) {
                        index -= (index != -2147483648 ? 1 : -4294967295);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
                if ((initialSize2 &gt; gdGameLayerList2.size_0())) {
                    index2 -= (index2 != -2147483648 ? 1 : -4294967295);
                }
                index2 += (index2 != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processIndex_1(index3) {
            ::GDNode.processStats_0.call(this);
            local result = false;
            local gdGameLayerList2 = this.globals.ShipGDGameLayerList;
            local gdGameLayerList = this.globals.BombGDGameLayerList;
            local gameLayer2 = gdGameLayerList2.get_1(index3);
            local index = 0;
            while ((index &lt; gdGameLayerList.size_0())) {
                local initialSize = gdGameLayerList.size_0();
                local gameLayer = gdGameLayerList.get_1(index);
                if (gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_21198 + " Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[7] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[41] = gameLayer;
                    result = true;
                }
                if ((initialSize &gt; gdGameLayerList.size_0())) {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            ::GDNode.processStatsE_0.call(this);
            return result;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            return this.process_0();
        }
        

        function processGD_1(gameLayerArray) {
            local result = false;
            try {
                local ShipGDGameLayerList = this.globals.ShipGDGameLayerList;
                if ((ShipGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local ShipGDGameLayer = ShipGDGameLayerList.get_1(0);
                local Ship = ShipGDGameLayer.gdObject;
                local BombGDGameLayerList = this.globals.BombGDGameLayerList;
                if ((BombGDGameLayerList.size_0() == 0)) {
                    return false;
                }
                local BombGDGameLayer25 = BombGDGameLayerList.get_1(0);
                local Bomb25 = BombGDGameLayer25.gdObject;
                if (BombGDGameLayer25.getCollidableInferface_0().isCollision_2(BombGDGameLayer25, ShipGDGameLayer)) {
                    if (BombGDGameLayer25.isDestroyed_0()) {
                        this.logUtil.putF_3((this.CONDITION_AS_STRING_21198 + " GD Collision not allowed is already destroyed"), this, this.commonStrings.PROCESS);
                        return result;
                    }
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                    gameLayerArray[7] = ShipGDGameLayer;
                    gameLayerArray[41] = BombGDGameLayer25;
                    result = true;
                }
            } catch (jcaught50v) {
                local jcaught50 = ::jcatch(jcaught50v);
                if (::jinstanceof(jcaught50, "Exception")) {
                    local e = jcaught50;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_21198), this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught50;
                }
            }
            return result;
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

<xsl:template name="fragment24">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutCondition name=Title
::GD1SpecialAnimationConditionGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationConditionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationConditionGDNodes"];
    nullUtil = null;
    arrayUtil = null;
    stringUtil = null;
    EMPTY_STRING = null;
    touchScreenFactory = null;
    touchMotionGestureFactory = null;
    rectangleCollisionUtil = null;
    smallIntegerSingletonFactory = null;
    groupLayerManagerListener = null;
    gameGlobalsFactory = null;
    gdNodes = null;
    objectStrings = null;
    gdNodeStatsFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;

    function initFields_GD1SpecialAnimationConditionGDNodes() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.touchScreenFactory = ::TouchScreenFactory.getInstance_0();
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdNodes = ::GDNodeUtil.getInstance_0().getOrCreateInstance_1(1);
        this.objectStrings = ::GDObjectStrings.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationConditionGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationConditionGDNodes);
            if (!("GD1SpecialAnimationConditionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationConditionGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationConditionGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationConditionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationConditionGDNodes);
        ::jstatic["GD1SpecialAnimationConditionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationConditionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationConditionGDNodes);
        if ((::GD1SpecialAnimationConditionGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationConditionGDNodes.staticSet_instance(::GD1SpecialAnimationConditionGDNodes().jinit_GD1SpecialAnimationConditionGDNodes_0());
        }
        return ::GD1SpecialAnimationConditionGDNodes.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationConditionGDNodes_0() {
        if (::GD1SpecialAnimationConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationConditionGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationConditionGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
            local NODE_22255 = ::GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_1().jinit_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_1_1(22255);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22255");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255] = NODE_22255;
            local NODE_22392 = ::GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_2().jinit_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_2_1(22392);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22392");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392] = NODE_22392;
            local NODE_22429 = ::GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3().jinit_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_1(22429);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22429");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429] = NODE_22429;
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
}

::GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_1 &lt;- class(::GDNode) {
    static jclassname = "GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gameGlobalsFactory = null;
    CONDITION_AS_STRING_22255 = null;

    function initFields_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_1() {
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_1_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_1();
            this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
            this.CONDITION_AS_STRING_22255 = "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            if (this.gameGlobalsFactory.newCanvas) {
                this.logUtil.putF_3(this.CONDITION_AS_STRING_22255, this, this.commonStrings.PROCESS);
                return true;
            }
            return false;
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
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_22255), this, this.commonStrings.PROCESS, e);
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

::GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_2 &lt;- class(::GDNode) {
    static jclassname = "GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_2";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    touchMotionGestureFactory = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_22392 = null;
    released = false;

    function initFields_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_2() {
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_2_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_2();
            this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_22392 = "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,";
            this.released = true;
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].process_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>            return true;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            ::GDNode.processMotionStats_1.call(this, motionGestureEvent);
            if ((motionGestureEvent.getMotionGesture_0() == this.touchMotionGestureFactory.RELEASED)) {
                this.released = true;
                return false;
            }
            if ((motionGestureEvent.getMotionGesture_0() == this.touchMotionGestureFactory.PRESSED)) {
                this.released = false;
            }
            if (this.released) {
                return false;
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processMotion_2(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        

        function processReleased_0() {
            this.processReleasedStats_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processReleased_0();
            return true;
        }
        

        function processGD_1(gameLayerArray) {
            try {
                return this.process_0();
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_22392), this, this.commonStrings.PROCESS, e);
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
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}

::GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3 &lt;- class(::GDNode) {
    static jclassname = "GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    CONDITION_AS_STRING_22429 = null;

    function initFields_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.CONDITION_AS_STRING_22429 = "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,";
            return this;
        }
        

        function process_0() {
            ::GDNode.processStats_0.call(this);
            this.logUtil.putF_3(this.CONDITION_AS_STRING_22429, this, this.commonStrings.PROCESS);
            this.globals.anyKeyProcessorArray[0] = ::GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1().jinit_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1_0();
            { let jix1 = this.gameGlobals.NODE_22429; this.gameGlobals.nodeArray[jix1] = ::GDNode().jinit_GDNode_1(22429) };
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
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_22429), this, this.commonStrings.PROCESS, e);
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

::GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1 &lt;- class(::GDRGameInputProcessor) {
    static jclassname = "GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;
    globals = null;

    function initFields_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1() {
                ;
                ;
                ;
    }
            

            function jinit_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1_0() {
                ::GDRGameInputProcessor.jinit_GDRGameInputProcessor_0.call(this);
                this.initFields_GD1SpecialAnimationConditionGDNodes_GD1SpecialAnimationConditionGDNodes_Anon_init_3_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1();
                this.gdUtil = ::GDUtil.getInstance_0();
                this.gameGlobals = ::GDGameGlobals.getInstance_0();
                this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
                return this;
            }
            

            function process_2(allbinaryLayerManager, keyAsInteger) {
                this.releasedGameInputProcessor.process_2(allbinaryLayerManager, keyAsInteger);
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].process_0();
            }
            

            function processReleased_2(allbinaryLayerManager, keyAsInteger) {
                this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].processReleased_0();
                this.releasedGameInputProcessor.processReleased_2(allbinaryLayerManager, keyAsInteger);
            }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
