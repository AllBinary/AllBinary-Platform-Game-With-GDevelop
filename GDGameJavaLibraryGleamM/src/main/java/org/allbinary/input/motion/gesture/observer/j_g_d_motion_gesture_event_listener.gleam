// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDMotionGestureEventListener

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "initialized", jr.JBool(False))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDMotionGestureEventListener", "NULL_GD_MOTION_GESTURE_EVENT_LISTENER", jr.new("GDMotionGestureEventListener", []))
    jr.JNull
}

fn c1_m3__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
    jr.JNull
}

fn c1_m4__onmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_m5__onscrolledmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDMotionGestureEventListener",
        "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener",
        "Object",
        ["BaseMotionGestureEventListener"],
        False,
        [#("initialized", jr.JBool(False))],
        [#("NULL_GD_MOTION_GESTURE_EVENT_LISTENER", jr.JNull)],
        [
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m3__onevent), 
            jr.Method("onMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m4__onmotiongestureevent), 
            jr.Method("onScrolledMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m5__onscrolledmotiongestureevent), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

