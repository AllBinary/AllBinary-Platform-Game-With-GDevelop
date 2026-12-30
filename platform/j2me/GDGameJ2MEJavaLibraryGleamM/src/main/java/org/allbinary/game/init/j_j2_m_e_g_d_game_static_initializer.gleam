// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class J2MEGDGameStaticInitializer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__initkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_portion] = jargs
    let l_portion = jr.as_i(l_portion)
        jr.call_super("GDGameStaticInitializer", this, "initKey_1", [l_portion])
    jr.JNull
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_abe_client_information, l_command_listener, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            jr.call_super("GDGameStaticInitializer", this, "init_3", [l_abe_client_information, l_command_listener, l_level])
            case jr.truth(jr.call(this, "isPlatformGameInitialized_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(this, "setPlatformGameInitialized_1", [jr.JBool(True)])
            jr.call(jr.call_static("ProgressCanvasFactory", "getInstance_0", []), "addNormalPortion_2", [jr.JInt(50), jr.JStr("Game Options")])
            jr.call(jr.new("GDGameGameFeatures", []), "init_0", [])
        jr.JNull
    })
}

fn c1_m5__setplatformgameinitialized(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_platform_game_initialized] = jargs
        jr.set_field(this, "platformGameInitialized", l_platform_game_initialized)
    jr.JNull
}

fn c1_m6__isplatformgameinitialized(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "platformGameInitialized")
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource_initialization_array, l_portion] = jargs
    let l_portion = jr.as_i(l_portion)
        jr.super_init("GDGameStaticInitializer", this, [l_resource_initialization_array, l_portion])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "J2MEGDGameStaticInitializer",
        "org.allbinary.game.init.J2MEGDGameStaticInitializer",
        "GDGameStaticInitializer",
        [],
        False,
        [#("platformGameInitialized", jr.JBool(False))],
        [],
        [
            jr.Method("initKey_1", ["int"], False, c1_m3__initkey), 
            jr.Method("init_3", ["AbeClientInformationInterface", "CommandListener", "int"], False, c1_m4__init), 
            jr.Method("setPlatformGameInitialized_1", ["boolean"], False, c1_m5__setplatformgameinitialized), 
            jr.Method("isPlatformGameInitialized_0", [], False, c1_m6__isplatformgameinitialized), 
            jr.Method("jinit_2", ["ResourceInitializationArr", "int"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

