// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDFormInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__oneventraw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code, l_device_id, l_repeated] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_device_id = jr.as_i(l_device_id)
    jr.JNull
}

fn c1_m2__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
    jr.JNull
}

fn c1_m3__onpressgamekeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_event] = jargs
    jr.JNull
}

fn c1_m4__ondowngamekeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_event] = jargs
    jr.JNull
}

fn c1_m5__ondownkeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
    jr.JNull
}

fn c1_m6__ondownkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
    jr.JNull
}

fn c1_m7__onupgamekeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_event] = jargs
    jr.JNull
}

fn c1_m8__onmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_m9__onscrolledmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_m10__keypressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code] = jargs
    let l_key_code = jr.as_i(l_key_code)
    jr.JNull
}

fn c1_m11__keyreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code] = jargs
    let l_key_code = jr.as_i(l_key_code)
    jr.JNull
}

fn c1_m12__keypressedbydevice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code, l_device_id] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_device_id = jr.as_i(l_device_id)
    jr.JNull
}

fn c1_m13__keyreleasedbydevice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code, l_device_id] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_device_id = jr.as_i(l_device_id)
    jr.JNull
}

fn c1_m14__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDFormInput",
        "org.allbinary.game.layer.form.GDFormInput",
        "Object",
        ["KeyInterface", "DownGameKeyEventListenerInterface", "BaseMotionGestureEventListener", "RawKeyEventListener", "DownKeyEventListenerInterface"],
        False,
        [],
        [],
        [
            jr.Method("onEventRaw_3", ["int", "int", "boolean"], False, c1_m1__oneventraw), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m2__onevent), 
            jr.Method("onPressGameKeyEvent_1", ["GameKeyEvent"], False, c1_m3__onpressgamekeyevent), 
            jr.Method("onDownGameKeyEvent_1", ["GameKeyEvent"], False, c1_m4__ondowngamekeyevent), 
            jr.Method("onDownKeyEvent_1", ["GameKeyEvent"], False, c1_m5__ondownkeyevent), 
            jr.Method("onDownKey_1", ["Integer"], False, c1_m6__ondownkey), 
            jr.Method("onUpGameKeyEvent_1", ["GameKeyEvent"], False, c1_m7__onupgamekeyevent), 
            jr.Method("onMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m8__onmotiongestureevent), 
            jr.Method("onScrolledMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m9__onscrolledmotiongestureevent), 
            jr.Method("keyPressed_1", ["int"], False, c1_m10__keypressed), 
            jr.Method("keyReleased_1", ["int"], False, c1_m11__keyreleased), 
            jr.Method("keyPressedByDevice_2", ["int", "int"], False, c1_m12__keypressedbydevice), 
            jr.Method("keyReleasedByDevice_2", ["int", "int"], False, c1_m13__keyreleasedbydevice), 
            jr.Method("reset_0", [], False, c1_m14__reset), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

