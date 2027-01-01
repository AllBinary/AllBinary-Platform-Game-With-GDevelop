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
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(self.commonStrings_pGDGameMotionGestureListener.NOT_IMPLEMENTED, self)
    if jexc_pending[0] and JThrowable.pending != null: return
func onEvent_1_AllBinaryEventObject(eventObject):
    return onEvent_1(eventObject)

func onUpMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if jexc_pending[0] and JThrowable.pending != null: return
func onUpMotionGestureEvent_1_MotionGestureEvent(ev):
    return onUpMotionGestureEvent_1(ev)

func onDownMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if jexc_pending[0] and JThrowable.pending != null: return
func onDownMotionGestureEvent_1_MotionGestureEvent(ev):
    return onDownMotionGestureEvent_1(ev)

func onLeftMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if jexc_pending[0] and JThrowable.pending != null: return
func onLeftMotionGestureEvent_1_MotionGestureEvent(ev):
    return onLeftMotionGestureEvent_1(ev)

func onRightMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if jexc_pending[0] and JThrowable.pending != null: return
func onRightMotionGestureEvent_1_MotionGestureEvent(ev):
    return onRightMotionGestureEvent_1(ev)

func onDiagonalDownRightMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if jexc_pending[0] and JThrowable.pending != null: return
func onDiagonalDownRightMotionGestureEvent_1_MotionGestureEvent(ev):
    return onDiagonalDownRightMotionGestureEvent_1(ev)

func onDiagonalDownLeftMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if jexc_pending[0] and JThrowable.pending != null: return
func onDiagonalDownLeftMotionGestureEvent_1_MotionGestureEvent(ev):
    return onDiagonalDownLeftMotionGestureEvent_1(ev)

func onDiagonalUpRightMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if jexc_pending[0] and JThrowable.pending != null: return
func onDiagonalUpRightMotionGestureEvent_1_MotionGestureEvent(ev):
    return onDiagonalUpRightMotionGestureEvent_1(ev)

func onDiagonalUpLeftMotionGestureEvent_1(ev):
    onMotionGestureEvent_1(ev)
    if jexc_pending[0] and JThrowable.pending != null: return
func onDiagonalUpLeftMotionGestureEvent_1_MotionGestureEvent(ev):
    return onDiagonalUpLeftMotionGestureEvent_1(ev)

func onScrolledMotionGestureEvent_1(motionGestureEvent):
    pass
func onScrolledMotionGestureEvent_1_MotionGestureEvent(motionGestureEvent):
    return onScrolledMotionGestureEvent_1(motionGestureEvent)

func onPressedMotionGestureEvent_1(ev):
    var abToGBUtil = ABToGBUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
    var point = ev.getCurrentPoint_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = allBinaryGameLayerManager.getSize_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var draggableGameLayer = null
    if true:
        var index = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                index = J.jint(index + 1)
            if not (((index < size))): break
            if ((not (J.jinstanceof(allBinaryGameLayerManager.getLayerAt_1(index), "CollidableDestroyableDamageableLayer")))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            draggableGameLayer = allBinaryGameLayerManager.getLayerAt_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((self.gameLayerDraggedList_pGDGameMotionGestureListener.size_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
                if draggableGameLayer.isDraggable:
                    var jcN96289 = draggableGameLayer.getXP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN96305 = draggableGameLayer.getYP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN96321 = draggableGameLayer.getX2_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN96337 = draggableGameLayer.getY2_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN96353 = point.getX_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN96369 = point.getY_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if (self.rectangleCollisionUtil_pGDGameMotionGestureListener.isInside_6(jcN96289, jcN96305, jcN96321, jcN96337, jcN96353, jcN96369)) and not (jexc_pending[0] and JThrowable.pending != null):
                        draggableGameLayer.isDropped = false
                        draggableGameLayer.isDragged = true
                        self.gameLayerDraggedList_pGDGameMotionGestureListener.add_1(draggableGameLayer)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    elif jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func onPressedMotionGestureEvent_1_MotionGestureEvent(ev):
    return onPressedMotionGestureEvent_1(ev)

func released_1(ev):
    while true:
        var size = self.gameLayerDraggedList_pGDGameMotionGestureListener.size_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var draggableGameLayer = null
        if true:
            var index = 0
            while ((index < size)):
                var jcN96737 = self.gameLayerDraggedList_pGDGameMotionGestureListener.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: break
                draggableGameLayer = jcN96737
                if jexc_pending[0] and JThrowable.pending != null: break
                draggableGameLayer.isDragged = false
                draggableGameLayer.isDropped = true
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: break
        self.gameLayerDraggedList_pGDGameMotionGestureListener.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        stringBuffer.append_1(self.commonStrings_pGDGameMotionGestureListener.EXCEPTION_LABEL)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN97052 = StringUtil.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN97070 = ev.getMotionGesture_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN97045 = jcN97052.toString_1(jcN97070)
        if jexc_pending[0] and JThrowable.pending != null: return
        stringBuffer.append_1(jcN97045)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN97114 = J.d_toString_0(stringBuffer)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.logUtil.put_4(jcN97114, self, "release", e)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func released_1_MotionGestureEvent(ev):
    return released_1(ev)

func onMotionGestureEvent_1(ev):
    while true:
        var motionGestureInput = ev.getMotionGesture_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        if (J.jsame(motionGestureInput, TouchMotionGestureFactory.getInstance_0().PRESSED)) and not (jexc_pending[0] and JThrowable.pending != null):
            onPressedMotionGestureEvent_1(ev)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        elif (J.jsame(motionGestureInput, TouchMotionGestureFactory.getInstance_0().RELEASED)) and not (jexc_pending[0] and JThrowable.pending != null):
            released_1(ev)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        stringBuffer.append_1(self.commonStrings_pGDGameMotionGestureListener.EXCEPTION_LABEL)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN97559 = StringUtil.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN97577 = ev.getMotionGesture_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN97552 = jcN97559.toString_1(jcN97577)
        if jexc_pending[0] and JThrowable.pending != null: return
        stringBuffer.append_1(jcN97552)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN97621 = J.d_toString_0(stringBuffer)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.logUtil.put_4(jcN97621, self, "onMotionGestureEvent", e)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func onMotionGestureEvent_1_MotionGestureEvent(ev):
    return onMotionGestureEvent_1(ev)

