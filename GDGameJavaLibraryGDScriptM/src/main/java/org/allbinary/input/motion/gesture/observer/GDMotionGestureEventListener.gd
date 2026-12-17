# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
class_name GDMotionGestureEventListener
extends JObject

const jinterfaces_GDMotionGestureEventListener = " BaseMotionGestureEventListener "
const jclassname_GDMotionGestureEventListener = "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener"
var initialized = false
static var NULL_GD_MOTION_GESTURE_EVENT_LISTENER = null
static func jget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER():
    jclinit_GDMotionGestureEventListener()
    return NULL_GD_MOTION_GESTURE_EVENT_LISTENER
static func jset_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(value):
    jclinit_GDMotionGestureEventListener()
    NULL_GD_MOTION_GESTURE_EVENT_LISTENER = value
    return value

static var jclinitstate_GDMotionGestureEventListener = false
static func jclinit_GDMotionGestureEventListener():
    if jclinitstate_GDMotionGestureEventListener:
        return
    jclinitstate_GDMotionGestureEventListener = true
    NULL_GD_MOTION_GESTURE_EVENT_LISTENER = GDMotionGestureEventListener.new().jinit_GDMotionGestureEventListener_0()

func jfields_GDMotionGestureEventListener():
    return self

func jinit_GDMotionGestureEventListener_0():
    jclinit_GDMotionGestureEventListener()
    super.jinit_JObject_0()
    self.jfields_GDMotionGestureEventListener()
    return self

func onEvent_1(eventObject):
    pass

func onMotionGestureEvent_1(motionGestureEvent):
    pass

func onScrolledMotionGestureEvent_1(motionGestureEvent):
    pass

