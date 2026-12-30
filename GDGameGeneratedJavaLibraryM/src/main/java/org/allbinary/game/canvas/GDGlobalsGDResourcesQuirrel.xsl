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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GDGlobalsGDResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GDGlobalsGDResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGlobalsGDResources"];
    basicColorUtil = null;
    pointFactory = null;
    smallBasicColorCacheFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    specialAnimationResources = null;
    animationInterfaceFactoryInterfaceFactory = null;

    function initFields_GDGlobalsGDResources() {
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.specialAnimationResources = ::GDGlobalSpecialAnimationResources.getInstance_0();
        this.animationInterfaceFactoryInterfaceFactory = ::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0();
    }
    function staticGet_instance() {
        if (::GDGlobalsGDResources.jclinitstate[0] != 3) {
            ::jclinit(::GDGlobalsGDResources);
            if (!("GDGlobalsGDResources.instance" in ::jstatic)) {
                ::jstatic["GDGlobalsGDResources.instance"] &lt;- null;
                ::jstatic["GDGlobalsGDResources.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GDGlobalsGDResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGlobalsGDResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalsGDResources);
        ::jstatic["GDGlobalsGDResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGlobalsGDResources, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GDGlobalsGDResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalsGDResources);
        if ((::GDGlobalsGDResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GDGlobalsGDResources.staticSet_instance(::GDGlobalsGDResources().jinit_GDGlobalsGDResources_0());
        }
        return ::GDGlobalsGDResources.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GDGlobalsGDResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalsGDResources);
        return ::GDGlobalsGDResources.staticGet_instance();
    }
    

    function jinit_GDGlobalsGDResources_0() {
        if (::GDGlobalsGDResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalsGDResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GDGlobalsGDResources();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        local isThreed = false;
        if ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D))) {
            isThreed = true;
        }
        this.animationInterfaceFactoryInterfaceFactory.init_1(::jint(-1));
        local scale = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        local colorAsInt = 0;
        local basicColor = null;
        local size = 0;
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
