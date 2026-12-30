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
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalAction name=Phase1
::GD0SpecialAnimationExternalActionGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationExternalActionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationExternalActionGDNodes"];
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    abeClientInformation = null;

    function initFields_GD0SpecialAnimationExternalActionGDNodes() {
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationExternalActionGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationExternalActionGDNodes);
            if (!("GD0SpecialAnimationExternalActionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationExternalActionGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationExternalActionGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationExternalActionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationExternalActionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalActionGDNodes);
        ::jstatic["GD0SpecialAnimationExternalActionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationExternalActionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationExternalActionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalActionGDNodes);
        if ((::GD0SpecialAnimationExternalActionGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationExternalActionGDNodes.staticSet_instance(::GD0SpecialAnimationExternalActionGDNodes().jinit_GD0SpecialAnimationExternalActionGDNodes_0());
        }
        return ::GD0SpecialAnimationExternalActionGDNodes.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationExternalActionGDNodes_0() {
        if (::GD0SpecialAnimationExternalActionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalActionGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationExternalActionGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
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


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalAction name=Title
::GD1SpecialAnimationExternalActionGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationExternalActionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationExternalActionGDNodes"];
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    abeClientInformation = null;

    function initFields_GD1SpecialAnimationExternalActionGDNodes() {
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationExternalActionGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationExternalActionGDNodes);
            if (!("GD1SpecialAnimationExternalActionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationExternalActionGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationExternalActionGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationExternalActionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationExternalActionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalActionGDNodes);
        ::jstatic["GD1SpecialAnimationExternalActionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationExternalActionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationExternalActionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalActionGDNodes);
        if ((::GD1SpecialAnimationExternalActionGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationExternalActionGDNodes.staticSet_instance(::GD1SpecialAnimationExternalActionGDNodes().jinit_GD1SpecialAnimationExternalActionGDNodes_0());
        }
        return ::GD1SpecialAnimationExternalActionGDNodes.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationExternalActionGDNodes_0() {
        if (::GD1SpecialAnimationExternalActionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalActionGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationExternalActionGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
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


</xsl:text>
</xsl:template>
</xsl:stylesheet>
