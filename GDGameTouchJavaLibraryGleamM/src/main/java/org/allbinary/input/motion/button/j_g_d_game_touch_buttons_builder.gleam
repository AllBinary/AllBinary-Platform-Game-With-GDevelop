// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameTouchButtonsBuilder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sensor_game_update_processor] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_sensor_game_update_processor, "isAnySensor_0", [])) {
            True -> {
            jr.ret(jr.new("GDGameWithSensorTouchButtonsBuilder", []))
            Nil
        }
            False -> case jr.truth(jr.call(jr.call_static("TouchScreenFactory", "getInstance_0", []), "isMultiTouch_0", [])) {
            True -> {
            jr.ret(jr.new("GDGameMultiTouchButtonsBuilder", []))
            Nil
        }
            False -> {
            jr.ret(jr.new("GDGameMultiTouchButtonsBuilder", []))
            Nil
        }
        }
        }
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameTouchButtonsBuilder",
        "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("getInstance_1", ["SensorGameUpdateProcessor"], True, c1_m1__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

