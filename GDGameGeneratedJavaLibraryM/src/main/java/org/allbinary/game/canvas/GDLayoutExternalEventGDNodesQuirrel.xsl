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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalEvent name=Phase1
::GD0SpecialAnimationExternalEventGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationExternalEventGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationExternalEventGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD0SpecialAnimationExternalEventGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationExternalEventGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationExternalEventGDNodes);
            if (!("GD0SpecialAnimationExternalEventGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationExternalEventGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationExternalEventGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationExternalEventGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationExternalEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalEventGDNodes);
        ::jstatic["GD0SpecialAnimationExternalEventGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationExternalEventGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationExternalEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalEventGDNodes);
        if ((::GD0SpecialAnimationExternalEventGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationExternalEventGDNodes.staticSet_instance(::GD0SpecialAnimationExternalEventGDNodes().jinit_GD0SpecialAnimationExternalEventGDNodes_0());
        }
        return ::GD0SpecialAnimationExternalEventGDNodes.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationExternalEventGDNodes_0() {
        if (::GD0SpecialAnimationExternalEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalEventGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationExternalEventGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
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

//LayoutExternalEvent name=Title
::GD1SpecialAnimationExternalEventGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationExternalEventGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationExternalEventGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;

    function initFields_GD1SpecialAnimationExternalEventGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationExternalEventGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationExternalEventGDNodes);
            if (!("GD1SpecialAnimationExternalEventGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationExternalEventGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationExternalEventGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationExternalEventGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationExternalEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalEventGDNodes);
        ::jstatic["GD1SpecialAnimationExternalEventGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationExternalEventGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationExternalEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalEventGDNodes);
        if ((::GD1SpecialAnimationExternalEventGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationExternalEventGDNodes.staticSet_instance(::GD1SpecialAnimationExternalEventGDNodes().jinit_GD1SpecialAnimationExternalEventGDNodes_0());
        }
        return ::GD1SpecialAnimationExternalEventGDNodes.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationExternalEventGDNodes_0() {
        if (::GD1SpecialAnimationExternalEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalEventGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationExternalEventGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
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
