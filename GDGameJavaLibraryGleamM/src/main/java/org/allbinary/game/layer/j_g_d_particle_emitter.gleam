// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDParticleEmitter

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "random", jr.new("Random", []))
    jr.set_field(this, "texture", jr.array_of("I", [jr.JInt(-1)]))
    jr.set_field(this, "textureWidth", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "textureHeight", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m34__configurerendering(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_disk, l_min_spin, l_max_spin] = jargs
    let l_min_spin = jr.as_d(l_min_spin)
    let l_max_spin = jr.as_d(l_max_spin)
        jr.set_field(this, "disk", l_disk)
        jr.set_field(this, "minSpin", jr.as_d(jr.call_static("Math", "toRadians_1", [l_min_spin])))
        jr.set_field(this, "spinRange", jr.as_d(jr.call_static("Math", "toRadians_1", [jr.sub(l_max_spin, l_min_spin)])))
    jr.JNull
}

fn c1_m35__size(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "count"))
}

fn c1_m36__emit(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.aget(jr.get_field(this, "particles"), jr.get_field(this, "count")), jr.JNull)) {
            True -> {
            jr.aset(jr.get_field(this, "particles"), jr.get_field(this, "count"), jr.new("GDParticleEmitter$Particle", []))
            Nil
        }
            False -> Nil
        }
        let l_particle = jr.aget(jr.get_field(this, "particles"), jr.incr(fn() { jr.get_field(this, "count") }, fn(jv) { jr.set_field(this, "count", jv) }, 1, True))
        let l_direction = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.add(jr.get_field(this, "angle"), jr.mul(jr.get_field(this, "arc"), jr.call(jr.get_field(this, "random"), "nextDouble_0", [])))]))
        let l_speed = jr.as_d(jr.add(jr.get_field(this, "force"), jr.mul(jr.get_field(this, "forceRange"), jr.call(jr.get_field(this, "random"), "nextDouble_0", []))))
        let l_distance = jr.as_d(jr.mul(jr.get_field(this, "radius"), jr.call_static("Math", "sqrt_1", [jr.call(jr.get_field(this, "random"), "nextDouble_0", [])])))
        let l_bearing = jr.as_d(jr.mul(jr.mul(jr.call(jr.get_field(this, "random"), "nextDouble_0", []), jr.JDouble(2.0)), jr.get_static("Math", "PI")))
        jr.set_field(l_particle, "x", jr.mul(l_distance, jr.call_static("Math", "cos_1", [l_bearing])))
        jr.set_field(l_particle, "y", jr.mul(l_distance, jr.call_static("Math", "sin_1", [l_bearing])))
        jr.set_field(l_particle, "vx", jr.mul(l_speed, jr.call_static("Math", "cos_1", [l_direction])))
        jr.set_field(l_particle, "vy", jr.mul(l_speed, jr.call_static("Math", "sin_1", [l_direction])))
        jr.set_field(l_particle, "age", jr.JInt(0))
        jr.set_field(l_particle, "spin", jr.add(jr.get_field(this, "minSpin"), jr.mul(jr.get_field(this, "spinRange"), jr.call(jr.get_field(this, "random"), "nextDouble_0", []))))
        jr.set_field(l_particle, "bearing", l_direction)
        jr.set_field(l_particle, "life", jr.call_static("Math", "max_2", [jr.JDouble(0.001), jr.add(jr.get_field(this, "lifetime"), jr.mul(jr.get_field(this, "lifeRange"), jr.call(jr.get_field(this, "random"), "nextDouble_0", [])))]))
        case jr.truth(jr.gt(jr.get_field(this, "remaining"), jr.JInt(0))) {
            True -> {
            jr.incr(fn() { jr.get_field(this, "remaining") }, fn(jv) { jr.set_field(this, "remaining", jv) }, -1, True)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m37__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_elapsed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
        let l_seconds = jr.as_d(jr.mul(jr.to_d(l_elapsed), jr.JDouble(0.001)))
        {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.get_field(this, "count"), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            let l_particle = jr.aget(jr.get_field(this, "particles"), jr.get(l_i))
            jr.compound(fn() { jr.get_field(l_particle, "age") }, fn(jv) { jr.add(jv, l_seconds) }, fn(jv) { jr.set_field(l_particle, "age", jv) })
            case jr.truth(jr.ge(jr.get_field(l_particle, "age"), jr.get_field(l_particle, "life"))) {
                True -> {
                jr.aset(jr.get_field(this, "particles"), jr.get(l_i), jr.aget(jr.get_field(this, "particles"), jr.incr(fn() { jr.get_field(this, "count") }, fn(jv) { jr.set_field(this, "count", jv) }, -1, False)))
                jr.aset(jr.get_field(this, "particles"), jr.get_field(this, "count"), l_particle)
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.compound(fn() { jr.get_field(l_particle, "x") }, fn(jv) { jr.add(jv, jr.mul(jr.add(jr.get_field(l_particle, "vx"), jr.mul(jr.mul(jr.get_field(this, "gravityX"), l_seconds), jr.JDouble(0.5))), l_seconds)) }, fn(jv) { jr.set_field(l_particle, "x", jv) })
            jr.compound(fn() { jr.get_field(l_particle, "y") }, fn(jv) { jr.add(jv, jr.mul(jr.add(jr.get_field(l_particle, "vy"), jr.mul(jr.mul(jr.get_field(this, "gravityY"), l_seconds), jr.JDouble(0.5))), l_seconds)) }, fn(jv) { jr.set_field(l_particle, "y", jv) })
            jr.compound(fn() { jr.get_field(l_particle, "vx") }, fn(jv) { jr.add(jv, jr.mul(jr.get_field(this, "gravityX"), l_seconds)) }, fn(jv) { jr.set_field(l_particle, "vx", jv) })
            jr.compound(fn() { jr.get_field(l_particle, "vy") }, fn(jv) { jr.add(jv, jr.mul(jr.get_field(this, "gravityY"), l_seconds)) }, fn(jv) { jr.set_field(l_particle, "vy", jv) })
            Nil
        })
            Nil
        }
        jr.compound(fn() { jr.get_field(this, "credit") }, fn(jv) { jr.add(jv, case jr.truth(jr.lt(jr.get_field(this, "flow"), jr.JDouble(0.0))) { True -> jr.alen(jr.get_field(this, "particles")) False -> jr.mul(jr.get_field(this, "flow"), l_seconds) }) }, fn(jv) { jr.set_field(this, "credit", jv) })
        let l_requested = jr.as_i(jr.to_i(jr.get_field(this, "credit")))
        jr.compound(fn() { jr.get_field(this, "credit") }, fn(jv) { jr.sub(jv, jr.to_d(l_requested)) }, fn(jv) { jr.set_field(this, "credit", jv) })
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { case jr.truth(case jr.truth(jr.lt(jr.get(l_i), l_requested)) { True -> jr.ne(jr.get_field(this, "remaining"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(this, "count"), jr.alen(jr.get_field(this, "particles"))) False -> jr.JBool(False) } }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.call(this, "emit_0", [])
            Nil
        })
            Nil
        }
    case jr.truth(case jr.truth(jr.get_field(this, "autoDestroy")) { True -> jr.eq(jr.get_field(this, "remaining"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(this, "count"), jr.JInt(0)) False -> jr.JBool(False) }
}

fn c1_m38__channel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_t] = jargs
    let l_index = jr.as_i(l_index)
    let l_t = jr.as_d(l_t)
    jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), jr.to_i(jr.add(jr.to_d(jr.aget(jr.get_field(this, "start"), l_index)), jr.mul(jr.to_d(jr.sub(jr.aget(jr.get_field(this, "end"), l_index), jr.aget(jr.get_field(this, "start"), l_index))), l_t)))])]))
}

