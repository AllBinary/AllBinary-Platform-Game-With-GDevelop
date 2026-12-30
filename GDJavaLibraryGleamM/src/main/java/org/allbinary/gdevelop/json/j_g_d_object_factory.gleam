// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDObjectFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "SPRITE", jr.JStr("Sprite"))
    jr.set_field(this, "TILE_MAP", jr.JStr("TileMap::TileMap"))
    jr.set_field(this, "PARTICLE_SYSTEM_PARTICLE_EMITTER", jr.JStr("ParticleSystem::ParticleEmitter"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDObjectFactory", "instance", jr.new("GDObjectFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDObjectFactory", "instance")
}

fn c1_m6__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.method(fn() {
            let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
            let l_type = jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "TYPE")])
            case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "SPRITE")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.new("GDSpriteObject", [jr.get_field(this, "SPRITE"), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "PARTICLE_SYSTEM_PARTICLE_EMITTER")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.new("GDParticleSystemParticleEmitterObject", [jr.get_field(this, "PARTICLE_SYSTEM_PARTICLE_EMITTER"), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "TILE_MAP")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.new("GDTileMapObject", [jr.get_field(this, "TILE_MAP"), l_json_object]))
            Nil
        }
            False -> {
            jr.ret(jr.new("GDObject", [l_type, l_json_object]))
            Nil
        }
        }
        }
        }
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDObjectFactory",
        "org.allbinary.gdevelop.json.GDObjectFactory",
        "Object",
        [],
        False,
        [#("SPRITE", jr.JNull), #("TILE_MAP", jr.JNull), #("PARTICLE_SYSTEM_PARTICLE_EMITTER", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("create_1", ["JSONObject"], False, c1_m6__create), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

