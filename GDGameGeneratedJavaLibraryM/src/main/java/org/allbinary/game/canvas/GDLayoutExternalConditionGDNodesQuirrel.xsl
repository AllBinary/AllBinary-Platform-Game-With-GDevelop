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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalCondition name=Phase1
::GD0SpecialAnimationExternalConditionGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationExternalConditionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationExternalConditionGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    rectangleCollisionUtil = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    touchScreenFactory = null;
    touchMotionGestureFactory = null;
    gameTickDisplayInfoSingleton = null;
    gameTickTimeDelayHelper = null;
    smallIntegerSingletonFactory = null;
    groupLayerManagerListener = null;
    gameGlobalsFactory = null;
    gdNodes = null;
    gdNodeStatsFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;

    function initFields_GD0SpecialAnimationExternalConditionGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.touchScreenFactory = ::TouchScreenFactory.getInstance_0();
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdNodes = ::GDNodeUtil.getInstance_0().getOrCreateInstance_1(0);
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationExternalConditionGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationExternalConditionGDNodes);
            if (!("GD0SpecialAnimationExternalConditionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationExternalConditionGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationExternalConditionGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationExternalConditionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationExternalConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalConditionGDNodes);
        ::jstatic["GD0SpecialAnimationExternalConditionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationExternalConditionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationExternalConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalConditionGDNodes);
        if ((::GD0SpecialAnimationExternalConditionGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationExternalConditionGDNodes.staticSet_instance(::GD0SpecialAnimationExternalConditionGDNodes().jinit_GD0SpecialAnimationExternalConditionGDNodes_0());
        }
        return ::GD0SpecialAnimationExternalConditionGDNodes.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationExternalConditionGDNodes_0() {
        if (::GD0SpecialAnimationExternalConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalConditionGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationExternalConditionGDNodes();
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

//LayoutExternalCondition name=Title
::GD1SpecialAnimationExternalConditionGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationExternalConditionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationExternalConditionGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    rectangleCollisionUtil = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    touchScreenFactory = null;
    touchMotionGestureFactory = null;
    gameTickDisplayInfoSingleton = null;
    gameTickTimeDelayHelper = null;
    smallIntegerSingletonFactory = null;
    groupLayerManagerListener = null;
    gameGlobalsFactory = null;
    gdNodes = null;
    gdNodeStatsFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;

    function initFields_GD1SpecialAnimationExternalConditionGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.touchScreenFactory = ::TouchScreenFactory.getInstance_0();
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdNodes = ::GDNodeUtil.getInstance_0().getOrCreateInstance_1(1);
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationExternalConditionGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationExternalConditionGDNodes);
            if (!("GD1SpecialAnimationExternalConditionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationExternalConditionGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationExternalConditionGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationExternalConditionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationExternalConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalConditionGDNodes);
        ::jstatic["GD1SpecialAnimationExternalConditionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationExternalConditionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationExternalConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalConditionGDNodes);
        if ((::GD1SpecialAnimationExternalConditionGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationExternalConditionGDNodes.staticSet_instance(::GD1SpecialAnimationExternalConditionGDNodes().jinit_GD1SpecialAnimationExternalConditionGDNodes_0());
        }
        return ::GD1SpecialAnimationExternalConditionGDNodes.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationExternalConditionGDNodes_0() {
        if (::GD1SpecialAnimationExternalConditionGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalConditionGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationExternalConditionGDNodes();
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
