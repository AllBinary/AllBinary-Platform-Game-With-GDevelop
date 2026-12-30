// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDParticleSystemParticleEmitterObject

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDObject", this, [l_type, l_json_object])
        c1_jfields(this)
        let l_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDParticleSystemParticleEmitterObject",
        "org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject",
        "GDObject",
        [],
        False,
        [],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

