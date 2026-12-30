// Generated Code Do Not Modify
// package org.allbinary.game.gd.layer.resources
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AppShaderResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER", jr.JStr("like2_fixed_pipeline_lighting_vertex_shader_glsl"))
    jr.set_field(this, "LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER", jr.JStr("like2_fixed_pipeline_lighting_fragment_shader_glsl"))
    jr.set_field(this, "VERTEX_ARRAY", jr.array_of("L", [jr.get_field(this, "LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER")]))
    jr.set_field(this, "FRAGMENT_ARRAY", jr.array_of("L", [jr.get_field(this, "LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("AppShaderResources", "instance", jr.new("AppShaderResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("AppShaderResources", "instance")
}

fn c1_m7__getvertexshader(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_shader_index] = jargs
    let l_shader_index = jr.as_i(l_shader_index)
    jr.aget(jr.get_field(this, "VERTEX_ARRAY"), l_shader_index)
}

fn c1_m8__getfragmentshader(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_shader_index] = jargs
    let l_shader_index = jr.as_i(l_shader_index)
    jr.aget(jr.get_field(this, "FRAGMENT_ARRAY"), l_shader_index)
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AppShaderResources",
        "org.allbinary.game.gd.layer.resources.AppShaderResources",
        "Object",
        [],
        False,
        [#("LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER", jr.JNull), #("LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER", jr.JNull), #("VERTEX_ARRAY", jr.JNull), #("FRAGMENT_ARRAY", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getVertexShader_1", ["int"], False, c1_m7__getvertexshader), 
            jr.Method("getFragmentShader_1", ["int"], False, c1_m8__getfragmentshader), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

