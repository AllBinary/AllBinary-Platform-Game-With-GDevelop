-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.gesture.observer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDMotionGestureEventListener

def jfields (this : JV) : JM JV := do
    JR.setField this "initialized" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDMotionGestureEventListener" "NULL_GD_MOTION_GESTURE_EVENT_LISTENER" (<- JR.new "GDMotionGestureEventListener" #[])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    pure JV.null


def m_onMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onScrolledMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDMotionGestureEventListener",
    javaName := "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener",
    super := "Object",
    interfaces := #["BaseMotionGestureEventListener"],
    isInterface := false,
    fields := #[("initialized", (JV.bool false))],
    statics := #[("NULL_GD_MOTION_GESTURE_EVENT_LISTENER", JV.null)],
    methods := #[
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onMotionGestureEvent_1), 
        ("onScrolledMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onScrolledMotionGestureEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDMotionGestureEventListener


