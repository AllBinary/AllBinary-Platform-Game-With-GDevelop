# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDPrimitiveDrawing
extends JAnimation

const jinterfaces_GDPrimitiveDrawing = " "
const jclassname_GDPrimitiveDrawing = "org.allbinary.game.layer.GDPrimitiveDrawing"
var logUtil = null
var animationListArray = null
var circularIndexUtil_pGDPrimitiveDrawing = null
var colorAnimationInUseList = null
var colorAnimationCacheList = null
var aRetangleFilledAnimationInUseList = null
var aRetangleFilledAnimationCacheList = null
var animationList = null

func jfields_GDPrimitiveDrawing():
    self.logUtil = LogUtil.getInstance_0()
    self.animationListArray = [BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0()]
    self.circularIndexUtil_pGDPrimitiveDrawing = CircularIndexUtil.createInstance_1(J.jlen(self.animationListArray))
    self.colorAnimationInUseList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.colorAnimationCacheList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.aRetangleFilledAnimationInUseList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.aRetangleFilledAnimationCacheList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.animationList = self.animationListArray[(((int(J.jlen(self.animationListArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    return self

func jinit_GDPrimitiveDrawing_0():
    super.jinit_JAnimation_0()
    self.jfields_GDPrimitiveDrawing()
    return self

func nextFrame_0():
    self.animationList = self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.circularIndexUtil_pGDPrimitiveDrawing.next_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()].clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAnimationCacheList.addAllList_1(self.colorAnimationInUseList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAnimationInUseList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aRetangleFilledAnimationCacheList.addAllList_1(self.aRetangleFilledAnimationInUseList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aRetangleFilledAnimationInUseList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func addFillColor_1(basicColor):
    if (self.colorAnimationCacheList.size_0() == 0):
        var colorAnimation = JAnimation.new().jinit_JAnimation_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        colorAnimation.setBasicColorP_1(basicColor)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()].add_1(colorAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.colorAnimationInUseList.add_1(colorAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var colorAnimation = self.colorAnimationCacheList.removeAt_1((((int(self.colorAnimationCacheList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        colorAnimation.setBasicColorP_1(basicColor)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()].add_1(colorAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.colorAnimationInUseList.add_1(colorAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addFillRectangle_4(x, y, x2, y2):
    if (self.aRetangleFilledAnimationCacheList.size_0() == 0):
        var rectangleFilledAnimation = ARectangleFilledAnimation.new().jinit_ARectangleFilledAnimation_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        rectangleFilledAnimation.x = x
        rectangleFilledAnimation.y = y
        rectangleFilledAnimation.setWidth_1((((int(x2 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        rectangleFilledAnimation.setHeight_1((((int(y2 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()].add_1(rectangleFilledAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.aRetangleFilledAnimationInUseList.add_1(rectangleFilledAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var rectangleFilledAnimation = self.aRetangleFilledAnimationCacheList.removeAt_1((((int(self.aRetangleFilledAnimationCacheList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        rectangleFilledAnimation.x = x
        rectangleFilledAnimation.y = y
        rectangleFilledAnimation.setWidth_1((((int(x2 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        rectangleFilledAnimation.setHeight_1((((int(y2 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()].add_1(rectangleFilledAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.aRetangleFilledAnimationInUseList.add_1(rectangleFilledAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    var animationList = self.animationList
    var size = animationList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            (animationList.get_1(index)).paintXY_3(graphics, x, y)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreedXYZ_4(graphics, x, y, z):
    var animationList = self.animationList
    var size = animationList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var animation = null
    if true:
        var index = 0
        while (index < size):
            animation = animationList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            animation.paintThreedXYZ_4(graphics, x, y, z)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

