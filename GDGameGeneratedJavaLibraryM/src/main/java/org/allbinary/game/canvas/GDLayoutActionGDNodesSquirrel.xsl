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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutAction name=Phase1
class GD0SpecialAnimationActionGDNodes extends ::SpecialAnimation {
    static jclassname = "GD0SpecialAnimationActionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationActionGDNodes"];
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    abeClientInformation = null;

    function initFields_GD0SpecialAnimationActionGDNodes() {
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationActionGDNodes.jclinitstate[0] != 3) {
            jclinit(::GD0SpecialAnimationActionGDNodes);
            if (!("GD0SpecialAnimationActionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationActionGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationActionGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationActionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationActionGDNodes.jclinitstate[0] != 3) jclinit(::GD0SpecialAnimationActionGDNodes);
        ::jstatic["GD0SpecialAnimationActionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        jstaticfields(::GD0SpecialAnimationActionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationActionGDNodes.jclinitstate[0] != 3) jclinit(::GD0SpecialAnimationActionGDNodes);
        if ((::GD0SpecialAnimationActionGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationActionGDNodes.staticSet_instance(::GD0SpecialAnimationActionGDNodes().jinit_GD0SpecialAnimationActionGDNodes_0());
        }
        return ::GD0SpecialAnimationActionGDNodes.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationActionGDNodes_0() {
        if (::GD0SpecialAnimationActionGDNodes.jclinitstate[0] != 3) jclinit(::GD0SpecialAnimationActionGDNodes);
        base.jinit_SpecialAnimation_1(::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationActionGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = jtofloat(1.0);
            local globalImageResources = ::GDGlobalSpecialAnimationImageResources.getInstanceOrCreate_0();
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>");
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17634] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17634");
            }
            { local jix1 = this.gameGlobals.NODE_17634; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_17634 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17699] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17699");
            }
            { local jix1 = this.gameGlobals.NODE_17699; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_17699 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17727] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17727");
            }
            { local jix1 = this.gameGlobals.NODE_17727; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_17727 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17748] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17748");
            }
            { local jix1 = this.gameGlobals.NODE_17748; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_17748 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17778] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17778");
            }
            { local jix1 = this.gameGlobals.NODE_17778; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_17778 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17864] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17864");
            }
            { local jix1 = this.gameGlobals.NODE_17864; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_17864 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17885] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17885");
            }
            { local jix1 = this.gameGlobals.NODE_17885; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_17885 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17915] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17915");
            }
            { local jix1 = this.gameGlobals.NODE_17915; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_17915 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_17933] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("17933");
            }
            { local jix1 = this.gameGlobals.NODE_17933; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_17933 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18027");
            }
            { local jix1 = this.gameGlobals.NODE_18027; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18027 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18045");
            }
            { local jix1 = this.gameGlobals.NODE_18045; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18045 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18067");
            }
            { local jix1 = this.gameGlobals.NODE_18067; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18067 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18085");
            }
            { local jix1 = this.gameGlobals.NODE_18085; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18085 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18107");
            }
            { local jix1 = this.gameGlobals.NODE_18107; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18107 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18132");
            }
            { local jix1 = this.gameGlobals.NODE_18132; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18132 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18150");
            }
            { local jix1 = this.gameGlobals.NODE_18150; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18150 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18168");
            }
            { local jix1 = this.gameGlobals.NODE_18168; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18168 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18264");
            }
            { local jix1 = this.gameGlobals.NODE_18264; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18264 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18282");
            }
            { local jix1 = this.gameGlobals.NODE_18282; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18282 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18324");
            }
            { local jix1 = this.gameGlobals.NODE_18324; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18324 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18338");
            }
            { local jix1 = this.gameGlobals.NODE_18338; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18338 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18350");
            }
            { local jix1 = this.gameGlobals.NODE_18350; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18350 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18362");
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            }
            { local jix1 = this.gameGlobals.NODE_18362; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18362 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18402] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18402");
            }
            { local jix1 = this.gameGlobals.NODE_18402; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18402 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18420] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18420");
            }
            { local jix1 = this.gameGlobals.NODE_18420; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18420 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18438] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18438");
            }
            { local jix1 = this.gameGlobals.NODE_18438; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18438 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18506");
            }
            { local jix1 = this.gameGlobals.NODE_18506; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18506 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18528");
            }
            { local jix1 = this.gameGlobals.NODE_18528; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18528 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18574] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18574");
            }
            { local jix1 = this.gameGlobals.NODE_18574; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18574 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18592] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18592");
            }
            { local jix1 = this.gameGlobals.NODE_18592; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18592 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18660");
            }
            { local jix1 = this.gameGlobals.NODE_18660; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18660 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18682");
            }
            { local jix1 = this.gameGlobals.NODE_18682; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18682 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18716] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18716");
            }
            { local jix1 = this.gameGlobals.NODE_18716; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18716 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18734] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18734");
            }
            { local jix1 = this.gameGlobals.NODE_18734; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18734 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18752] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18752");
            }
            { local jix1 = this.gameGlobals.NODE_18752; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18752 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18842");
            }
            { local jix1 = this.gameGlobals.NODE_18842; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18842 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18860");
            }
            { local jix1 = this.gameGlobals.NODE_18860; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18860 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18895");
            }
            { local jix1 = this.gameGlobals.NODE_18895; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18895 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18909");
            }
            { local jix1 = this.gameGlobals.NODE_18909; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_18909 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("18993");
            }
            { local jix1 = this.gameGlobals.NODE_18993; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_18993 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19011");
            }
            { local jix1 = this.gameGlobals.NODE_19011; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_19011 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19052");
            }
            { local jix1 = this.gameGlobals.NODE_19052; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_19052 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19095");
            }
            { local jix1 = this.gameGlobals.NODE_19095; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19095 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19113");
            }
            { local jix1 = this.gameGlobals.NODE_19113; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_19113 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19190");
            }
            { local jix1 = this.gameGlobals.NODE_19190; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_19190 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19259");
            }
            { local jix1 = this.gameGlobals.NODE_19259; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19259 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19277");
            }
            { local jix1 = this.gameGlobals.NODE_19277; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19277 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19319");
            }
            { local jix1 = this.gameGlobals.NODE_19319; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19319 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19337");
            }
            { local jix1 = this.gameGlobals.NODE_19337; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19337 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19379");
            }
            { local jix1 = this.gameGlobals.NODE_19379; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19379 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19397");
            }
            { local jix1 = this.gameGlobals.NODE_19397; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19397 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19439");
            }
            { local jix1 = this.gameGlobals.NODE_19439; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19439 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19457");
            }
            { local jix1 = this.gameGlobals.NODE_19457; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19457 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19499");
            }
            { local jix1 = this.gameGlobals.NODE_19499; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19499 };
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19517");
            }
            { local jix1 = this.gameGlobals.NODE_19517; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19517 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19578");
            }
            { local jix1 = this.gameGlobals.NODE_19578; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19578 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19592");
            }
            { local jix1 = this.gameGlobals.NODE_19592; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_19592 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19606");
            }
            { local jix1 = this.gameGlobals.NODE_19606; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19606 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19620");
            }
            { local jix1 = this.gameGlobals.NODE_19620; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_19620 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19634");
            }
            { local jix1 = this.gameGlobals.NODE_19634; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_19634 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19699");
            }
            { local jix1 = this.gameGlobals.NODE_19699; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19699 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19833");
            }
            { local jix1 = this.gameGlobals.NODE_19833; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_19833 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19855");
            }
            { local jix1 = this.gameGlobals.NODE_19855; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19855 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("19948");
            }
            { local jix1 = this.gameGlobals.NODE_19948; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_19948 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20010");
            }
            { local jix1 = this.gameGlobals.NODE_20010; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20010 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20072");
            }
            { local jix1 = this.gameGlobals.NODE_20072; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20072 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20094");
            }
            { local jix1 = this.gameGlobals.NODE_20094; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20094 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20168");
            }
            { local jix1 = this.gameGlobals.NODE_20168; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20168 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20182");
            }
            { local jix1 = this.gameGlobals.NODE_20182; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20182 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20196");
            }
            { local jix1 = this.gameGlobals.NODE_20196; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20196 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20232");
            }
            { local jix1 = this.gameGlobals.NODE_20232; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20232 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20282");
            }
            { local jix1 = this.gameGlobals.NODE_20282; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20282 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20296");
            }
            { local jix1 = this.gameGlobals.NODE_20296; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20296 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20328");
            }
            { local jix1 = this.gameGlobals.NODE_20328; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20328 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20378");
            }
            { local jix1 = this.gameGlobals.NODE_20378; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20378 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20392");
            }
            { local jix1 = this.gameGlobals.NODE_20392; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20392 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20406");
            }
            { local jix1 = this.gameGlobals.NODE_20406; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20406 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20437] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20437");
            }
            { local jix1 = this.gameGlobals.NODE_20437; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20437 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20478");
            }
            { local jix1 = this.gameGlobals.NODE_20478; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20478 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20525] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20525");
            }
            { local jix1 = this.gameGlobals.NODE_20525; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20525 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20566");
            }
            { local jix1 = this.gameGlobals.NODE_20566; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20566 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20580");
            }
            { local jix1 = this.gameGlobals.NODE_20580; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20580 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20627");
            }
            { local jix1 = this.gameGlobals.NODE_20627; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20627 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20641");
            }
            { local jix1 = this.gameGlobals.NODE_20641; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20641 };
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20655");
            }
            { local jix1 = this.gameGlobals.NODE_20655; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20655 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20673");
            }
            { local jix1 = this.gameGlobals.NODE_20673; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20673 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20767");
            }
            { local jix1 = this.gameGlobals.NODE_20767; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20767 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20789");
            }
            { local jix1 = this.gameGlobals.NODE_20789; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20789 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20810] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20810");
            }
            { local jix1 = this.gameGlobals.NODE_20810; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20810 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20847");
            }
            { local jix1 = this.gameGlobals.NODE_20847; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20847 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20901");
            }
            { local jix1 = this.gameGlobals.NODE_20901; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_20901 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20915");
            }
            { local jix1 = this.gameGlobals.NODE_20915; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20915 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20929");
            }
            { local jix1 = this.gameGlobals.NODE_20929; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20929 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20947");
            }
            { local jix1 = this.gameGlobals.NODE_20947; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20947 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("20965");
            }
            { local jix1 = this.gameGlobals.NODE_20965; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_20965 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21037");
            }
            { local jix1 = this.gameGlobals.NODE_21037; this.gameGlobals.nodeArray[jix1] = ::GD0Action1GDNodes.getInstance_0().NODE_21037 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>");
            }
            { local jix1 = this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21100");
            }
            { local jix1 = this.gameGlobals.NODE_21100; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_21100 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21224");
            }
            { local jix1 = this.gameGlobals.NODE_21224; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_21224 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21272");
            }
            { local jix1 = this.gameGlobals.NODE_21272; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_21272 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("21290");
            }
            { local jix1 = this.gameGlobals.NODE_21290; this.gameGlobals.nodeArray[jix1] = ::GD0Action0GDNodes.getInstance_0().NODE_21290 };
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

