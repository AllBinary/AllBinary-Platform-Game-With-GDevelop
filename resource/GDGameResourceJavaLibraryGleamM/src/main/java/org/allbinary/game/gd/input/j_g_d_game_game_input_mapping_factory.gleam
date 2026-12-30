// Generated Code Do Not Modify
// package org.allbinary.game.gd.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameGameInputMappingFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gameInputMappingArray", jr.new_array("L", 1, [jr.JInt(7)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameGameInputMappingFactory", "SINGLETON", jr.new("GDGameGameInputMappingFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGameGameInputMappingFactory", "SINGLETON")
}

fn c1_m5__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "gameInputMappingArray")
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_game_key_factory = jr.call_static("GameKeyFactory", "getInstance_0", [])
        jr.aset(jr.get_field(this, "gameInputMappingArray"), jr.JInt(0), jr.new("GameInputMapping", [jr.JStr("Fire"), jr.get_field(l_game_key_factory, "KEY_NUM1")]))
        jr.aset(jr.get_field(this, "gameInputMappingArray"), jr.JInt(1), jr.new("GameInputMapping", [jr.JStr("Up"), jr.get_field(l_game_key_factory, "UP")]))
        jr.aset(jr.get_field(this, "gameInputMappingArray"), jr.JInt(2), jr.new("GameInputMapping", [jr.JStr("Left"), jr.get_field(l_game_key_factory, "LEFT")]))
        jr.aset(jr.get_field(this, "gameInputMappingArray"), jr.JInt(3), jr.new("GameInputMapping", [jr.JStr("Right"), jr.get_field(l_game_key_factory, "RIGHT")]))
        jr.aset(jr.get_field(this, "gameInputMappingArray"), jr.JInt(4), jr.new("GameInputMapping", [jr.JStr("Down"), jr.get_field(l_game_key_factory, "DOWN")]))
        jr.aset(jr.get_field(this, "gameInputMappingArray"), jr.JInt(5), jr.new("GameInputMapping", [jr.JStr("Zoom Out"), jr.get_field(l_game_key_factory, "KEY_NUM3")]))
        jr.aset(jr.get_field(this, "gameInputMappingArray"), jr.JInt(6), jr.new("GameInputMapping", [jr.JStr("Zoom In"), jr.get_field(l_game_key_factory, "KEY_NUM0")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameGameInputMappingFactory",
        "org.allbinary.game.gd.input.GDGameGameInputMappingFactory",
        "Object",
        [],
        False,
        [#("gameInputMappingArray", jr.JNull)],
        [#("SINGLETON", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("get_0", [], False, c1_m5__get), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

