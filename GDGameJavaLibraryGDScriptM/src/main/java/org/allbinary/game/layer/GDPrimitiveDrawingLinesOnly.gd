# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDPrimitiveDrawingLinesOnly
extends JAnimation

const jinterfaces_GDPrimitiveDrawingLinesOnly = " "
const jclassname_GDPrimitiveDrawingLinesOnly = "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly"
var logUtil = null
var pointFactory_pGDPrimitiveDrawingLinesOnly = null
var NULL_ALLBINARY_LAYER_pGDPrimitiveDrawingLinesOnly = null
var colorAnimation_pGDPrimitiveDrawingLinesOnly = null
var linePathAnimation_pGDPrimitiveDrawingLinesOnly = null
var pointList_pGDPrimitiveDrawingLinesOnly = null

func jfields_GDPrimitiveDrawingLinesOnly():
    self.logUtil = LogUtil.getInstance_0()
    self.pointFactory_pGDPrimitiveDrawingLinesOnly = PointFactory.getInstance_0()
    self.NULL_ALLBINARY_LAYER_pGDPrimitiveDrawingLinesOnly = AllBinaryLayer.jget_NULL_ALLBINARY_LAYER()
    self.colorAnimation_pGDPrimitiveDrawingLinesOnly = JAnimation.new().jinit_JAnimation_0()
    self.linePathAnimation_pGDPrimitiveDrawingLinesOnly = LinePathAnimation.new().jinit_LinePathAnimation_0()
    self.pointList_pGDPrimitiveDrawingLinesOnly = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDPrimitiveDrawingLinesOnly_0():
    super.jinit_JAnimation_0()
    self.jfields_GDPrimitiveDrawingLinesOnly()
    return self

func nextFrame_0():
    pass

func clear_0():
    self.pointList_pGDPrimitiveDrawingLinesOnly.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func addFillColor_1(basicColor):
    self.colorAnimation_pGDPrimitiveDrawingLinesOnly.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addLineV2_5(x, y, x2, y2, thickness):
    self.pointList_pGDPrimitiveDrawingLinesOnly.add_1(self.pointFactory_pGDPrimitiveDrawingLinesOnly.createXY_2(x, y))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pointList_pGDPrimitiveDrawingLinesOnly.add_1(self.pointFactory_pGDPrimitiveDrawingLinesOnly.createXY_2(x2, y2))
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    self.colorAnimation_pGDPrimitiveDrawingLinesOnly.paintXY_3(graphics, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = self.pointList_pGDPrimitiveDrawingLinesOnly.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var point = null
    var nextPoint = null
    if true:
        var index = 1
        while (index < size):
            point = self.pointList_pGDPrimitiveDrawingLinesOnly.get_1((((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return
            nextPoint = self.pointList_pGDPrimitiveDrawingLinesOnly.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.linePathAnimation_pGDPrimitiveDrawingLinesOnly.paint_4(graphics, point, nextPoint, self.NULL_ALLBINARY_LAYER_pGDPrimitiveDrawingLinesOnly)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = (((int(index + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreedXYZ_4(graphics, x, y, z):
    pass