<xsl:template name="fragment5">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutAction name=Title
class GD1SpecialAnimationActionGDNodes extends ::SpecialAnimation {
    static jclassname = "GD1SpecialAnimationActionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationActionGDNodes"];
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    abeClientInformation = null;

    function initFields_GD1SpecialAnimationActionGDNodes() {
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationActionGDNodes.jclinitstate[0] != 3) {
            jclinit(::GD1SpecialAnimationActionGDNodes);
            if (!("GD1SpecialAnimationActionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationActionGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationActionGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationActionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationActionGDNodes.jclinitstate[0] != 3) jclinit(::GD1SpecialAnimationActionGDNodes);
        ::jstatic["GD1SpecialAnimationActionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        jstaticfields(::GD1SpecialAnimationActionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationActionGDNodes.jclinitstate[0] != 3) jclinit(::GD1SpecialAnimationActionGDNodes);
        if ((::GD1SpecialAnimationActionGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationActionGDNodes.staticSet_instance(::GD1SpecialAnimationActionGDNodes().jinit_GD1SpecialAnimationActionGDNodes_0());
        }
        return ::GD1SpecialAnimationActionGDNodes.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationActionGDNodes_0() {
        if (::GD1SpecialAnimationActionGDNodes.jclinitstate[0] != 3) jclinit(::GD1SpecialAnimationActionGDNodes);
        base.jinit_SpecialAnimation_1(::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationActionGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(jtofloat(1.0), jtofloat(1.0), jtofloat(1.0));
            local globalImageResources = ::GDGlobalSpecialAnimationImageResources.getInstanceOrCreate_0();
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22266");
            }
            { local jix1 = this.gameGlobals.NODE_22266; this.gameGlobals.nodeArray[jix1] = ::GD1Action1GDNodes.getInstance_0().NODE_22266 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22284");
            }
            { local jix1 = this.gameGlobals.NODE_22284; this.gameGlobals.nodeArray[jix1] = ::GD1Action0GDNodes.getInstance_0().NODE_22284 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22302");
            }
            { local jix1 = this.gameGlobals.NODE_22302; this.gameGlobals.nodeArray[jix1] = ::GD1Action0GDNodes.getInstance_0().NODE_22302 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22320");
            }
            { local jix1 = this.gameGlobals.NODE_22320; this.gameGlobals.nodeArray[jix1] = ::GD1Action0GDNodes.getInstance_0().NODE_22320 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22338");
            }
            { local jix1 = this.gameGlobals.NODE_22338; this.gameGlobals.nodeArray[jix1] = ::GD1Action1GDNodes.getInstance_0().NODE_22338 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22406");
            }
            { local jix1 = this.gameGlobals.NODE_22406; this.gameGlobals.nodeArray[jix1] = ::GD1Action1GDNodes.getInstance_0().NODE_22406 };
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("22440");
            }
            { local jix1 = this.gameGlobals.NODE_22440; this.gameGlobals.nodeArray[jix1] = ::GD1Action0GDNodes.getInstance_0().NODE_22440 };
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
