// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDSkeletalSprite

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDSkeletalSprite", "EMPTY", jr.new("GDSkeletalSprite", []))
    jr.set_static("GDSkeletalSprite", "FACTORIES", jr.new("HashMap", []))
    jr.JNull
}

fn c1_m6__offsetx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width] = jargs
    let l_width = jr.as_i(l_width)
    jr.as_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_f(l_width), jr.get_field(this, "horizontalAnchor"))]))
}

fn c1_m7__offsety(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_height] = jargs
    let l_height = jr.as_i(l_height)
    jr.as_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_f(l_height), jr.get_field(this, "verticalAnchor"))]))
}

fn c1_m8__scaledmillis(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_elapsed, l_speed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    let l_speed = jr.as_f(l_speed)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_elapsed, jr.JLong(0))) { True -> jr.JBool(True) False -> jr.eq(l_speed, jr.JFloat(0.0)) }) {
            True -> {
            jr.ret(jr.as_j(jr.JLong(0)))
            Nil
        }
            False -> Nil
        }
            let l_scaled = jr.as_d(jr.add(jr.get_field(this, "fractionalMillis"), jr.mul(l_elapsed, jr.call_static("Math", "abs_1", [jr.to_d(l_speed)]))))
            let l_whole = jr.as_j(jr.to_j(l_scaled))
            jr.set_field(this, "fractionalMillis", jr.as_d(jr.sub(l_scaled, jr.to_d(l_whole))))
            jr.ret(jr.as_j(l_whole))
        jr.JNull
    })
}

fn c1_m11__register(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key, l_factory] = jargs
        jr.call(jr.get_static("GDSkeletalSprite", "FACTORIES"), "put_2", [l_key, l_factory])
    jr.JNull
}

fn c1_m12__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_key, l_millis] = jargs
    let l_millis = jr.as_j(l_millis)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(l_layer, "skeleton"), jr.get_static("GDSkeletalSprite", "EMPTY"))) {
            True -> {
            let l_factory = jr.call(jr.get_static("GDSkeletalSprite", "FACTORIES"), "get_1", [l_key])
            case jr.truth(jr.eq(l_factory, jr.JNull)) {
                True -> {
                jr.throw(jr.new("IllegalStateException", [jr.concat(jr.JStr("Missing skeletal sprite factory "), l_key)]))
                Nil
            }
                False -> Nil
            }
            let l_width = jr.as_i(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"))
            let l_height = jr.as_i(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"))
            case jr.truth(case jr.truth(jr.le(l_width, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.set_field(l_layer, "skeleton", jr.call(l_factory, "create_2", [l_width, l_height]))
            Nil
        }
            False -> Nil
        }
            let l_clip = jr.call(jr.get_field(l_layer, "gdObject"), "getAnimationFromIndex_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "animation")])
            jr.call(jr.get_field(l_layer, "skeleton"), "setMixDuration_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "animationMixingDuration")])
            let l_pixels = jr.call(jr.get_field(l_layer, "skeleton"), "advance_2", [l_clip, case jr.truth(jr.get_field(l_layer, "animationPaused")) { True -> jr.JInt(0) False -> jr.call(jr.get_field(l_layer, "skeleton"), "scaledMillis_2", [l_millis, jr.get_field(jr.get_field(l_layer, "gdObject"), "timeScale")]) }])
            case jr.truth(jr.ne(jr.alen(l_pixels), jr.JInt(0))) {
            True -> {
            case jr.truth(jr.eq(jr.alen(jr.get_field(l_layer, "worldImage")), jr.JInt(0))) {
                True -> {
                let l_first = jr.call_static("MidpImage", "createRGBImage_4", [l_pixels, jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JBool(True)])
                jr.set_field(l_layer, "worldImage", jr.array_of("L", [jr.new("GDWorldImage", [l_first])]))
                Nil
            }
                False -> Nil
            }
            jr.call(jr.aget(jr.get_field(l_layer, "worldImage"), jr.JInt(0)), "setFrame_1", [l_pixels])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m13__setmixduration(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_seconds] = jargs
    let l_seconds = jr.as_f(l_seconds)
    jr.JNull
}

fn c1_m14__advance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_clip, l_millis] = jargs
    let l_millis = jr.as_j(l_millis)
    jr.new_array("I", 1, [jr.JInt(0)])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSkeletalSprite",
        "org.allbinary.game.layer.GDSkeletalSprite",
        "Object",
        [],
        False,
        [#("fractionalMillis", jr.JDouble(0.0)), #("horizontalAnchor", jr.JFloat(0.0)), #("verticalAnchor", jr.JFloat(0.0))],
        [#("EMPTY", jr.JNull), #("FACTORIES", jr.JNull)],
        [
            jr.Method("offsetX_1", ["int"], False, c1_m6__offsetx), 
            jr.Method("offsetY_1", ["int"], False, c1_m7__offsety), 
            jr.Method("scaledMillis_2", ["long", "float"], False, c1_m8__scaledmillis), 
            jr.Method("register_2", ["String", "GDSkeletalSprite$Factory"], True, c1_m11__register), 
            jr.Method("update_3", ["GDGameLayer", "String", "long"], True, c1_m12__update), 
            jr.Method("setMixDuration_1", ["float"], False, c1_m13__setmixduration), 
            jr.Method("advance_2", ["String", "long"], False, c1_m14__advance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDSkeletalSprite$Factory

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.get_static("GDSkeletalSprite", "EMPTY")
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDSkeletalSprite$Factory",
        "org.allbinary.game.layer.GDSkeletalSprite$Factory",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("create_2", ["int", "int"], False, c2_m1__create), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDSkeletalSprite$Texture

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_asset] = jargs
    jr.super_init("Object", this, [])
    c3_jfields(this)
            let l_source = jr.call_static("GDWorldImage", "load_1", [l_asset])
            jr.set_field(this, "width", jr.as_i(jr.call(l_source, "getWidth_0", [])))
            jr.set_field(this, "height", jr.as_i(jr.call(l_source, "getHeight_0", [])))
            jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))]))
            jr.call(l_source, "getRGB_7", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height")])
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDSkeletalSprite$Texture",
        "org.allbinary.game.layer.GDSkeletalSprite$Texture",
        "Object",
        [],
        False,
        [#("width", jr.JInt(0)), #("height", jr.JInt(0)), #("pixels", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["String"], False, c3_jinit4)],
        c3_jfields,
        c3_jclinit,
    )
}