fn c1_m39__blend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_alpha, l_red, l_green, l_blue] = jargs
    let l_index = jr.as_i(l_index)
    let l_alpha = jr.as_i(l_alpha)
    let l_red = jr.as_i(l_red)
    let l_green = jr.as_i(l_green)
    let l_blue = jr.as_i(l_blue)
    jr.method(fn() {
            case jr.truth(jr.eq(l_alpha, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_previous = jr.as_i(jr.aget(jr.get_field(this, "pixels"), l_index))
            let l_weight = jr.as_i(case jr.truth(jr.get_field(this, "additive")) { True -> jr.JInt(255) False -> jr.sub(jr.JInt(255), l_alpha) })
            let l_a = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(255), jr.add(l_alpha, jr.div(jr.mul(jr.ushr(l_previous, jr.JInt(24)), l_weight), jr.JInt(255)))]))
            let l_r = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(255), jr.div(jr.add(jr.mul(l_red, l_alpha), jr.mul(jr.band(jr.ushr(l_previous, jr.JInt(16)), jr.JInt(255)), l_weight)), jr.JInt(255))]))
            let l_g = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(255), jr.div(jr.add(jr.mul(l_green, l_alpha), jr.mul(jr.band(jr.ushr(l_previous, jr.JInt(8)), jr.JInt(255)), l_weight)), jr.JInt(255))]))
            let l_b = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(255), jr.div(jr.add(jr.mul(l_blue, l_alpha), jr.mul(jr.band(l_previous, jr.JInt(255)), l_weight)), jr.JInt(255))]))
            jr.aset(jr.get_field(this, "pixels"), l_index, jr.as_i(jr.bor(jr.bor(jr.bor(jr.shl(l_a, jr.JInt(24)), jr.shl(l_r, jr.JInt(16))), jr.shl(l_g, jr.JInt(8))), l_b)))
        jr.JNull
    })
}

