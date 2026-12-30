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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

::GDCustomGameLayer &lt;- class(::GDGameLayer) {
    static jclassname = "GDCustomGameLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " TopViewCharacterInterface ";
    basicGeographicMapUtil = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    groupCommonFactory = null;
    scale = 0.0;

    function initFields_GDCustomGameLayer() {
        this.basicGeographicMapUtil = ::BasicGeographicMapUtil.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.groupCommonFactory = ::GroupCommonFactory.getInstance_0();
        ;
    }
    

    function jinit_GDCustomGameLayer_15(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior) {
        ::GDGameLayer.jinit_GDGameLayer_16.call(this, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, ::VelocityProperties().jinit_VelocityProperties_2(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ::ViewPosition.getInstanceD_0(), gdObject, animationBehavior, resetAnimationBehavior);
        this.initFields_GDCustomGameLayer();
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        local isThreed = false;
        if ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D))) {
            isThreed = true;
        }
        if ((layoutIndex == 0)) {
            this.handleLayout0_0();
            this.scale = ::GDConfig.getInstance_0().getScaleThreed_1(::GD0LayoutUtil.getInstance_0().scale);
        }
        if ((layoutIndex == 1)) {
            this.handleLayout1_0();
            this.scale = ::GDConfig.getInstance_0().getScaleThreed_1(::GD1LayoutUtil.getInstance_0().scale);
        }
        return this;
    }
    

    function onMeasure_0() {
        local textInterface = (this.initIndexedAnimationInterfaceArrayP[0]);
        { let jso1 = this.gdObject; jso1.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(textInterface.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(textInterface.getWidth_0())).tofloat(), this.scale))))) };
        { let jso1 = this.gdObject; jso1.height = textInterface.getFontHeight_0() };
        this.setWidth_1(this.gdObject.width);
        this.setHeight_1(this.gdObject.height);
    }
    

    function upp_0() {
    }
    

    function leftp_0() {
    }
    

    function rightp_0() {
    }
    

    function reset_0() {
    }
    

    function terrainMove_4(geographicMapInterfaceArray, geographicMapCellTypeArray, dx, dy) {
    }
    

    function terrainEvent_5(dx, dy, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
    }
    

    function setValue_1(value) {
        (this.getDimensionalBehavior_0().getAnimationBehavior_0()).setValue_1(value);
    }
    

    function Value_0() {
        return (this.getDimensionalBehavior_0().getAnimationBehavior_0()).Value_0();
    }
    

    function handleLayout0_0() {
    }
    

    function handleLayout1_0() {
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
