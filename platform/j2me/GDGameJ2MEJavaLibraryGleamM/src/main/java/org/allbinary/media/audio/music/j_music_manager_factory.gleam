// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class MusicManagerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__createmusicmanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
    jr.new("MusicManager", [jr.class_of("MusicService"), l_list])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MusicManagerFactory",
        "org.allbinary.media.audio.music.MusicManagerFactory",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("createMusicManager_1", ["BasicArrayList"], True, c1_m1__createmusicmanager), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

