// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDItemAnimationBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gameKeyFactory", jr.call_static("GameKeyFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__select(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key, l_key_code] = jargs
    let l_key_code = jr.as_i(l_key_code)
    jr.as_i(jr.JInt(0))
}

fn c1_m4__onmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_m5__keypressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code] = jargs
    let l_key_code = jr.as_i(l_key_code)
    jr.JNull
}

fn c1_m6__isfocusable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m7__setfocus(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_has_focus] = jargs
        jr.set_field(this, "hasFocus", l_has_focus)
    jr.JNull
}

fn c1_m8__hasfocus(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "hasFocus")
}

fn c1_m9__traverse(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_code, l_top, l_bottom, l_action] = jargs
    let l_game_key_code = jr.as_i(l_game_key_code)
    let l_top = jr.as_i(l_top)
    let l_bottom = jr.as_i(l_bottom)
    jr.as_i(jr.JInt(0))
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDAnimationBehaviorBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDItemAnimationBehavior",
        "org.allbinary.game.layer.form.GDItemAnimationBehavior",
        "GDAnimationBehaviorBase",
        [],
        False,
        [#("gameKeyFactory", jr.JNull), #("hasFocus", jr.JBool(False))],
        [],
        [
            jr.Method("select_2", ["GameKey", "int"], False, c1_m3__select), 
            jr.Method("onMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m4__onmotiongestureevent), 
            jr.Method("keyPressed_1", ["int"], False, c1_m5__keypressed), 
            jr.Method("isFocusable_0", [], False, c1_m6__isfocusable), 
            jr.Method("setFocus_1", ["boolean"], False, c1_m7__setfocus), 
            jr.Method("hasFocus_0", [], False, c1_m8__hasfocus), 
            jr.Method("traverse_4", ["int", "int", "int", "boolean"], False, c1_m9__traverse), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

