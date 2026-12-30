// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDTiledScene

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "maps", jr.new("HashMap", []))
    jr.set_field(this, "atlas", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "frame", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "lastIndex", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "lastMode", jr.JStr(""))
    jr.set_field(this, "lastFile", jr.JStr(""))
    jr.set_field(this, "lastFrame", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "file", jr.JStr(""))
    jr.set_field(this, "mode", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDTiledScene", "EMPTY", jr.new("GDTiledScene", []))
    jr.JNull
}

fn c1_m22__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_file, l_texture, l_w, l_h, l_tile_size, l_animated, l_layers] = jargs
    let l_w = jr.as_i(l_w)
    let l_h = jr.as_i(l_h)
    let l_tile_size = jr.as_i(l_tile_size)
        case jr.truth(jr.eq(jr.alen(jr.get_field(this, "atlas")), jr.JInt(0))) {
            True -> {
            let l_source = jr.call_static("GDWorldImage", "load_1", [l_texture])
            jr.set_field(this, "stride", jr.as_i(jr.call(l_source, "getWidth_0", [])))
            jr.set_field(this, "atlas", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "stride"), jr.call(l_source, "getHeight_0", []))]))
            jr.call(l_source, "getRGB_7", [jr.get_field(this, "atlas"), jr.JInt(0), jr.get_field(this, "stride"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "stride"), jr.call(l_source, "getHeight_0", [])])
            jr.set_field(this, "width", jr.as_i(l_w))
            jr.set_field(this, "height", jr.as_i(l_h))
            jr.set_field(this, "frame", jr.new_array("I", 1, [jr.mul(l_w, l_h)]))
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "width"), l_w)) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "height"), l_h) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Inconsistent map size "), l_file)]))
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "maps"), "put_2", [l_file, jr.new("GDTiledScene$MapData", [l_tile_size, l_animated, l_layers])])
    jr.JNull
}

