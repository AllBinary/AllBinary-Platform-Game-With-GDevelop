<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDCustomGameLayerFactory
extends GDGameLayerFactory

const jinterfaces_GDCustomGameLayerFactory = " "
const jclassname_GDCustomGameLayerFactory = "org.allbinary.game.layer.GDCustomGameLayerFactory"
var primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory = null
var width_pGDCustomGameLayerFactory = 0
var height_pGDCustomGameLayerFactory = 0

func jfields_GDCustomGameLayerFactory():
    return self

func jinit_GDCustomGameLayerFactory_10(primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory):
    super.jinit_GDGameLayerFactory_10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true)
    self.jfields_GDCustomGameLayerFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory = primitiveDrawingAnimationFactory
    self.width_pGDCustomGameLayerFactory = layerInfo.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.height_pGDCustomGameLayerFactory = layerInfo.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func create_6(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior):
    if (not J.s_startsWith_1(name, gdObject.name)):
        var stringUtil = StringUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(name).append_1(" 0GDObject name: ").append_1(gdObject.name).append_1(" animationInterfaceFactoryInterfaceArray size: ").appendint_1(J.jlen(self.animationInterfaceFactoryInterfaceArray)).append_1(" animationInterfaceFactoryInterfaceArray[0]: ").append_1(stringUtil.toString_1(self.animationInterfaceFactoryInterfaceArray[0]))), self, "create", Exception.new().jinit_Exception_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gdObjectWidth = gdObject.Width_1(null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gdObjectHeight = gdObject.Height_1(null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (((gdObjectWidth != 0) and (gdObjectHeight != 0)) and (((self.width_pGDCustomGameLayerFactory != gdObjectWidth) or (self.height_pGDCustomGameLayerFactory != gdObjectHeight)))):
        self.layerInfo.setWidth_1(gdObjectWidth)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.layerInfo.setHeight_1(gdObjectHeight)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        self.layerInfo.setWidth_1(self.width_pGDCustomGameLayerFactory)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.layerInfo.setHeight_1(self.height_pGDCustomGameLayerFactory)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rectangle = init_3(gdObject, scaleX, scaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gameLayer = GDCustomGameLayer.new().jinit_GDCustomGameLayer_15(layoutIndex, self.primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory.getInstance_1(0), self.gameLayerList, self.gameLayerDestroyedList, self.behaviorList, RemoteInfo.jget_REMOTE_INFO(), self.groupInterface, name, self.animationInterfaceFactoryInterfaceArray, self.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, self.rectangleArrayOfArrays, gdObject, self.animationBehaviorFactory.create_0(), self.resetAnimationBehavior)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if gameLayer.hasCollisionMask_0():
        gameLayer.setCollidableInferface_1(GDCustomMaskCollidableBehavior.new().jinit_GDCustomMaskCollidableBehavior_2(collidableBehavior, true))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        gameLayer.setCollidableInferface_1(GDCustomCollidableBehavior.new().jinit_GDCustomCollidableBehavior_2(collidableBehavior, true))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return gameLayer

func init_3(gdObject, scaleX, scaleY):
    gdObject.updateScale_2(scaleX, scaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rectangle = Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().ZERO_ZERO, J.jd2i((J.jtofloat(J.jtofloat(self.layerInfo.getWidth_0()) * scaleX))), J.jd2i((J.jtofloat(J.jtofloat(self.layerInfo.getHeight_0()) * scaleY))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rectangle

</xsl:text>
</xsl:template></xsl:stylesheet>
