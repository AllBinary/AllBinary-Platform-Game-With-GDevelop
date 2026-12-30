// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD0GameSoundsFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "soundList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD0GameSoundsFactory", "instance", jr.new("GD0GameSoundsFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD0GameSoundsFactory", "instance")
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDLowrandomSound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDLaserretro004Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDBombLaserretro003Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDTwotone2Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDRetroExplosionShort07Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDRetroExplosionShort08Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDRetroExplosionShort10Sound", "getInstance_0", [])])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD0GameSoundsFactory",
        "org.allbinary.media.audio.GD0GameSoundsFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("soundList", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}


