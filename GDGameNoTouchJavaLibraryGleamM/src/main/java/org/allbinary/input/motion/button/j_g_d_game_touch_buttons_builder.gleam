// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameTouchButtonsBuilder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameTouchButtonsBuilder", "instance", jr.new("GDGameTouchButtonsBuilder", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sensor_game_update_processor] = jargs
    jr.get_static("GDGameTouchButtonsBuilder", "instance")
}

fn c1_m4__build(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameTouchButtonsBuilder", "commonStrings"), "START"), this, jr.JStr("build")])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseTouchInput", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameTouchButtonsBuilder",
        "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder",
        "BaseTouchInput",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_1", ["SensorGameUpdateProcessor"], True, c1_m3__getinstance), 
            jr.Method("build_0", [], False, c1_m4__build), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

