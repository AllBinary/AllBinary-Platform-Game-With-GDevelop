# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
class_name GDGameMotionGestureListener
extends JObject

const jinterfaces_GDGameMotionGestureListener = " MotionGestureEventListener "
const jclassname_GDGameMotionGestureListener = "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener"
var logUtil = null
var commonStrings_pGDGameMotionGestureListener = null
var rectangleCollisionUtil_pGDGameMotionGestureListener = null
var gameLayerDraggedList_pGDGameMotionGestureListener = null

func jfields_GDGameMotionGestureListener():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pGDGameMotionGestureListener = CommonStrings.getInstance_0()
    self.rectangleCollisionUtil_pGDGameMotionGestureListener = RectangleCollisionUtil.getInstance_0()
    self.gameLayerDraggedList_pGDGameMotionGestureListener = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDGameMotionGestureListener_0():
    super.jinit_JObject_0()
    self.jfields_GDGameMotionGestureListener()
    self.logUtil.putF_3(self.commonStrings_pGDGameMotionGestureListener.START, self, self.commonStrings_pGDGameMotionGestureListener.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(self.commonStrings_pGDGameMotionGestureListener.NOT_IMPLEMENTED, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onUpMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDownMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onLeftMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onRightMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDiagonalDownRightMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDiagonalDownLeftMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDiagonalUpRightMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDiagonalUpLeftMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onScrolledMotionGestureEvent_1(motionGestureEvent):
    pass

func onPressedMotionGestureEvent_1(ev):
    var abToGBUtil = ABToGBUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
    var point = ev.getCurrentPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = allBinaryGameLayerManager.getSize_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var draggableGameLayer = null
    if true:
        var index = 0
        while (index < size):
            draggableGameLayer = allBinaryGameLayerManager.getLayerAt_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (self.gameLayerDraggedList_pGDGameMotionGestureListener.size_0() == 0):
                if draggableGameLayer.isDraggable:
                    if self.rectangleCollisionUtil_pGDGameMotionGestureListener.isInside_6(draggableGameLayer.getXP_0(), draggableGameLayer.getYP_0(), draggableGameLayer.getX2_0(), draggableGameLayer.getY2_0(), point.getX_0(), point.getY_0()):
                        draggableGameLayer.isDropped = false
                        draggableGameLayer.isDragged = true
                        self.gameLayerDraggedList_pGDGameMotionGestureListener.add_1(draggableGameLayer)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func released_1(ev):
    while true:
        var size = self.gameLayerDraggedList_pGDGameMotionGestureListener.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var draggableGameLayer = null
        if true:
            var index = 0
            while (index < size):
                draggableGameLayer = self.gameLayerDraggedList_pGDGameMotionGestureListener.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                draggableGameLayer.isDragged = false
                draggableGameLayer.isDropped = true
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameLayerDraggedList_pGDGameMotionGestureListener.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.commonStrings_pGDGameMotionGestureListener.EXCEPTION_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(StringUtil.getInstance_0().toString_1(ev.getMotionGesture_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(J.d_toString_0(stringBuffer), self, "release", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onMotionGestureEvent_1(ev):
    while true:
        var motionGestureInput = ev.getMotionGesture_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(motionGestureInput, TouchMotionGestureFactory.getInstance_0().PRESSED):
            onPressedMotionGestureEvent_1(ev)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif J.jsame(motionGestureInput, TouchMotionGestureFactory.getInstance_0().RELEASED):
            released_1(ev)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.commonStrings_pGDGameMotionGestureListener.EXCEPTION_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(StringUtil.getInstance_0().toString_1(ev.getMotionGesture_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(J.d_toString_0(stringBuffer), self, "onMotionGestureEvent", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

