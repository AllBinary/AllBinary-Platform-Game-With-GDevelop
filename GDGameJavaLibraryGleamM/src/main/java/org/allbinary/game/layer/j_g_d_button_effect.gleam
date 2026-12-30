// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDButtonEffect

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "mode", jr.JStr(""))
    jr.set_field(this, "state", jr.JStr(""))
    jr.set_field(this, "target", jr.JStr(""))
    jr.set_field(this, "easing", jr.JStr(""))
    jr.set_field(this, "color", jr.as_i(jr.JInt(jr.wrap_i(0xffffff))))
    jr.set_field(this, "source", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "output", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "outline", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDButtonEffect", "EMPTY", jr.new("GDButtonEffect", []))
    jr.JNull
}

fn c1_m26__target(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "target")
}

fn c1_m27__value(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "value"))
}

fn c1_m28__color(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "color"))
}

fn c1_m29__ease(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_t] = jargs
    let l_t = jr.as_d(l_t)
    jr.method(fn() {
            case jr.truth(jr.call(jr.JStr("easeOutQuad"), "equals_1", [jr.get_field(this, "easing")])) {
            True -> {
            jr.ret(jr.as_d(jr.mul(l_t, jr.sub(jr.JDouble(2.0), l_t))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("easeInOutQuad"), "equals_1", [jr.get_field(this, "easing")])) {
            True -> {
            jr.ret(jr.as_d(case jr.truth(jr.lt(l_t, jr.JDouble(0.5))) { True -> jr.mul(jr.mul(jr.JDouble(2.0), l_t), l_t) False -> jr.sub(jr.JDouble(1.0), jr.mul(jr.mul(jr.JDouble(2.0), jr.sub(jr.JDouble(1.0), l_t)), jr.sub(jr.JDouble(1.0), l_t))) }))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("easeOutBounce"), "equals_1", [jr.get_field(this, "easing")])) {
            True -> {
            case jr.truth(jr.lt(l_t, jr.div(jr.JDouble(1.0), jr.JDouble(2.75)))) {
                True -> {
                jr.ret(jr.as_d(jr.mul(jr.mul(jr.JDouble(7.5625), l_t), l_t)))
                Nil
            }
                False -> Nil
            }
            let l_shift = jr.as_d(case jr.truth(jr.lt(l_t, jr.div(jr.JDouble(2.0), jr.JDouble(2.75)))) { True -> jr.JDouble(1.5) False -> case jr.truth(jr.lt(l_t, jr.div(jr.JDouble(2.5), jr.JDouble(2.75)))) { True -> jr.JDouble(2.25) False -> jr.JDouble(2.625) } })
            let l_bump = jr.as_d(jr.sub(l_t, jr.div(l_shift, jr.JDouble(2.75))))
            jr.ret(jr.as_d(jr.add(jr.mul(jr.mul(jr.JDouble(7.5625), l_bump), l_bump), case jr.truth(jr.eq(l_shift, jr.JDouble(1.5))) { True -> jr.JDouble(0.75) False -> case jr.truth(jr.eq(l_shift, jr.JDouble(2.25))) { True -> jr.JDouble(0.9375) False -> jr.JDouble(0.984375) } })))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(l_t))
        jr.JNull
    })
}

fn c1_m30__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_next, l_requested, l_now, l_easing, l_millis] = jargs
    let l_now = jr.as_j(l_now)
    let l_millis = jr.as_j(l_millis)
    jr.method(fn() {
            let l_changed = jr.not(jr.call(l_next, "equals_1", [jr.get_field(this, "state")]))
            case jr.truth(l_changed) {
            True -> {
            jr.set_field(this, "duration", jr.as_j(case jr.truth(jr.call(jr.get_field(this, "state"), "isEmpty_0", [])) { True -> jr.JInt(0) False -> l_millis }))
            jr.set_field(this, "state", l_next)
            jr.set_field(this, "start", jr.as_j(l_now))
            jr.set_field(this, "easing", l_easing)
            jr.set_field(this, "target", l_requested)
            case jr.truth(jr.call(jr.get_field(this, "mode"), "endsWith_1", [jr.JStr("ButtonAnimationName")])) {
                True -> {
                case jr.truth(case jr.truth(jr.not(jr.call(l_requested, "isEmpty_0", []))) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "setAnimation_1", [jr.call(jr.get_field(l_layer, "gdObject"), "getAnimation_1", [l_requested])]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_layer, "resetAnimation_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.get_field(this, "mode"), "endsWith_1", [jr.JStr("ButtonColorTintTween")])) {
                True -> {
                jr.set_field(this, "fromColor", jr.as_i(jr.get_field(this, "color")))
                jr.set_field(this, "toColor", jr.as_i(jr.call_static("GDRichText", "rgb_1", [l_requested])))
                Nil
            }
                False -> case jr.truth(jr.not(jr.call(jr.get_field(this, "mode"), "endsWith_1", [jr.JStr("ButtonObjectEffects")]))) {
                True -> {
                jr.set_field(this, "from", jr.as_d(jr.get_field(this, "value")))
                jr.set_field(this, "to", jr.as_d(jr.call_static("Double", "parseDouble_1", [l_requested])))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get_field(this, "duration"), jr.JLong(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
        }
            let l_elapsed = jr.as_j(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(l_now, jr.get_field(this, "start"))]))
            case jr.truth(jr.ge(l_elapsed, jr.get_field(this, "duration"))) {
            True -> {
            jr.set_field(this, "duration", jr.as_j(jr.JLong(0)))
            Nil
        }
            False -> Nil
        }
            let l_progress = jr.as_d(case jr.truth(jr.eq(jr.get_field(this, "duration"), jr.JLong(0))) { True -> jr.JInt(1) False -> jr.call(this, "ease_1", [jr.div(jr.to_d(l_elapsed), jr.to_d(jr.get_field(this, "duration")))]) })
            jr.set_field(this, "value", jr.as_d(jr.add(jr.get_field(this, "from"), jr.mul(jr.sub(jr.get_field(this, "to"), jr.get_field(this, "from")), l_progress))))
            case jr.truth(jr.call(jr.get_field(this, "mode"), "endsWith_1", [jr.JStr("ButtonAngleTween")])) {
            True -> {
            jr.call(jr.get_field(l_layer, "gdObject"), "setAngle_2", [jr.to_s(jr.call_static("Math", "round_1", [jr.get_field(this, "value")])), l_layer])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "mode"), "endsWith_1", [jr.JStr("ButtonScaleTween")])) {
            True -> {
            jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleX", jr.to_f(jr.get_field(this, "value")))
            jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleY", jr.to_f(jr.get_field(this, "value")))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "mode"), "endsWith_1", [jr.JStr("ButtonColorTintTween")])) {
            True -> {
            jr.set_field(this, "color", jr.as_i(jr.JInt(0)))
            {
                let l_shift = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.le(jr.get(l_shift), jr.JInt(16)) }, fn() { jr.compound(fn() { jr.get(l_shift) }, fn(jv) { jr.add(jv, jr.JInt(8)) }, fn(jv) { jr.set(l_shift, jv) }) Nil }, fn() {
                let l_a = jr.as_i(jr.band(jr.ushr(jr.get_field(this, "fromColor"), jr.get(l_shift)), jr.JInt(255)))
                let l_b = jr.as_i(jr.band(jr.ushr(jr.get_field(this, "toColor"), jr.get(l_shift)), jr.JInt(255)))
                jr.compound(fn() { jr.get_field(this, "color") }, fn(jv) { jr.bor(jv, jr.shl(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(l_a), jr.mul(jr.to_d(jr.sub(l_b, l_a)), l_progress))])), jr.get(l_shift))) }, fn(jv) { jr.set_field(this, "color", jv) })
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.call(this, "rasterize_1", [l_layer])
        jr.JNull
    })
}

fn c1_m31__rasterize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.alen(jr.get_field(this, "source")), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_scale = jr.call(jr.get_field(this, "mode"), "endsWith_1", [jr.JStr("ButtonScaleTween")])
            jr.set_field(this, "drawWidth", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), case jr.truth(l_scale) { True -> jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "width")), jr.get_field(this, "value"))])) False -> jr.get_field(jr.get_field(l_layer, "gdObject"), "width") }])))
            jr.set_field(this, "drawHeight", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), case jr.truth(l_scale) { True -> jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "height")), jr.get_field(this, "value"))])) False -> jr.get_field(jr.get_field(l_layer, "gdObject"), "height") }])))
            let l_count = jr.as_i(jr.mul(jr.get_field(this, "drawWidth"), jr.get_field(this, "drawHeight")))
            case jr.truth(jr.lt(jr.alen(jr.get_field(this, "output")), l_count)) {
            True -> {
            jr.set_field(this, "output", jr.new_array("I", 1, [l_count]))
            Nil
        }
            False -> Nil
        }
            let l_grey = jr.call(jr.JStr("BlackAndWhite"), "equals_1", [jr.get_field(this, "target")])
            let l_brightness = jr.as_d(case jr.truth(jr.call(jr.get_field(this, "mode"), "endsWith_1", [jr.JStr("ButtonObjectEffectTween")])) { True -> jr.get_field(this, "value") False -> jr.JInt(1) })
            let l_red = jr.as_d(jr.div(jr.mul(jr.to_d(jr.band(jr.shr(jr.get_field(this, "color"), jr.JInt(16)), jr.JInt(255))), l_brightness), jr.JDouble(255.0)))
            let l_green = jr.as_d(jr.div(jr.mul(jr.to_d(jr.band(jr.shr(jr.get_field(this, "color"), jr.JInt(8)), jr.JInt(255))), l_brightness), jr.JDouble(255.0)))
            let l_blue = jr.as_d(jr.div(jr.mul(jr.to_d(jr.band(jr.get_field(this, "color"), jr.JInt(255))), l_brightness), jr.JDouble(255.0)))
            {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_y), jr.get_field(this, "drawHeight")) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            let l_row = jr.as_i(jr.mul(jr.div(jr.mul(jr.get(l_y), jr.get_field(this, "height")), jr.get_field(this, "drawHeight")), jr.get_field(this, "width")))
            {
                let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_x), jr.get_field(this, "drawWidth")) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                let l_px = jr.as_i(jr.aget(jr.get_field(this, "source"), jr.add(l_row, jr.div(jr.mul(jr.get(l_x), jr.get_field(this, "width")), jr.get_field(this, "drawWidth")))))
                let l_r = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(255), jr.to_i(jr.mul(jr.to_d(jr.band(jr.shr(l_px, jr.JInt(16)), jr.JInt(255))), l_red))]))
                let l_g = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(255), jr.to_i(jr.mul(jr.to_d(jr.band(jr.shr(l_px, jr.JInt(8)), jr.JInt(255))), l_green))]))
                let l_b = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(255), jr.to_i(jr.mul(jr.to_d(jr.band(l_px, jr.JInt(255))), l_blue))]))
                let l_rgb = jr.as_i(case jr.truth(l_grey) { True -> jr.mul(jr.div(jr.add(jr.add(jr.mul(l_r, jr.JInt(299)), jr.mul(l_g, jr.JInt(587))), jr.mul(l_b, jr.JInt(114))), jr.JInt(1000)), jr.JInt(jr.wrap_i(0x010101))) False -> jr.bor(jr.bor(jr.shl(l_r, jr.JInt(16)), jr.shl(l_g, jr.JInt(8))), l_b) })
                jr.aset(jr.get_field(this, "output"), jr.add(jr.mul(jr.get(l_y), jr.get_field(this, "drawWidth")), jr.get(l_x)), jr.as_i(jr.bor(jr.band(l_px, jr.JInt(jr.wrap_i(0xff000000))), l_rgb)))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            jr.set_field(this, "outlined", jr.call(jr.JStr("Outline"), "equals_1", [jr.get_field(this, "target")]))
            case jr.truth(jr.get_field(this, "outlined")) {
            True -> {
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "outline")), l_count)) {
                True -> {
                jr.set_field(this, "outline", jr.new_array("I", 1, [l_count]))
                Nil
            }
                False -> Nil
            }
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), l_count) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.get_field(this, "outline"), jr.get(l_i), jr.as_i(jr.bor(jr.band(jr.aget(jr.get_field(this, "output"), jr.get(l_i)), jr.JInt(jr.wrap_i(0xff000000))), jr.get_field(this, "edge"))))
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m32__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.alen(jr.get_field(this, "output")), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "outlined")) {
            True -> {
            {
                let l_step = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_step), jr.JInt(16)) }, fn() { jr.incr(fn() { jr.get(l_step) }, fn(jv) { jr.set(l_step, jv) }, 1, True) Nil }, fn() {
                let l_dx = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "thickness")), jr.call_static("Math", "cos_1", [jr.div(jr.mul(jr.to_d(jr.get(l_step)), jr.get_static("Math", "PI")), jr.JDouble(8.0))]))])))
                let l_dy = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "thickness")), jr.call_static("Math", "sin_1", [jr.div(jr.mul(jr.to_d(jr.get(l_step)), jr.get_static("Math", "PI")), jr.JDouble(8.0))]))])))
                jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "outline"), jr.JInt(0), jr.get_field(this, "drawWidth"), jr.add(l_x, l_dx), jr.add(l_y, l_dy), jr.get_field(this, "drawWidth"), jr.get_field(this, "drawHeight"), jr.JBool(True)])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "output"), jr.JInt(0), jr.get_field(this, "drawWidth"), l_x, l_y, jr.get_field(this, "drawWidth"), jr.get_field(this, "drawHeight"), jr.JBool(True)])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_jinit24(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_jinit25(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mode, l_asset, l_thickness, l_outline] = jargs
    let l_thickness = jr.as_i(l_thickness)
    jr.super_init("Object", this, [])
    c1_jfields(this)
    jr.method(fn() {
            jr.set_field(this, "mode", l_mode)
            jr.set_field(this, "thickness", jr.as_i(l_thickness))
            case jr.truth(jr.not(jr.call(l_outline, "isEmpty_0", []))) {
            True -> {
            jr.set_field(this, "edge", jr.as_i(jr.call_static("GDRichText", "rgb_1", [l_outline])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_mode, "endsWith_1", [jr.JStr("ButtonAnimationName")])) { True -> jr.JBool(True) False -> jr.call(l_mode, "endsWith_1", [jr.JStr("ButtonAngleTween")]) }) {
            True -> {
            jr.ret(this)
            Nil
        }
            False -> Nil
        }
            let l_image = jr.call_static("GDWorldImage", "load_1", [l_asset])
            jr.set_field(this, "width", jr.as_i(jr.call(l_image, "getWidth_0", [])))
            jr.set_field(this, "height", jr.as_i(jr.call(l_image, "getHeight_0", [])))
            jr.set_field(this, "source", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))]))
            jr.call(l_image, "getRGB_7", [jr.get_field(this, "source"), jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height")])
        this
    })
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDButtonEffect",
        "org.allbinary.game.layer.GDButtonEffect",
        "Object",
        [],
        False,
        [#("mode", jr.JNull), #("state", jr.JNull), #("target", jr.JNull), #("easing", jr.JNull), #("start", jr.JLong(0)), #("duration", jr.JLong(0)), #("from", jr.JDouble(0.0)), #("to", jr.JDouble(0.0)), #("value", jr.JDouble(0.0)), #("color", jr.JInt(0)), #("fromColor", jr.JInt(0)), #("toColor", jr.JInt(0)), #("source", jr.JNull), #("output", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("drawWidth", jr.JInt(0)), #("drawHeight", jr.JInt(0)), #("thickness", jr.JInt(0)), #("edge", jr.JInt(0)), #("outlined", jr.JBool(False)), #("outline", jr.JNull)],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("target_0", [], False, c1_m26__target), 
            jr.Method("value_0", [], False, c1_m27__value), 
            jr.Method("color_0", [], False, c1_m28__color), 
            jr.Method("ease_1", ["double"], False, c1_m29__ease), 
            jr.Method("update_6", ["GDGameLayer", "String", "String", "long", "String", "long"], False, c1_m30__update), 
            jr.Method("rasterize_1", ["GDGameLayer"], False, c1_m31__rasterize), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m32__paint), 
            jr.Method("jinit_0", [], False, c1_jinit24), 
            jr.Method("jinit_4", ["String", "String", "int", "String"], False, c1_jinit25)],
        c1_jfields,
        c1_jclinit,
    )
}

