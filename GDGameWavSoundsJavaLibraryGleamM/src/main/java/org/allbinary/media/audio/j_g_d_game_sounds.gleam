// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameSounds

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "soundInterfaceArray", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_index = jr.as_i(jr.JInt(0))
        let l_list = jr.new("BasicArrayListD", [])
        jr.call(l_list, "add_1", [jr.call_static("SelectSound", "getInstance_0", [])])
        jr.call(l_list, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
        let l_gd0_game_music_factory = jr.call_static("GD0GameMusicFactory", "getInstance_0", [])
        jr.call(l_list, "addAllList_1", [jr.get_field(l_gd0_game_music_factory, "soundList")])
        let l_gd0_game_sounds_factory = jr.call_static("GD0GameSoundsFactory", "getInstance_0", [])
        jr.call(l_list, "addAllList_1", [jr.get_field(l_gd0_game_sounds_factory, "soundList")])
        let l_gd1_game_music_factory = jr.call_static("GD1GameMusicFactory", "getInstance_0", [])
        jr.call(l_list, "addAllList_1", [jr.get_field(l_gd1_game_music_factory, "soundList")])
        let l_gd1_game_sounds_factory = jr.call_static("GD1GameSoundsFactory", "getInstance_0", [])
        jr.call(l_list, "addAllList_1", [jr.get_field(l_gd1_game_sounds_factory, "soundList")])
        let l_size = jr.as_i(jr.call(l_list, "size_0", []))
        jr.set_field(this, "soundInterfaceArray", jr.new_array("L", 1, [l_size]))
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_field(this, "soundInterfaceArray"), jr.get(l_index2), jr.call(l_list, "get_1", [jr.get(l_index2)]))
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m3__getsoundinterfacearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "soundInterfaceArray")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseSoundsFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameSounds",
        "org.allbinary.media.audio.GDGameSounds",
        "BaseSoundsFactory",
        [],
        False,
        [#("soundInterfaceArray", jr.JNull)],
        [],
        [
            jr.Method("init_0", [], False, c1_m2__init), 
            jr.Method("getSoundInterfaceArray_0", [], False, c1_m3__getsoundinterfacearray), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}


