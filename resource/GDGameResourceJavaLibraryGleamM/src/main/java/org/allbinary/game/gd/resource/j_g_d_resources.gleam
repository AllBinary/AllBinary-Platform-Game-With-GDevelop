// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "BLANK", jr.JStr("blank.png"))
    jr.set_field(this, "BASE", jr.JStr("base.png"))
    jr.set_field(this, "LEFT", jr.JStr("left.png"))
    jr.set_field(this, "RIGHT", jr.JStr("right.png"))
    jr.set_field(this, "FIRE", jr.JStr("fire.png"))
    jr.set_field(this, "BG_2", jr.JStr("bg_2.png"))
    jr.set_field(this, "SPACESTATION_002", jr.JStr("spacestation_002.png"))
    jr.set_field(this, "BALACTIC_BACKGROUND_H_01_VH", jr.JStr("balactic_background_h_01_vh.png"))
    jr.set_field(this, "PLAYER_18_25_SPACE_SHIPS_46", jr.JStr("player_18_25_space_ships_46.png"))
    jr.set_field(this, "LASER", jr.JStr("laser.png"))
    jr.set_field(this, "BOMB", jr.JStr("bomb.png"))
    jr.set_field(this, "A18_25_SPACE_SHIPS_05", jr.JStr("a18_25_space_ships_05.png"))
    jr.set_field(this, "A18_25_SPACE_SHIPS_29", jr.JStr("a18_25_space_ships_29.png"))
    jr.set_field(this, "A18_25_SPACE_SHIPS_44", jr.JStr("a18_25_space_ships_44.png"))
    jr.set_field(this, "resourceStringArray", jr.array_of("L", [jr.get_field(this, "BLANK"), jr.get_field(this, "BASE"), jr.get_field(this, "LEFT"), jr.get_field(this, "RIGHT"), jr.get_field(this, "FIRE"), jr.get_field(this, "BG_2"), jr.get_field(this, "SPACESTATION_002"), jr.get_field(this, "BALACTIC_BACKGROUND_H_01_VH"), jr.get_field(this, "PLAYER_18_25_SPACE_SHIPS_46"), jr.get_field(this, "LASER"), jr.get_field(this, "BOMB"), jr.get_field(this, "A18_25_SPACE_SHIPS_05"), jr.get_field(this, "A18_25_SPACE_SHIPS_29"), jr.get_field(this, "A18_25_SPACE_SHIPS_44")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDResources", "instance", jr.new("GDResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDResources", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDResources",
        "org.allbinary.game.gd.resource.GDResources",
        "Object",
        [],
        False,
        [#("currentLayoutRequiredTotal", jr.JInt(0)), #("BLANK", jr.JNull), #("BASE", jr.JNull), #("LEFT", jr.JNull), #("RIGHT", jr.JNull), #("FIRE", jr.JNull), #("BG_2", jr.JNull), #("SPACESTATION_002", jr.JNull), #("BALACTIC_BACKGROUND_H_01_VH", jr.JNull), #("PLAYER_18_25_SPACE_SHIPS_46", jr.JNull), #("LASER", jr.JNull), #("BOMB", jr.JNull), #("A18_25_SPACE_SHIPS_05", jr.JNull), #("A18_25_SPACE_SHIPS_29", jr.JNull), #("A18_25_SPACE_SHIPS_44", jr.JNull), #("resourceStringArray", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}


