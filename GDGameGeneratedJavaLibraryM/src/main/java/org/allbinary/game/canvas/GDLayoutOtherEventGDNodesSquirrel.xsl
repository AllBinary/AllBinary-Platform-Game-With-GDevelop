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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutOtherEvent name=Phase1
class GD0SpecialAnimationOtherEventGDNodes extends ::SpecialAnimation {
    static jclassname = "GD0SpecialAnimationOtherEventGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationOtherEventGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    objectStrings = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;

    function initFields_GD0SpecialAnimationOtherEventGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.objectStrings = ::GDObjectStrings.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationOtherEventGDNodes.jclinitstate[0] != 3) {
            jclinit(::GD0SpecialAnimationOtherEventGDNodes);
            if (!("GD0SpecialAnimationOtherEventGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationOtherEventGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationOtherEventGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationOtherEventGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationOtherEventGDNodes.jclinitstate[0] != 3) jclinit(::GD0SpecialAnimationOtherEventGDNodes);
        ::jstatic["GD0SpecialAnimationOtherEventGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        jstaticfields(::GD0SpecialAnimationOtherEventGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationOtherEventGDNodes.jclinitstate[0] != 3) jclinit(::GD0SpecialAnimationOtherEventGDNodes);
        if ((::GD0SpecialAnimationOtherEventGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationOtherEventGDNodes.staticSet_instance(::GD0SpecialAnimationOtherEventGDNodes().jinit_GD0SpecialAnimationOtherEventGDNodes_0());
        }
        return ::GD0SpecialAnimationOtherEventGDNodes.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationOtherEventGDNodes_0() {
        if (::GD0SpecialAnimationOtherEventGDNodes.jclinitstate[0] != 3) jclinit(::GD0SpecialAnimationOtherEventGDNodes);
        base.jinit_SpecialAnimation_1(::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationOtherEventGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = jtofloat(1.0);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17688");
            }
            { local jix1 = this.gameGlobals.NODE_17688; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_17688 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17722] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17722");
            }
            { local jix1 = this.gameGlobals.NODE_17722; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_17722 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17773] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17773");
            }
            { local jix1 = this.gameGlobals.NODE_17773; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_17773 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17831");
            }
            { local jix1 = this.gameGlobals.NODE_17831; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_17831 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17859");
            }
            { local jix1 = this.gameGlobals.NODE_17859; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_17859 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17910");
            }
            { local jix1 = this.gameGlobals.NODE_17910; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_17910 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17956");
            }
            { local jix1 = this.gameGlobals.NODE_17956; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_17956 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17979");
            }
            { local jix1 = this.gameGlobals.NODE_17979; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_17979 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18127");
            }
            { local jix1 = this.gameGlobals.NODE_18127; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_18127 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18188] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18188");
            }
            { local jix1 = this.gameGlobals.NODE_18188; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_18188 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18241] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18241");
            }
            { local jix1 = this.gameGlobals.NODE_18241; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18241 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18301] != null)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                throw ::RuntimeException().jinit_RuntimeException_1("18301");
            }
            { local jix1 = this.gameGlobals.NODE_18301; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18301 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18375] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18375");
            }
            { local jix1 = this.gameGlobals.NODE_18375; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_18375 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18397");
            }
            { local jix1 = this.gameGlobals.NODE_18397; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_18397 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18456] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18456");
            }
            { local jix1 = this.gameGlobals.NODE_18456; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_18456 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18551");
            }
            { local jix1 = this.gameGlobals.NODE_18551; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18551 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18610] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18610");
            }
            { local jix1 = this.gameGlobals.NODE_18610; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18610 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18701] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18701");
            }
            { local jix1 = this.gameGlobals.NODE_18701; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18701 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18711");
            }
            { local jix1 = this.gameGlobals.NODE_18711; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18711 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18770] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18770");
            }
            { local jix1 = this.gameGlobals.NODE_18770; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18770 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18890");
            }
            { local jix1 = this.gameGlobals.NODE_18890; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18890 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18965");
            }
            { local jix1 = this.gameGlobals.NODE_18965; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_18965 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18970] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18970");
            }
            { local jix1 = this.gameGlobals.NODE_18970; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_18970 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19029");
            }
            { local jix1 = this.gameGlobals.NODE_19029; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19029 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19072] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19072");
            }
            { local jix1 = this.gameGlobals.NODE_19072; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_19072 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19166");
            }
            { local jix1 = this.gameGlobals.NODE_19166; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19166 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19236] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19236");
            }
            { local jix1 = this.gameGlobals.NODE_19236; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19236 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19296] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19296");
            }
            { local jix1 = this.gameGlobals.NODE_19296; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19296 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19356] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19356");
            }
            { local jix1 = this.gameGlobals.NODE_19356; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19356 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19416] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19416");
            }
            { local jix1 = this.gameGlobals.NODE_19416; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19416 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19476] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19476");
            }
            { local jix1 = this.gameGlobals.NODE_19476; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19476 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19559] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19559");
            }
            { local jix1 = this.gameGlobals.NODE_19559; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19559 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19652");
            }
            { local jix1 = this.gameGlobals.NODE_19652; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_19652 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19676");
            }
            { local jix1 = this.gameGlobals.NODE_19676; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19676 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19719");
            }
            { local jix1 = this.gameGlobals.NODE_19719; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19719 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19743");
            }
            { local jix1 = this.gameGlobals.NODE_19743; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_19743 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19786");
            }
            { local jix1 = this.gameGlobals.NODE_19786; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19786 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19810");
            }
            { local jix1 = this.gameGlobals.NODE_19810; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_19810 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19883] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19883");
            }
            { local jix1 = this.gameGlobals.NODE_19883; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_19883 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19906] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19906");
            }
            { local jix1 = this.gameGlobals.NODE_19906; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19906 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19925");
            }
            { local jix1 = this.gameGlobals.NODE_19925; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19925 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19968] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19968");
            }
            { local jix1 = this.gameGlobals.NODE_19968; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19968 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19987");
            }
            { local jix1 = this.gameGlobals.NODE_19987; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_19987 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20030] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20030");
            }
            { local jix1 = this.gameGlobals.NODE_20030; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20030 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049] != null)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                throw ::RuntimeException().jinit_RuntimeException_1("20049");
            }
            { local jix1 = this.gameGlobals.NODE_20049; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_20049 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20121] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20121");
            }
            { local jix1 = this.gameGlobals.NODE_20121; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20121 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20144] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20144");
            }
            { local jix1 = this.gameGlobals.NODE_20144; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20144 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20258] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20258");
            }
            { local jix1 = this.gameGlobals.NODE_20258; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_20258 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20354] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20354");
            }
            { local jix1 = this.gameGlobals.NODE_20354; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20354 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20432] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20432");
            }
            { local jix1 = this.gameGlobals.NODE_20432; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20432 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20455] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20455");
            }
            { local jix1 = this.gameGlobals.NODE_20455; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_20455 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20497] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20497");
            }
            { local jix1 = this.gameGlobals.NODE_20497; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_20497 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20520] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20520");
            }
            { local jix1 = this.gameGlobals.NODE_20520; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20520 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20543] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20543");
            }
            { local jix1 = this.gameGlobals.NODE_20543; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20543 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20603] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20603");
            }
            { local jix1 = this.gameGlobals.NODE_20603; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20603 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20699] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20699");
            }
            { local jix1 = this.gameGlobals.NODE_20699; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_20699 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20722] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20722");
            }
            { local jix1 = this.gameGlobals.NODE_20722; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20722 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20744");
            }
            { local jix1 = this.gameGlobals.NODE_20744; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20744 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20805] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20805");
            }
            { local jix1 = this.gameGlobals.NODE_20805; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_20805 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20828] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20828");
            }
            { local jix1 = this.gameGlobals.NODE_20828; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_20828 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20877] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20877");
            }
            { local jix1 = this.gameGlobals.NODE_20877; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_20877 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20991] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20991");
            }
            { local jix1 = this.gameGlobals.NODE_20991; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_20991 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21014] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21014");
            }
            { local jix1 = this.gameGlobals.NODE_21014; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_21014 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21072] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21072");
            }
            { local jix1 = this.gameGlobals.NODE_21072; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_21072 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21095] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21095");
            }
            { local jix1 = this.gameGlobals.NODE_21095; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_21095 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21172] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21172");
            }
            { local jix1 = this.gameGlobals.NODE_21172; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_21172 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21241] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21241");
            }
            { local jix1 = this.gameGlobals.NODE_21241; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn0GDNodes.getInstance_0().NODE_21241 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21267] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21267");
            }
            { local jix1 = this.gameGlobals.NODE_21267; this.gameGlobals.nodeArray[jix1] = ::GD0BuiltIn1GDNodes.getInstance_0().NODE_21267 };
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0) {
            jcaught0 = jcatch(jcaught0);
            if (jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutOtherEvent name=Title
class GD1SpecialAnimationOtherEventGDNodes extends ::SpecialAnimation {
    static jclassname = "GD1SpecialAnimationOtherEventGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationOtherEventGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    objectStrings = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;

    function initFields_GD1SpecialAnimationOtherEventGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.objectStrings = ::GDObjectStrings.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationOtherEventGDNodes.jclinitstate[0] != 3) {
            jclinit(::GD1SpecialAnimationOtherEventGDNodes);
            if (!("GD1SpecialAnimationOtherEventGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationOtherEventGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationOtherEventGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationOtherEventGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationOtherEventGDNodes.jclinitstate[0] != 3) jclinit(::GD1SpecialAnimationOtherEventGDNodes);
        ::jstatic["GD1SpecialAnimationOtherEventGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        jstaticfields(::GD1SpecialAnimationOtherEventGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationOtherEventGDNodes.jclinitstate[0] != 3) jclinit(::GD1SpecialAnimationOtherEventGDNodes);
        if ((::GD1SpecialAnimationOtherEventGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationOtherEventGDNodes.staticSet_instance(::GD1SpecialAnimationOtherEventGDNodes().jinit_GD1SpecialAnimationOtherEventGDNodes_0());
        }
        return ::GD1SpecialAnimationOtherEventGDNodes.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationOtherEventGDNodes_0() {
        if (::GD1SpecialAnimationOtherEventGDNodes.jclinitstate[0] != 3) jclinit(::GD1SpecialAnimationOtherEventGDNodes);
        base.jinit_SpecialAnimation_1(::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationOtherEventGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(jtofloat(1.0), jtofloat(1.0), jtofloat(1.0));
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22250] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22250");
            }
            { local jix1 = this.gameGlobals.NODE_22250; this.gameGlobals.nodeArray[jix1] = ::GD1BuiltIn0GDNodes.getInstance_0().NODE_22250 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22387] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22387");
            }
            { local jix1 = this.gameGlobals.NODE_22387; this.gameGlobals.nodeArray[jix1] = ::GD1BuiltIn1GDNodes.getInstance_0().NODE_22387 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22424] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22424");
            }
            { local jix1 = this.gameGlobals.NODE_22424; this.gameGlobals.nodeArray[jix1] = ::GD1BuiltIn0GDNodes.getInstance_0().NODE_22424 };
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0) {
            jcaught0 = jcatch(jcaught0);
            if (jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
