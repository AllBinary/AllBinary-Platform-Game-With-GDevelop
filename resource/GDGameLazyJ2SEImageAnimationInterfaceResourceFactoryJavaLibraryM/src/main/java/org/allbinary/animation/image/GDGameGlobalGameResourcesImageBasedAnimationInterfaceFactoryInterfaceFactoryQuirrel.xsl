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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt;- class(::BaseResourceAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    pointFactory = null;
    specialAnimationResources = null;
    scale = 0.0;
    NaN = 0;
    angleIncrement = 0;
    sequenceArray = null;

    function initFields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
        this.pointFactory = ::PointFactory.getInstance_0();
        this.specialAnimationResources = ::GDGlobalSpecialAnimationResources.getInstance_0();
        this.scale = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        this.NaN = 0;
        this.angleIncrement = 1;
        this.sequenceArray = [::jint(-1)];
    }
    

    function jinit_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0() {
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4.call(this, "Game Image Animations", ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0());
        this.initFields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function init_1(level) {
        this.init_2(::ImageCacheFactory.getInstance_0(), level);
    }
    

    function init_2(imageCache, level) {
        if (this.isInitialized_0()) {
            return;
        }
        try {
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_1.call(this, level);
    }
    

    function isLoadingLevel_1(level) {
        if ((level == ::ResourceLoadingLevelFactory.getInstance_0().LOAD_GAME.getLevel_0())) {
            return true;
        } else {
            return ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_1.call(this, level);
        }
    }
    

    function isFeature_0() {
        local features = ::Features.getInstance_0();
        if (((features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) &amp;&amp; features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; !features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
            return true;
        } else {
            return false;
        }
    }
    

    function addRectangles_0() {
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
