# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDRectOnlyPrimitiveDrawing
extends JAnimation

const jinterfaces_GDRectOnlyPrimitiveDrawing = " "
const jclassname_GDRectOnlyPrimitiveDrawing = "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing"
var logUtil = null
var rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing = null
var x = 0
var y = 0

func jfields_GDRectOnlyPrimitiveDrawing():
    self.logUtil = LogUtil.getInstance_0()
    self.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing = ARectangleFilledAnimation.new().jinit_ARectangleFilledAnimation_0()
    return self

func jinit_GDRectOnlyPrimitiveDrawing_0():
    super.jinit_JAnimation_0()
    self.jfields_GDRectOnlyPrimitiveDrawing()
    return self

func nextFrame_0():
    pass

func addFillColor_1(basicColor):
    self.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addFillRectangle_4(x, y, x2, y2):
    self.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing.x = x
    self.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing.y = y
    self.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing.setWidth_1((((int(x2 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing.setHeight_1((((int(y2 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    self.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing.paintXY_3(graphics, self.x, self.y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreedXYZ_4(graphics, x, y, z):
    pass

