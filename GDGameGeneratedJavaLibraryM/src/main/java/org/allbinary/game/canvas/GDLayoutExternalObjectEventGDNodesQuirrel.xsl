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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalObject name=Phase1
::GD0SpecialAnimationExternalObjectEventGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationExternalObjectEventGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationExternalObjectEventGDNodes"];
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

    function initFields_GD0SpecialAnimationExternalObjectEventGDNodes() {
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
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationExternalObjectEventGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationExternalObjectEventGDNodes);
            if (!("GD0SpecialAnimationExternalObjectEventGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationExternalObjectEventGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationExternalObjectEventGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationExternalObjectEventGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationExternalObjectEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalObjectEventGDNodes);
        ::jstatic["GD0SpecialAnimationExternalObjectEventGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationExternalObjectEventGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationExternalObjectEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalObjectEventGDNodes);
        if ((::GD0SpecialAnimationExternalObjectEventGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationExternalObjectEventGDNodes.staticSet_instance(::GD0SpecialAnimationExternalObjectEventGDNodes().jinit_GD0SpecialAnimationExternalObjectEventGDNodes_0());
        }
        return ::GD0SpecialAnimationExternalObjectEventGDNodes.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationExternalObjectEventGDNodes_0() {
        if (::GD0SpecialAnimationExternalObjectEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalObjectEventGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationExternalObjectEventGDNodes();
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

//LayoutExternalObject name=Title
::GD1SpecialAnimationExternalObjectEventGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationExternalObjectEventGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationExternalObjectEventGDNodes"];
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

    function initFields_GD1SpecialAnimationExternalObjectEventGDNodes() {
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
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationExternalObjectEventGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationExternalObjectEventGDNodes);
            if (!("GD1SpecialAnimationExternalObjectEventGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationExternalObjectEventGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationExternalObjectEventGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationExternalObjectEventGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationExternalObjectEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalObjectEventGDNodes);
        ::jstatic["GD1SpecialAnimationExternalObjectEventGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationExternalObjectEventGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationExternalObjectEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalObjectEventGDNodes);
        if ((::GD1SpecialAnimationExternalObjectEventGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationExternalObjectEventGDNodes.staticSet_instance(::GD1SpecialAnimationExternalObjectEventGDNodes().jinit_GD1SpecialAnimationExternalObjectEventGDNodes_0());
        }
        return ::GD1SpecialAnimationExternalObjectEventGDNodes.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationExternalObjectEventGDNodes_0() {
        if (::GD1SpecialAnimationExternalObjectEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalObjectEventGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationExternalObjectEventGDNodes();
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
