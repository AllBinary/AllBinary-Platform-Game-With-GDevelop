// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRGameInputProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "releasedGameInputProcessor", jr.call_static("GameInputProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__processreleasedevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GameInputProcessor", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDRGameInputProcessor",
        "org.allbinary.game.input.GDRGameInputProcessor",
        "GameInputProcessor",
        [],
        False,
        [#("releasedGameInputProcessor", jr.JNull)],
        [],
        [
            jr.Method("processReleasedEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c1_m2__processreleasedevent), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

