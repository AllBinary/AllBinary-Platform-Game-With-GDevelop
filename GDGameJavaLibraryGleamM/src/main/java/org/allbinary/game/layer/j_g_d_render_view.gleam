// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRenderView

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "layers", jr.call_static("AllBinaryGameLayerManager", "getNullInstance_0", []))
    jr.set_field(this, "excluded", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDRenderView", "EMPTY", jr.new("GDRenderView", []))
    jr.JNull
}

fn c1_m8__capture(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_left, l_top, l_width, l_height, l_excluded] = jargs
    let l_left = jr.as_i(l_left)
    let l_top = jr.as_i(l_top)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.set_field(this, "layers", l_layers)
        jr.set_field(this, "left", jr.as_i(l_left))
        jr.set_field(this, "top", jr.as_i(l_top))
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "excluded", l_excluded)
    jr.JNull
}

fn c1_m9__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_width, l_height] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.le(jr.get_field(this, "width"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(jr.get_field(this, "height"), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(l_width, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_clip_x = jr.as_i(jr.call(l_graphics, "getClipX_0", []))
            let l_clip_y = jr.as_i(jr.call(l_graphics, "getClipY_0", []))
            let l_clip_w = jr.as_i(jr.call(l_graphics, "getClipWidth_0", []))
            let l_clip_h = jr.as_i(jr.call(l_graphics, "getClipHeight_0", []))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.add(l_clip_x, l_clip_w))) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.add(l_clip_y, l_clip_h)) }) { True -> jr.JBool(True) False -> jr.le(jr.add(l_x, l_width), l_clip_x) }) { True -> jr.JBool(True) False -> jr.le(jr.add(l_y, l_height), l_clip_y) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            let l_projection = jr.call_static("GDCameraProjection", "getInstance_0", [])
            let l_saved = jr.as_i(jr.call(l_projection, "clipViewport_5", [l_graphics, l_x, l_y, l_width, l_height]))
            let l_mapped = jr.cell(jr.JBool(False))
            jr.try_catch(fn() {
            jr.set(l_mapped, jr.call(l_projection, "viewport_5", [l_graphics, l_x, l_y, jr.div(jr.to_f(l_width), jr.to_f(jr.get_field(this, "width"))), jr.div(jr.to_f(l_height), jr.to_f(jr.get_field(this, "height")))]))
            case jr.truth(jr.not(jr.get(l_mapped))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            {
                let l_i = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "layers"), "getSize_0", []), jr.JInt(1))))
                jr.for_loop("", fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
                case jr.truth(jr.not(jr.instance_of(jr.call(jr.get_field(this, "layers"), "getLayerAt_1", [jr.get(l_i)]), "GDGameLayer"))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_item = jr.call(jr.get_field(this, "layers"), "getLayerAt_1", [jr.get(l_i)])
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(l_item, "isVisible_0", []))) { True -> jr.JBool(True) False -> jr.call(l_item, "isDestroyed_0", []) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_item, "renderView"), jr.get_static("GDRenderView", "EMPTY")) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "excluded"), "equals_1", [jr.get_field(jr.get_field(l_item, "gdObject"), "name")]) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_item, "paintView_4", [l_graphics, jr.get_field(this, "left"), jr.get_field(this, "top"), jr.JBool(True)])
                Nil
            })
                Nil
            }
            Nil
        }, [], fn() {
            case jr.truth(jr.get(l_mapped)) {
                True -> {
                jr.call(l_projection, "transform_2", [l_graphics, jr.JDouble(1.0)])
                Nil
            }
                False -> Nil
            }
            jr.call(l_projection, "restoreViewport_6", [l_graphics, l_saved, l_clip_x, l_clip_y, l_clip_w, l_clip_h])
            Nil
        })
            jr.ret(jr.JBool(True))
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
        "GDRenderView",
        "org.allbinary.game.layer.GDRenderView",
        "Object",
        [],
        False,
        [#("layers", jr.JNull), #("left", jr.JInt(0)), #("top", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("excluded", jr.JNull)],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("capture_6", ["AllBinaryGameLayerManager", "int", "int", "int", "int", "String"], False, c1_m8__capture), 
            jr.Method("paint_5", ["Graphics", "int", "int", "int", "int"], False, c1_m9__paint), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

