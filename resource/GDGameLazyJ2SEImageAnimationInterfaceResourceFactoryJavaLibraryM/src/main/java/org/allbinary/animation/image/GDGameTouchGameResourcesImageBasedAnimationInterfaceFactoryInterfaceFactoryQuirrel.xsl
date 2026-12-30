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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt;- class(::BaseResourceAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    pointFactory = null;
    specialAnimationResources = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;
    animationScale = 0;

    function initFields_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
        this.pointFactory = ::PointFactory.getInstance_0();
        this.specialAnimationResources = ::GD0SpecialAnimationResources.getInstance_0();
        this.scale = ::GD0LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = 1.0;
        this.animationScale = 1;
    }
    

    function jinit_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_3(hashtable, rectangleHashtable, rectangleArrayHashtable) {
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4.call(this, "Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable);
        this.initFields_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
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
            local NaN = 0;
            local angleIncrement = 1;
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
        if ((level == 1)) {
            return true;
        }
        return false;
    }
    

    function isFeature_0() {
        local features = ::Features.getInstance_0();
        local graphicsFeatureFactory = ::GraphicsFeatureFactory.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if ((((features.isFeature_1(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature_1(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; features.isDefault_1(openGLFeatureFactory.OPENGL)) &amp;&amp; ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D))))) {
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

<xsl:template name="fragment1">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt;- class(::BaseResourceAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    pointFactory = null;
    specialAnimationResources = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;
    animationScale = 0;

    function initFields_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
        this.pointFactory = ::PointFactory.getInstance_0();
        this.specialAnimationResources = ::GD1SpecialAnimationResources.getInstance_0();
        this.scale = ::GD1LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        this.animationScale = 1;
    }
    

    function jinit_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_3(hashtable, rectangleHashtable, rectangleArrayHashtable) {
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4.call(this, "Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable);
        this.initFields_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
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
            local NaN = 0;
            local angleIncrement = 1;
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
        if ((level == 1)) {
            return true;
        }
        return false;
    }
    

    function isFeature_0() {
        local features = ::Features.getInstance_0();
        local graphicsFeatureFactory = ::GraphicsFeatureFactory.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if ((((features.isFeature_1(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature_1(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; features.isDefault_1(openGLFeatureFactory.OPENGL)) &amp;&amp; ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D))))) {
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