fn c1_m23__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_milliseconds] = jargs
    let l_milliseconds = jr.as_j(l_milliseconds)
    jr.method(fn() {
            let l_map = jr.call(jr.get_field(this, "maps"), "get_1", [jr.get_field(this, "file")])
            case jr.truth(jr.eq(l_map, jr.JNull)) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unknown Tiled map "), jr.get_field(this, "file"))]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.get_field(l_map, "animated")) { True -> jr.gt(jr.get_field(this, "speed"), jr.JDouble(0.0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(this, "fps"), jr.JDouble(0.0)) False -> jr.JBool(False) }) {
            True -> {
            jr.compound(fn() { jr.get_field(this, "elapsed") }, fn(jv) { jr.add(jv, jr.mul(jr.mul(jr.mul(jr.to_d(l_milliseconds), jr.JDouble(0.001)), jr.get_field(this, "fps")), jr.get_field(this, "speed"))) }, fn(jv) { jr.set_field(this, "elapsed", jv) })
            let l_frames = jr.as_i(jr.to_i(jr.get_field(this, "elapsed")))
            jr.compound(fn() { jr.get_field(this, "tick") }, fn(jv) { jr.add(jv, l_frames) }, fn(jv) { jr.set_field(this, "tick", jv) })
            jr.compound(fn() { jr.get_field(this, "elapsed") }, fn(jv) { jr.sub(jv, jr.to_d(l_frames)) }, fn(jv) { jr.set_field(this, "elapsed", jv) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "tick"), jr.get_field(this, "lastFrame"))) { True -> jr.eq(jr.get_field(this, "index"), jr.get_field(this, "lastIndex")) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "mode"), "equals_1", [jr.get_field(this, "lastMode")]) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "file"), "equals_1", [jr.get_field(this, "lastFile")]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call_static("Arrays", "fill_2", [jr.get_field(this, "frame"), jr.JInt(0)])
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(l_map, "layers"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.aget(jr.get_field(l_map, "layers"), jr.get(l_i))
            case jr.truth(case jr.truth(jr.call(jr.JStr("index"), "equals_1", [jr.get_field(this, "mode")])) { True -> jr.ne(jr.get(l_i), jr.get_field(this, "index")) False -> case jr.truth(jr.call(jr.JStr("visible"), "equals_1", [jr.get_field(this, "mode")])) { True -> jr.eq(jr.aget(l_layer, jr.JInt(0)), jr.JInt(0)) False -> jr.JBool(False) } }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_size = jr.as_i(jr.get_field(l_map, "tileSize"))
            let l_offset = jr.cell(jr.as_i(jr.JInt(1)))
            jr.while_simple(fn() { jr.lt(jr.get(l_offset), jr.alen(l_layer)) }, fn() {
                let l_x = jr.as_i(jr.aget(l_layer, jr.incr(fn() { jr.get(l_offset) }, fn(jv) { jr.set(l_offset, jv) }, 1, True)))
                let l_y = jr.as_i(jr.aget(l_layer, jr.incr(fn() { jr.get(l_offset) }, fn(jv) { jr.set(l_offset, jv) }, 1, True)))
                let l_flags = jr.as_i(jr.aget(l_layer, jr.incr(fn() { jr.get(l_offset) }, fn(jv) { jr.set(l_offset, jv) }, 1, True)))
                let l_count = jr.as_i(jr.aget(l_layer, jr.incr(fn() { jr.get(l_offset) }, fn(jv) { jr.set(l_offset, jv) }, 1, True)))
                let l_sample = jr.as_i(jr.add(jr.get(l_offset), jr.mul(jr.call_static("Math", "floorMod_2", [jr.get_field(this, "tick"), l_count]), jr.JInt(2))))
                let l_u = jr.as_i(jr.aget(l_layer, l_sample))
                let l_v = jr.as_i(jr.aget(l_layer, jr.add(l_sample, jr.JInt(1))))
                jr.compound(fn() { jr.get(l_offset) }, fn(jv) { jr.add(jv, jr.mul(l_count, jr.JInt(2))) }, fn(jv) { jr.set(l_offset, jv) })
                {
                    let l_dy = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_dy), l_size) }, fn() { jr.incr(fn() { jr.get(l_dy) }, fn(jv) { jr.set(l_dy, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(case jr.truth(jr.lt(jr.add(l_y, jr.get(l_dy)), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(jr.add(l_y, jr.get(l_dy)), jr.get_field(this, "height")) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_iy = jr.as_i(case jr.truth(jr.eq(jr.band(l_flags, jr.JInt(2)), jr.JInt(0))) { True -> jr.get(l_dy) False -> jr.sub(jr.sub(l_size, jr.JInt(1)), jr.get(l_dy)) })
                    {
                        let l_dx = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_loop("", fn() { jr.lt(jr.get(l_dx), l_size) }, fn() { jr.incr(fn() { jr.get(l_dx) }, fn(jv) { jr.set(l_dx, jv) }, 1, True) Nil }, fn() {
                        case jr.truth(case jr.truth(jr.lt(jr.add(l_x, jr.get(l_dx)), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(jr.add(l_x, jr.get(l_dx)), jr.get_field(this, "width")) }) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        let l_ix = jr.as_i(case jr.truth(jr.eq(jr.band(l_flags, jr.JInt(4)), jr.JInt(0))) { True -> jr.get(l_dx) False -> jr.sub(jr.sub(l_size, jr.JInt(1)), jr.get(l_dx)) })
                        let l_pixel = jr.as_i(case jr.truth(jr.eq(jr.band(l_flags, jr.JInt(1)), jr.JInt(0))) { True -> jr.aget(jr.get_field(this, "atlas"), jr.add(jr.add(jr.mul(jr.add(l_v, l_iy), jr.get_field(this, "stride")), l_u), l_ix)) False -> jr.aget(jr.get_field(this, "atlas"), jr.add(jr.add(jr.mul(jr.add(l_v, l_ix), jr.get_field(this, "stride")), l_u), l_iy)) })
                        case jr.truth(jr.ne(jr.ushr(l_pixel, jr.JInt(24)), jr.JInt(0))) {
                            True -> {
                            jr.aset(jr.get_field(this, "frame"), jr.add(jr.add(jr.mul(jr.add(l_y, jr.get(l_dy)), jr.get_field(this, "width")), l_x), jr.get(l_dx)), jr.as_i(l_pixel))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    })
                        Nil
                    }
                    Nil
                })
                    Nil
                }
                Nil
            })
            Nil
        })
            Nil
        }
            jr.set_field(this, "lastFrame", jr.as_i(jr.get_field(this, "tick")))
            jr.set_field(this, "lastIndex", jr.as_i(jr.get_field(this, "index")))
            jr.set_field(this, "lastMode", jr.get_field(this, "mode"))
            jr.set_field(this, "lastFile", jr.get_field(this, "file"))
            jr.call(l_image, "setFrame_1", [jr.get_field(this, "frame")])
        jr.JNull
    })
}

fn c1_jinit20(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_jinit21(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_file, l_mode, l_index, l_fps, l_speed] = jargs
    let l_index = jr.as_i(l_index)
    let l_fps = jr.as_d(l_fps)
    let l_speed = jr.as_d(l_speed)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "file", l_file)
        jr.set_field(this, "mode", l_mode)
        jr.set_field(this, "index", jr.as_i(l_index))
        jr.set_field(this, "fps", jr.as_d(l_fps))
        jr.set_field(this, "speed", jr.as_d(l_speed))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDTiledScene",
        "org.allbinary.game.layer.GDTiledScene",
        "Object",
        [],
        False,
        [#("maps", jr.JNull), #("atlas", jr.JNull), #("frame", jr.JNull), #("stride", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("fps", jr.JDouble(0.0)), #("elapsed", jr.JDouble(0.0)), #("lastIndex", jr.JInt(0)), #("lastMode", jr.JNull), #("lastFile", jr.JNull), #("lastFrame", jr.JInt(0)), #("tick", jr.JInt(0)), #("file", jr.JNull), #("mode", jr.JNull), #("index", jr.JInt(0)), #("speed", jr.JDouble(0.0))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("add_7", ["String", "String", "int", "int", "int", "boolean", "StringArr"], False, c1_m22__add), 
            jr.Method("update_2", ["GDWorldImage", "long"], False, c1_m23__update), 
            jr.Method("jinit_0", [], False, c1_jinit20), 
            jr.Method("jinit_5", ["String", "String", "int", "double", "double"], False, c1_jinit21)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDTiledScene$MapData

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tile_size, l_animated, l_layers] = jargs
    let l_tile_size = jr.as_i(l_tile_size)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "tileSize", jr.as_i(l_tile_size))
            jr.set_field(this, "animated", l_animated)
            jr.set_field(this, "layers", jr.new_array("I", 2, [jr.alen(l_layers)]))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_layers)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_tokens = jr.call(jr.aget(l_layers, jr.get(l_i)), "split_1", [jr.JStr(",")])
                jr.aset(jr.get_field(this, "layers"), jr.get(l_i), jr.new_array("I", 1, [jr.alen(l_tokens)]))
                {
                    let l_k = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_k), jr.alen(l_tokens)) }, fn() { jr.incr(fn() { jr.get(l_k) }, fn(jv) { jr.set(l_k, jv) }, 1, True) Nil }, fn() {
                    jr.aset(jr.aget(jr.get_field(this, "layers"), jr.get(l_i)), jr.get(l_k), jr.call_static("Integer", "parseInt_1", [jr.aget(l_tokens, jr.get(l_k))]))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDTiledScene$MapData",
        "org.allbinary.game.layer.GDTiledScene$MapData",
        "Object",
        [],
        False,
        [#("layers", jr.JNull), #("animated", jr.JBool(False)), #("tileSize", jr.JInt(0))],
        [],
        [
            jr.Method("jinit_3", ["int", "boolean", "StringArr"], False, c2_jinit4)],
        c2_jfields,
        c2_jclinit,
    )
}

