// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameStartCanvas

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "WAIT", jr.as_i(jr.shr(jr.mul(jr.call(jr.call_static("GameSpeed", "getInstance_0", []), "getDelay_0", []), jr.JInt(3)), jr.JInt(1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__initpostpaint(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_inherited(this, "GDGameStartCanvas", "setBasicGameDemoPaintable_1", [jr.new("GDGameMenuPaintable", [jr.new("FormPaintable", [jr.call_inherited(this, "GDGameStartCanvas", "getMenuForm_0", [])])])])
        jr.call_inherited(this, "GDGameStartCanvas", "setSpecialAnimationInterface_1", [jr.call_static("GD0SpecialAnimation", "getInstance_0", [])])
        jr.call_inherited(this, "GDGameStartCanvas", "setDefaultPaintableInterface_1", [jr.call(jr.call_static("ColorFillPaintableFactory", "getInstance_0", []), "getInstance_2", [jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), jr.JBool(False)])])
    jr.JNull
}

fn c1_m4__getnextrandom(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_static("PreLogUtil", "put_3", [jr.JStr("******************Demo Next Random Is Always 1"), this, jr.JStr("getNextRandom")])
    jr.as_i(jr.JInt(1))
}

fn c1_m5__creategamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_random_value] = jargs
    let l_random_value = jr.as_i(l_random_value)
        let l_game_info = jr.new("GameInfo", [jr.get_field(jr.call_static("GameTypeFactory", "getInstance_0", []), "BOT"), jr.get_static("GameMode", "SERVER"), jr.get_field(jr.call_static("PlayerTypesFactory", "getInstance_0", []), "PLAYER_TYPE_ONE"), jr.get_static("GDGameLayerManager", "MAX_LEVEL"), l_random_value])
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
    jr.new("GDGameLayerManager", [jr.get_field(l_basic_color_factory, "NULL_COLOR"), jr.get_field(l_basic_color_factory, "NULL_COLOR"), l_game_info])
}

fn c1_m6__createrunnable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_random_value] = jargs
    let l_random_value = jr.as_i(l_random_value)
    jr.new("GDGameGameCanvas", [jr.get_inherited(this, "GDGameStartCanvas", "abeClientInformation"), jr.get_static("NullCommandListener", "NULL_COMMAND_LISTENER"), jr.call(this, "createGameLayerManager_1", [jr.call(this, "getNextRandom_0", [])])])
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_abe_client_information, l_command_listener] = jargs
        jr.super_init("DemoCanvas", this, [l_abe_client_information, l_command_listener, jr.new("BasicHighScoresFactory", [l_abe_client_information, jr.call_static("GDGameSoftwareInfo", "getInstance_0", [])]), jr.call_static("NullPaintable", "getInstance_0", []), jr.call_static("NullInitUpdatePaintable", "getInstance_0", []), jr.new("GDGameStaticInitializerFactory", []), jr.JBool(False)])
        c1_jfields(this)
        jr.call_inherited(this, "GDGameStartCanvas", "setWait_1", [jr.get_field(this, "WAIT")])
        jr.call_static("GD0SpecialAnimation", "getInstance_2", [this, jr.call_static("AllBinaryGameLayerManager", "getNullInstance_0", [])])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameStartCanvas",
        "org.allbinary.game.canvas.GDGameStartCanvas",
        "DemoCanvas",
        [],
        False,
        [#("WAIT", jr.JInt(0))],
        [],
        [
            jr.Method("initPostPaint_0", [], False, c1_m3__initpostpaint), 
            jr.Method("getNextRandom_0", [], False, c1_m4__getnextrandom), 
            jr.Method("createGameLayerManager_1", ["int"], False, c1_m5__creategamelayermanager), 
            jr.Method("createRunnable_1", ["int"], False, c1_m6__createrunnable), 
            jr.Method("jinit_2", ["AbeClientInformationInterface", "CommandListener"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

