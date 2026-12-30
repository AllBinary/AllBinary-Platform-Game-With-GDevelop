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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalOtherEvent name=Phase1
::GD0SpecialAnimationExternalOtherEventGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationExternalOtherEventGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationExternalOtherEventGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    objectStrings = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;

    function initFields_GD0SpecialAnimationExternalOtherEventGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.objectStrings = ::GDObjectStrings.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationExternalOtherEventGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationExternalOtherEventGDNodes);
            if (!("GD0SpecialAnimationExternalOtherEventGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationExternalOtherEventGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationExternalOtherEventGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationExternalOtherEventGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationExternalOtherEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalOtherEventGDNodes);
        ::jstatic["GD0SpecialAnimationExternalOtherEventGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationExternalOtherEventGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationExternalOtherEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalOtherEventGDNodes);
        if ((::GD0SpecialAnimationExternalOtherEventGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationExternalOtherEventGDNodes.staticSet_instance(::GD0SpecialAnimationExternalOtherEventGDNodes().jinit_GD0SpecialAnimationExternalOtherEventGDNodes_0());
        }
        return ::GD0SpecialAnimationExternalOtherEventGDNodes.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationExternalOtherEventGDNodes_0() {
        if (::GD0SpecialAnimationExternalOtherEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalOtherEventGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationExternalOtherEventGDNodes();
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

//LayoutExternalOtherEvent name=Title
::GD1SpecialAnimationExternalOtherEventGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationExternalOtherEventGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationExternalOtherEventGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    objectStrings = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;

    function initFields_GD1SpecialAnimationExternalOtherEventGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.objectStrings = ::GDObjectStrings.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationExternalOtherEventGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationExternalOtherEventGDNodes);
            if (!("GD1SpecialAnimationExternalOtherEventGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationExternalOtherEventGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationExternalOtherEventGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationExternalOtherEventGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationExternalOtherEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalOtherEventGDNodes);
        ::jstatic["GD1SpecialAnimationExternalOtherEventGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationExternalOtherEventGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationExternalOtherEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalOtherEventGDNodes);
        if ((::GD1SpecialAnimationExternalOtherEventGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationExternalOtherEventGDNodes.staticSet_instance(::GD1SpecialAnimationExternalOtherEventGDNodes().jinit_GD1SpecialAnimationExternalOtherEventGDNodes_0());
        }
        return ::GD1SpecialAnimationExternalOtherEventGDNodes.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationExternalOtherEventGDNodes_0() {
        if (::GD1SpecialAnimationExternalOtherEventGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalOtherEventGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationExternalOtherEventGDNodes();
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
