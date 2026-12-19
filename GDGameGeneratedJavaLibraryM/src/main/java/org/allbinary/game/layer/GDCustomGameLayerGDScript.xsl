<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDCustomGameLayer
extends GDGameLayer

const jinterfaces_GDCustomGameLayer = " TopViewCharacterInterface "
const jclassname_GDCustomGameLayer = "org.allbinary.game.layer.GDCustomGameLayer"
var basicGeographicMapUtil_pGDCustomGameLayer = null
var gdBehaviorUtil_pGDCustomGameLayer = null
var gdUtil_pGDCustomGameLayer = null
var gameGlobals_pGDCustomGameLayer = null
var groupCommonFactory_pGDCustomGameLayer = null
var scale_pGDCustomGameLayer = 0.0

func jfields_GDCustomGameLayer():
    self.basicGeographicMapUtil_pGDCustomGameLayer = BasicGeographicMapUtil.getInstance_0()
    self.gdBehaviorUtil_pGDCustomGameLayer = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGDCustomGameLayer = GDUtil.getInstance_0()
    self.gameGlobals_pGDCustomGameLayer = GDGameGlobals.getInstance_0()
    self.groupCommonFactory_pGDCustomGameLayer = GroupCommonFactory.getInstance_0()
    return self

func jinit_GDCustomGameLayer_15(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior):
    super.jinit_GDGameLayer_16(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, VelocityProperties.new().jinit_VelocityProperties_2(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD_0(), gdObject, animationBehavior, resetAnimationBehavior)
    self.jfields_GDCustomGameLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var isThreed = false
    if (features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature_1(openGLFeatureFactory.OPENGL_3D)):
        isThreed = true
    if JThrowable.any_pending and JThrowable.pending != null: return self
</xsl:text><xsl:for-each select="layouts"><xsl:text>    if (layoutIndex == </xsl:text><xsl:value-of select="position()-1"/><xsl:text>):
        handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.scale_pGDCustomGameLayer = GDConfig.getInstance_0().getScaleThreed_1(GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil.getInstance_0().scale)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
</xsl:text></xsl:for-each><xsl:text>    return self

func onMeasure_0():
    var textInterface = (self.initIndexedAnimationInterfaceArrayP[0])
    self.gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(textInterface.getWidth_0()) / self.scale_pGDCustomGameLayer)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gdObject.height = textInterface.getFontHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setWidth_1(self.gdObject.width)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setHeight_1(self.gdObject.height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func upp_0():
    pass

func leftp_0():
    pass

func rightp_0():
    pass

func reset_0():
    pass

func terrainMove_4(geographicMapInterfaceArray, geographicMapCellTypeArray, dx, dy):
    pass

func terrainEvent_5(dx, dy, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition):
    pass

func setValue_1(value):
    (getDimensionalBehavior_0().getAnimationBehavior_0()).setValue_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func Value_0():
    return (getDimensionalBehavior_0().getAnimationBehavior_0()).Value_0()

</xsl:text><xsl:for-each select="layouts"><xsl:if test="position() &gt; 1"><xsl:text>

</xsl:text></xsl:if><xsl:text>func handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_0():
    pass</xsl:text></xsl:for-each><xsl:text></xsl:text>
</xsl:template></xsl:stylesheet>