fn c1_m40__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "count"), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_left = jr.cell(jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
            let l_top = jr.cell(jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
            let l_right = jr.cell(jr.as_i(jr.get_static("Integer", "MIN_VALUE")))
            let l_bottom = jr.cell(jr.as_i(jr.get_static("Integer", "MIN_VALUE")))
            let l_pad = jr.as_i(jr.add(jr.JInt(2), jr.to_i(jr.call_static("Math", "ceil_1", [jr.mul(jr.add(jr.get_field(this, "width"), jr.get_field(this, "height")), jr.call_static("Math", "max_2", [jr.get_field(this, "initialSize"), jr.add(jr.get_field(this, "initialSize"), jr.get_field(this, "sizeChange"))]))]))))
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get_field(this, "count")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_p = jr.aget(jr.get_field(this, "particles"), jr.get(l_i))
            jr.set(l_left, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_left), jr.sub(jr.to_i(jr.get_field(l_p, "x")), l_pad)])))
            jr.set(l_right, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_right), jr.add(jr.to_i(jr.get_field(l_p, "x")), l_pad)])))
            jr.set(l_top, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_top), jr.sub(jr.to_i(jr.get_field(l_p, "y")), l_pad)])))
            jr.set(l_bottom, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_bottom), jr.add(jr.to_i(jr.get_field(l_p, "y")), l_pad)])))
            Nil
        })
            Nil
        }
            jr.set(l_left, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_left), jr.sub(jr.call(l_graphics, "getClipX_0", []), l_x)])))
            jr.set(l_top, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_top), jr.sub(jr.call(l_graphics, "getClipY_0", []), l_y)])))
            jr.set(l_right, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_right), jr.sub(jr.add(jr.call(l_graphics, "getClipX_0", []), jr.call(l_graphics, "getClipWidth_0", [])), l_x)])))
            jr.set(l_bottom, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_bottom), jr.sub(jr.add(jr.call(l_graphics, "getClipY_0", []), jr.call(l_graphics, "getClipHeight_0", [])), l_y)])))
            let l_stride = jr.as_i(jr.sub(jr.get(l_right), jr.get(l_left)))
            let l_rows = jr.as_i(jr.sub(jr.get(l_bottom), jr.get(l_top)))
            case jr.truth(case jr.truth(jr.le(l_stride, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_rows, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_length = jr.as_i(jr.mul(l_stride, l_rows))
            case jr.truth(jr.lt(jr.alen(jr.get_field(this, "pixels")), l_length)) {
            True -> {
            jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.add(l_length, jr.div(l_length, jr.JInt(4)))]))
            Nil
        }
            False -> Nil
        }
            jr.call_static("Arrays", "fill_4", [jr.get_field(this, "pixels"), jr.JInt(0), l_length, jr.JInt(0)])
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get_field(this, "count")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_p = jr.aget(jr.get_field(this, "particles"), jr.get(l_i))
            let l_t = jr.as_d(jr.div(jr.get_field(l_p, "age"), jr.get_field(l_p, "life")))
            let l_alpha = jr.as_i(jr.call(this, "channel_2", [jr.JInt(3), l_t]))
            let l_red = jr.as_i(jr.call(this, "channel_2", [jr.JInt(0), l_t]))
            let l_green = jr.as_i(jr.call(this, "channel_2", [jr.JInt(1), l_t]))
            let l_blue = jr.as_i(jr.call(this, "channel_2", [jr.JInt(2), l_t]))
            let l_scale = jr.as_d(jr.add(jr.get_field(this, "initialSize"), jr.mul(l_t, jr.get_field(this, "sizeChange"))))
            let l_w = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "width"), l_scale)]))]))
            let l_h = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "height"), l_scale)]))]))
            let l_cx = jr.as_i(jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_p, "x")])), jr.get(l_left)))
            let l_cy = jr.as_i(jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_p, "y")])), jr.get(l_top)))
            case jr.truth(jr.get_field(this, "disk")) {
                True -> {
                {
                    let l_dy = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.neg(l_w), jr.neg(l_cy)])))
                    jr.for_simple(fn() { jr.le(jr.get(l_dy), jr.call_static("Math", "min_2", [l_w, jr.sub(jr.sub(l_rows, jr.JInt(1)), l_cy)])) }, fn() { jr.incr(fn() { jr.get(l_dy) }, fn(jv) { jr.set(l_dy, jv) }, 1, True) Nil }, fn() {
                    let l_extent = jr.as_i(jr.to_i(jr.call_static("Math", "sqrt_1", [jr.sub(jr.mul(jr.to_d(l_w), jr.to_d(l_w)), jr.mul(jr.get(l_dy), jr.get(l_dy)))])))
                    {
                        let l_dx = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.neg(l_extent), jr.neg(l_cx)])))
                        jr.for_simple(fn() { jr.le(jr.get(l_dx), jr.call_static("Math", "min_2", [l_extent, jr.sub(jr.sub(l_stride, jr.JInt(1)), l_cx)])) }, fn() { jr.incr(fn() { jr.get(l_dx) }, fn(jv) { jr.set(l_dx, jv) }, 1, True) Nil }, fn() {
                        jr.call(this, "blend_5", [jr.add(jr.add(jr.mul(jr.add(jr.to_d(l_cy), jr.get(l_dy)), jr.to_d(l_stride)), jr.to_d(l_cx)), jr.get(l_dx)), l_alpha, l_red, l_green, l_blue])
                        Nil
                    })
                        Nil
                    }
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> case jr.truth(jr.get_field(this, "line")) {
                True -> {
                let l_direction = jr.as_d(case jr.truth(case jr.truth(jr.eq(jr.get_field(l_p, "spin"), jr.JInt(0))) { True -> case jr.truth(jr.ne(jr.get_field(l_p, "vx"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_p, "vy"), jr.JInt(0)) } False -> jr.JBool(False) }) { True -> jr.call_static("Math", "atan2_2", [jr.get_field(l_p, "vy"), jr.get_field(l_p, "vx")]) False -> jr.add(jr.get_field(l_p, "bearing"), jr.mul(jr.get_field(l_p, "age"), jr.get_field(l_p, "spin"))) })
                let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [l_direction]))
                let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [l_direction]))
                {
                    let l_j = jr.cell(jr.as_i(jr.div(jr.neg(l_w), jr.JInt(2))))
                    jr.for_simple(fn() { jr.lt(jr.get(l_j), jr.sub(l_w, jr.div(l_w, jr.JInt(2)))) }, fn() { jr.incr(fn() { jr.get(l_j) }, fn(jv) { jr.set(l_j, jv) }, 1, True) Nil }, fn() {
                    {
                        let l_k = jr.cell(jr.as_i(jr.div(jr.neg(l_h), jr.JInt(2))))
                        jr.for_simple(fn() { jr.lt(jr.get(l_k), jr.sub(l_h, jr.div(l_h, jr.JInt(2)))) }, fn() { jr.incr(fn() { jr.get(l_k) }, fn(jv) { jr.set(l_k, jv) }, 1, True) Nil }, fn() {
                        let l_px = jr.cell(jr.as_i(jr.add(l_cx, jr.to_i(jr.call_static("Math", "round_1", [jr.sub(jr.mul(l_cos, jr.to_d(jr.get(l_j))), jr.mul(l_sin, jr.to_d(jr.get(l_k))))])))))
                        let l_py = jr.cell(jr.as_i(jr.add(l_cy, jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(l_sin, jr.to_d(jr.get(l_j))), jr.mul(l_cos, jr.to_d(jr.get(l_k))))])))))
                        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.get(l_px), jr.JInt(0))) { True -> jr.ge(jr.get(l_py), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.get(l_px), l_stride) False -> jr.JBool(False) }) { True -> jr.lt(jr.get(l_py), l_rows) False -> jr.JBool(False) }) {
                            True -> {
                            jr.call(this, "blend_5", [jr.add(jr.mul(jr.get(l_py), l_stride), jr.get(l_px)), l_alpha, l_red, l_green, l_blue])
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
            }
                False -> case jr.truth(jr.ne(jr.get_field(l_p, "spin"), jr.JInt(0))) {
                True -> {
                let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [jr.mul(jr.get_field(l_p, "age"), jr.get_field(l_p, "spin"))]))
                let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [jr.mul(jr.get_field(l_p, "age"), jr.get_field(l_p, "spin"))]))
                let l_radius = jr.as_i(jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.call_static("Math", "hypot_2", [l_w, l_h]), jr.JDouble(2.0))])))
                {
                    let l_py = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(l_cy, l_radius)])))
                    jr.for_simple(fn() { jr.lt(jr.get(l_py), jr.call_static("Math", "min_2", [l_rows, jr.add(l_cy, l_radius)])) }, fn() { jr.incr(fn() { jr.get(l_py) }, fn(jv) { jr.set(l_py, jv) }, 1, True) Nil }, fn() {
                    {
                        let l_px = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(l_cx, l_radius)])))
                        jr.for_loop("", fn() { jr.lt(jr.get(l_px), jr.call_static("Math", "min_2", [l_stride, jr.add(l_cx, l_radius)])) }, fn() { jr.incr(fn() { jr.get(l_px) }, fn(jv) { jr.set(l_px, jv) }, 1, True) Nil }, fn() {
                        let l_dx = jr.cell(jr.as_d(jr.add(jr.to_d(jr.sub(jr.get(l_px), l_cx)), jr.JDouble(0.5))))
                        let l_dy = jr.cell(jr.as_d(jr.add(jr.to_d(jr.sub(jr.get(l_py), l_cy)), jr.JDouble(0.5))))
                        let l_sx = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.mul(jr.add(jr.JDouble(0.5), jr.div(jr.add(jr.mul(jr.get(l_dx), l_cos), jr.mul(jr.get(l_dy), l_sin)), jr.to_d(l_w))), jr.to_d(jr.get_field(this, "textureWidth")))])))
                        let l_sy = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.mul(jr.add(jr.JDouble(0.5), jr.div(jr.sub(jr.mul(jr.get(l_dy), l_cos), jr.mul(jr.get(l_dx), l_sin)), jr.to_d(l_h))), jr.to_d(jr.get_field(this, "textureHeight")))])))
                        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_sx, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_sy, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_sx, jr.get_field(this, "textureWidth")) }) { True -> jr.JBool(True) False -> jr.ge(l_sy, jr.get_field(this, "textureHeight")) }) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        let l_sample = jr.as_i(jr.aget(jr.get_field(this, "texture"), jr.add(jr.mul(l_sy, jr.get_field(this, "textureWidth")), l_sx)))
                        jr.call(this, "blend_5", [jr.add(jr.mul(jr.get(l_py), l_stride), jr.get(l_px)), jr.div(jr.mul(l_alpha, jr.ushr(l_sample, jr.JInt(24))), jr.JInt(255)), jr.div(jr.mul(l_red, jr.band(jr.ushr(l_sample, jr.JInt(16)), jr.JInt(255))), jr.JInt(255)), jr.div(jr.mul(l_green, jr.band(jr.ushr(l_sample, jr.JInt(8)), jr.JInt(255))), jr.JInt(255)), jr.div(jr.mul(l_blue, jr.band(l_sample, jr.JInt(255))), jr.JInt(255))])
                        Nil
                    })
                        Nil
                    }
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> {
                let l_ox = jr.as_i(jr.sub(l_cx, jr.div(l_w, jr.JInt(2))))
                let l_oy = jr.as_i(jr.sub(l_cy, jr.div(l_h, jr.JInt(2))))
                {
                    let l_py = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_oy])))
                    jr.for_simple(fn() { jr.lt(jr.get(l_py), jr.call_static("Math", "min_2", [l_rows, jr.add(l_oy, l_h)])) }, fn() { jr.incr(fn() { jr.get(l_py) }, fn(jv) { jr.set(l_py, jv) }, 1, True) Nil }, fn() {
                    let l_sy = jr.as_i(jr.div(jr.mul(jr.sub(jr.get(l_py), l_oy), jr.get_field(this, "textureHeight")), l_h))
                    {
                        let l_px = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_ox])))
                        jr.for_simple(fn() { jr.lt(jr.get(l_px), jr.call_static("Math", "min_2", [l_stride, jr.add(l_ox, l_w)])) }, fn() { jr.incr(fn() { jr.get(l_px) }, fn(jv) { jr.set(l_px, jv) }, 1, True) Nil }, fn() {
                        let l_sample = jr.as_i(jr.aget(jr.get_field(this, "texture"), jr.add(jr.mul(l_sy, jr.get_field(this, "textureWidth")), jr.div(jr.mul(jr.sub(jr.get(l_px), l_ox), jr.get_field(this, "textureWidth")), l_w))))
                        jr.call(this, "blend_5", [jr.add(jr.mul(jr.get(l_py), l_stride), jr.get(l_px)), jr.div(jr.mul(l_alpha, jr.ushr(l_sample, jr.JInt(24))), jr.JInt(255)), jr.div(jr.mul(l_red, jr.band(jr.ushr(l_sample, jr.JInt(16)), jr.JInt(255))), jr.JInt(255)), jr.div(jr.mul(l_green, jr.band(jr.ushr(l_sample, jr.JInt(8)), jr.JInt(255))), jr.JInt(255)), jr.div(jr.mul(l_blue, jr.band(l_sample, jr.JInt(255))), jr.JInt(255))])
                        Nil
                    })
                        Nil
                    }
                    Nil
                })
                    Nil
                }
                Nil
            }
            }
            }
            }
            Nil
        })
            Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_length) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_pixel = jr.as_i(jr.aget(jr.get_field(this, "pixels"), jr.get(l_i)))
            let l_alpha = jr.as_i(jr.ushr(l_pixel, jr.JInt(24)))
            case jr.truth(case jr.truth(jr.gt(l_alpha, jr.JInt(0))) { True -> jr.lt(l_alpha, jr.JInt(255)) False -> jr.JBool(False) }) {
                True -> {
                jr.aset(jr.get_field(this, "pixels"), jr.get(l_i), jr.as_i(jr.bor(jr.bor(jr.bor(jr.shl(l_alpha, jr.JInt(24)), jr.shl(jr.div(jr.mul(jr.band(jr.ushr(l_pixel, jr.JInt(16)), jr.JInt(255)), jr.JInt(255)), l_alpha), jr.JInt(16))), jr.shl(jr.div(jr.mul(jr.band(jr.ushr(l_pixel, jr.JInt(8)), jr.JInt(255)), jr.JInt(255)), l_alpha), jr.JInt(8))), jr.div(jr.mul(jr.band(l_pixel, jr.JInt(255)), jr.JInt(255)), l_alpha))))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), l_stride, jr.add(l_x, jr.get(l_left)), jr.add(l_y, jr.get(l_top)), l_stride, l_rows, jr.JBool(True)])
        jr.JNull
    })
}

