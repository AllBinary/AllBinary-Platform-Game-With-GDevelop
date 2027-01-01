# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDPrimitiveDrawingAnimationFactory
extends JObject

const jinterfaces_GDPrimitiveDrawingAnimationFactory = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
const jclassname_GDPrimitiveDrawingAnimationFactory = "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory"
var clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory = false
var absolute_pGDPrimitiveDrawingAnimationFactory = false
var filled_pGDPrimitiveDrawingAnimationFactory = false
var outlineSize_pGDPrimitiveDrawingAnimationFactory = 0
var outlineColor_pGDPrimitiveDrawingAnimationFactory = 0
var fillColor_pGDPrimitiveDrawingAnimationFactory = 0

func jfields_GDPrimitiveDrawingAnimationFactory():
    return self

func jinit_GDPrimitiveDrawingAnimationFactory_0():
    self.jinit_GDPrimitiveDrawingAnimationFactory_5(false, true, 1, 0, 0xffffff)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func jinit_GDPrimitiveDrawingAnimationFactory_5(absolute, filled, outlineSize, outlineColor, fillColor):
    self.jinit_GDPrimitiveDrawingAnimationFactory_6(absolute, filled, outlineSize, outlineColor, fillColor, true)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func jinit_GDPrimitiveDrawingAnimationFactory_6(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames):
    super.jinit_JObject_0()
    self.jfields_GDPrimitiveDrawingAnimationFactory()
    self.clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory = clearBetweenFrames
    self.absolute_pGDPrimitiveDrawingAnimationFactory = absolute
    self.filled_pGDPrimitiveDrawingAnimationFactory = filled
    self.outlineSize_pGDPrimitiveDrawingAnimationFactory = Math.max_2(0, outlineSize)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.outlineColor_pGDPrimitiveDrawingAnimationFactory = outlineColor
    self.fillColor_pGDPrimitiveDrawingAnimationFactory = fillColor
    return self

func drawing_0():
    var drawing = GDPrimitiveDrawing.new().jinit_GDPrimitiveDrawing_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    drawing.clearBetweenFrames = self.clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory
    drawing.absolute = self.absolute_pGDPrimitiveDrawingAnimationFactory
    drawing.filled = self.filled_pGDPrimitiveDrawingAnimationFactory
    drawing.outlineSize = self.outlineSize_pGDPrimitiveDrawingAnimationFactory
    drawing.color_2(false, self.outlineColor_pGDPrimitiveDrawingAnimationFactory)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    drawing.color_2(true, self.fillColor_pGDPrimitiveDrawingAnimationFactory)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return drawing

func getInstance_1(instanceId):
    return drawing_0()
func getInstance_1_int(instanceId):
    return getInstance_1(instanceId)

func getInstanceAnimation_1(animationInterface):
    return drawing_0()
func getInstanceAnimation_1_Animation(animationInterface):
    return getInstanceAnimation_1(animationInterface)

func setInitialScale_1(scaleProperties):
    pass
func setInitialScale_1_ScaleProperties(scaleProperties):
    return setInitialScale_1(scaleProperties)

