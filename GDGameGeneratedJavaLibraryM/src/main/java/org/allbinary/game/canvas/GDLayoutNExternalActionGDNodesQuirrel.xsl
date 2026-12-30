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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

//LayoutExternalAction name=Phase1
::GD0ExternalAction0GDNodes &lt;- class(::JObject) {
    static jclassname = "GD0ExternalAction0GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0ExternalAction0GDNodes"];
    stringUtil = null;
    EMPTY_STRING = null;
    nullUtil = null;
    arrayUtil = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    pointFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    abeClientInformation = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;

    function initFields_GD0ExternalAction0GDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
        this.scale = ::GD0LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = 1.0;
    }

    function jinit_GD0ExternalAction0GDNodes_0() {
        if (::GD0ExternalAction0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0ExternalAction0GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0ExternalAction0GDNodes();
        return this;
    }
    function staticGet_instance() {
        if (::GD0ExternalAction0GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0ExternalAction0GDNodes);
            if (!("GD0ExternalAction0GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0ExternalAction0GDNodes.instance"] &lt;- null;
                ::jstatic["GD0ExternalAction0GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0ExternalAction0GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0ExternalAction0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0ExternalAction0GDNodes);
        ::jstatic["GD0ExternalAction0GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0ExternalAction0GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0ExternalAction0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0ExternalAction0GDNodes);
        if ((::GD0ExternalAction0GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0ExternalAction0GDNodes.staticSet_instance(::GD0ExternalAction0GDNodes().jinit_GD0ExternalAction0GDNodes_0());
        }
        return ::GD0ExternalAction0GDNodes.staticGet_instance();
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

//LayoutExternalAction name=Phase1
::GD0ExternalAction1GDNodes &lt;- class(::JObject) {
    static jclassname = "GD0ExternalAction1GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0ExternalAction1GDNodes"];
    stringUtil = null;
    EMPTY_STRING = null;
    nullUtil = null;
    arrayUtil = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    pointFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    abeClientInformation = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;

    function initFields_GD0ExternalAction1GDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
        this.scale = ::GD0LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = 1.0;
    }

    function jinit_GD0ExternalAction1GDNodes_0() {
        if (::GD0ExternalAction1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0ExternalAction1GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0ExternalAction1GDNodes();
        return this;
    }
    function staticGet_instance() {
        if (::GD0ExternalAction1GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0ExternalAction1GDNodes);
            if (!("GD0ExternalAction1GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0ExternalAction1GDNodes.instance"] &lt;- null;
                ::jstatic["GD0ExternalAction1GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0ExternalAction1GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0ExternalAction1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0ExternalAction1GDNodes);
        ::jstatic["GD0ExternalAction1GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0ExternalAction1GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0ExternalAction1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD0ExternalAction1GDNodes);
        if ((::GD0ExternalAction1GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0ExternalAction1GDNodes.staticSet_instance(::GD0ExternalAction1GDNodes().jinit_GD0ExternalAction1GDNodes_0());
        }
        return ::GD0ExternalAction1GDNodes.staticGet_instance();
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

//LayoutExternalAction name=Title
::GD1ExternalAction0GDNodes &lt;- class(::JObject) {
    static jclassname = "GD1ExternalAction0GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1ExternalAction0GDNodes"];
    stringUtil = null;
    EMPTY_STRING = null;
    nullUtil = null;
    arrayUtil = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    pointFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    abeClientInformation = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;

    function initFields_GD1ExternalAction0GDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
        this.scale = ::GD1LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
    }

    function jinit_GD1ExternalAction0GDNodes_0() {
        if (::GD1ExternalAction0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1ExternalAction0GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1ExternalAction0GDNodes();
        return this;
    }
    function staticGet_instance() {
        if (::GD1ExternalAction0GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1ExternalAction0GDNodes);
            if (!("GD1ExternalAction0GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1ExternalAction0GDNodes.instance"] &lt;- null;
                ::jstatic["GD1ExternalAction0GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1ExternalAction0GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1ExternalAction0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1ExternalAction0GDNodes);
        ::jstatic["GD1ExternalAction0GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1ExternalAction0GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1ExternalAction0GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1ExternalAction0GDNodes);
        if ((::GD1ExternalAction0GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1ExternalAction0GDNodes.staticSet_instance(::GD1ExternalAction0GDNodes().jinit_GD1ExternalAction0GDNodes_0());
        }
        return ::GD1ExternalAction0GDNodes.staticGet_instance();
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

//LayoutExternalAction name=Title
::GD1ExternalAction1GDNodes &lt;- class(::JObject) {
    static jclassname = "GD1ExternalAction1GDNodes";
    static jpackage = "org.allbinary.game.canvas.node.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1ExternalAction1GDNodes"];
    stringUtil = null;
    EMPTY_STRING = null;
    nullUtil = null;
    arrayUtil = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    pointFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdObjectsFactory = null;
    imageResources = null;
    resources = null;
    abeClientInformation = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;

    function initFields_GD1ExternalAction1GDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
        this.imageResources = ::GD1SpecialAnimationImageResources.getInstance_0();
        this.resources = ::GD1SpecialAnimationGDResources.getInstance_0();
        this.abeClientInformation = ::GDGameSoftwareInfo.staticGet_TEMP_HACK_CLIENT_INFORMATION();
        this.scale = ::GD1LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
    }

    function jinit_GD1ExternalAction1GDNodes_0() {
        if (::GD1ExternalAction1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1ExternalAction1GDNodes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1ExternalAction1GDNodes();
        return this;
    }
    function staticGet_instance() {
        if (::GD1ExternalAction1GDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1ExternalAction1GDNodes);
            if (!("GD1ExternalAction1GDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1ExternalAction1GDNodes.instance"] &lt;- null;
                ::jstatic["GD1ExternalAction1GDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1ExternalAction1GDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1ExternalAction1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1ExternalAction1GDNodes);
        ::jstatic["GD1ExternalAction1GDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1ExternalAction1GDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1ExternalAction1GDNodes.jclinitstate[0] != 3) ::jclinit(::GD1ExternalAction1GDNodes);
        if ((::GD1ExternalAction1GDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1ExternalAction1GDNodes.staticSet_instance(::GD1ExternalAction1GDNodes().jinit_GD1ExternalAction1GDNodes_0());
        }
        return ::GD1ExternalAction1GDNodes.staticGet_instance();
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