fn c1_jinit30(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_capacity, l_tank, l_flow, l_auto_destroy, l_radius, l_from_angle, l_to_angle, l_min_force, l_max_force, l_min_life, l_max_life, l_gravity_x, l_gravity_y, l_start, l_end, l_additive, l_line, l_width, l_height, l_initial_size, l_final_size, l_resource] = jargs
    let l_capacity = jr.as_i(l_capacity)
    let l_tank = jr.as_i(l_tank)
    let l_flow = jr.as_d(l_flow)
    let l_radius = jr.as_d(l_radius)
    let l_from_angle = jr.as_d(l_from_angle)
    let l_to_angle = jr.as_d(l_to_angle)
    let l_min_force = jr.as_d(l_min_force)
    let l_max_force = jr.as_d(l_max_force)
    let l_min_life = jr.as_d(l_min_life)
    let l_max_life = jr.as_d(l_max_life)
    let l_gravity_x = jr.as_d(l_gravity_x)
    let l_gravity_y = jr.as_d(l_gravity_y)
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    let l_initial_size = jr.as_d(l_initial_size)
    let l_final_size = jr.as_d(l_final_size)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "particles", jr.new_array("L", 1, [jr.call_static("Math", "max_2", [jr.JInt(1), l_capacity])]))
        jr.set_field(this, "flow", jr.as_d(l_flow))
        jr.set_field(this, "autoDestroy", l_auto_destroy)
        jr.set_field(this, "radius", jr.as_d(l_radius))
        jr.set_field(this, "angle", jr.as_d(l_from_angle))
        jr.set_field(this, "arc", jr.as_d(jr.sub(l_to_angle, l_from_angle)))
        jr.set_field(this, "force", jr.as_d(l_min_force))
        jr.set_field(this, "forceRange", jr.as_d(jr.sub(l_max_force, l_min_force)))
        jr.set_field(this, "lifetime", jr.as_d(l_min_life))
        jr.set_field(this, "lifeRange", jr.as_d(jr.sub(l_max_life, l_min_life)))
        jr.set_field(this, "gravityX", jr.as_d(l_gravity_x))
        jr.set_field(this, "gravityY", jr.as_d(l_gravity_y))
        jr.set_field(this, "start", l_start)
        jr.set_field(this, "end", l_end)
        jr.set_field(this, "additive", l_additive)
        jr.set_field(this, "line", l_line)
        jr.set_field(this, "width", jr.as_d(l_width))
        jr.set_field(this, "height", jr.as_d(l_height))
        jr.set_field(this, "initialSize", jr.as_d(jr.mul(l_initial_size, jr.JDouble(0.01))))
        jr.set_field(this, "sizeChange", jr.as_d(jr.mul(jr.sub(l_final_size, l_initial_size), jr.JDouble(0.01))))
        case jr.truth(case jr.truth(jr.not(l_line)) { True -> jr.not(jr.call(l_resource, "isEmpty_0", [])) False -> jr.JBool(False) }) {
            True -> {
            let l_image = jr.call_static("GDWorldImage", "load_1", [l_resource])
            jr.set_field(this, "textureWidth", jr.as_i(jr.call(l_image, "getWidth_0", [])))
            jr.set_field(this, "textureHeight", jr.as_i(jr.call(l_image, "getHeight_0", [])))
            jr.set_field(this, "texture", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "textureWidth"), jr.get_field(this, "textureHeight"))]))
            jr.call(l_image, "getRGB_7", [jr.get_field(this, "texture"), jr.JInt(0), jr.get_field(this, "textureWidth"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "textureWidth"), jr.get_field(this, "textureHeight")])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "remaining", jr.as_i(l_tank))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDParticleEmitter",
        "org.allbinary.game.layer.GDParticleEmitter",
        "Object",
        [],
        False,
        [#("particles", jr.JNull), #("random", jr.JNull), #("count", jr.JInt(0)), #("remaining", jr.JInt(0)), #("credit", jr.JDouble(0.0)), #("flow", jr.JDouble(0.0)), #("autoDestroy", jr.JBool(False)), #("radius", jr.JDouble(0.0)), #("angle", jr.JDouble(0.0)), #("arc", jr.JDouble(0.0)), #("force", jr.JDouble(0.0)), #("forceRange", jr.JDouble(0.0)), #("lifetime", jr.JDouble(0.0)), #("lifeRange", jr.JDouble(0.0)), #("gravityX", jr.JDouble(0.0)), #("gravityY", jr.JDouble(0.0)), #("start", jr.JNull), #("end", jr.JNull), #("additive", jr.JBool(False)), #("line", jr.JBool(False)), #("width", jr.JDouble(0.0)), #("height", jr.JDouble(0.0)), #("initialSize", jr.JDouble(0.0)), #("sizeChange", jr.JDouble(0.0)), #("texture", jr.JNull), #("textureWidth", jr.JInt(0)), #("textureHeight", jr.JInt(0)), #("pixels", jr.JNull), #("disk", jr.JBool(False)), #("minSpin", jr.JDouble(0.0)), #("spinRange", jr.JDouble(0.0))],
        [],
        [
            jr.Method("configureRendering_3", ["boolean", "double", "double"], False, c1_m34__configurerendering), 
            jr.Method("size_0", [], False, c1_m35__size), 
            jr.Method("emit_0", [], False, c1_m36__emit), 
            jr.Method("step_1", ["long"], False, c1_m37__step), 
            jr.Method("channel_2", ["int", "double"], False, c1_m38__channel), 
            jr.Method("blend_5", ["int", "int", "int", "int", "int"], False, c1_m39__blend), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m40__paint), 
            jr.Method("jinit_22", ["int", "int", "double", "boolean", "double", "double", "double", "double", "double", "double", "double", "double", "double", "intArr", "intArr", "boolean", "boolean", "double", "double", "double", "double", "String"], False, c1_jinit30)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDParticleEmitter$Particle

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDParticleEmitter$Particle",
        "org.allbinary.game.layer.GDParticleEmitter$Particle",
        "Object",
        [],
        False,
        [#("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("vx", jr.JDouble(0.0)), #("vy", jr.JDouble(0.0)), #("age", jr.JDouble(0.0)), #("life", jr.JDouble(0.0)), #("spin", jr.JDouble(0.0)), #("bearing", jr.JDouble(0.0))],
        [],
        [
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

