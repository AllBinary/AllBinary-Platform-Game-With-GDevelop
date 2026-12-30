// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDNoise2D

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "permutation", jr.new_array("I", 1, [jr.JInt(256)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDNoise2D", "SKEW", jr.as_d(jr.div(jr.sub(jr.call_static("Math", "sqrt_1", [jr.JInt(3)]), jr.JDouble(1.0)), jr.JDouble(2.0))))
    jr.set_static("GDNoise2D", "UNSKEW", jr.as_d(jr.div(jr.sub(jr.JDouble(3.0), jr.call_static("Math", "sqrt_1", [jr.JInt(3)])), jr.JDouble(6.0))))
    jr.set_static("GDNoise2D", "X", jr.array_of("I", [jr.JInt(1), jr.JInt(-1), jr.JInt(1), jr.JInt(-1), jr.JInt(1), jr.JInt(-1), jr.JInt(1), jr.JInt(-1), jr.JInt(0), jr.JInt(0), jr.JInt(0), jr.JInt(0)]))
    jr.set_static("GDNoise2D", "Y", jr.array_of("I", [jr.JInt(1), jr.JInt(1), jr.JInt(-1), jr.JInt(-1), jr.JInt(0), jr.JInt(0), jr.JInt(0), jr.JInt(0), jr.JInt(1), jr.JInt(-1), jr.JInt(1), jr.JInt(-1)]))
    jr.JNull
}

fn c1_m8__seed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "seed"))
}

fn c1_m9__setseed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_seed] = jargs
    let l_seed = jr.as_i(l_seed)
        jr.set_field(this, "seed", jr.as_i(l_seed))
        let l_random = jr.new("Random", [l_seed])
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "permutation"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_j = jr.as_i(jr.call(l_random, "nextInt_1", [jr.add(jr.get(l_i), jr.JInt(1))]))
            jr.aset(jr.get_field(this, "permutation"), jr.get(l_i), jr.as_i(jr.aget(jr.get_field(this, "permutation"), l_j)))
            jr.aset(jr.get_field(this, "permutation"), l_j, jr.as_i(jr.get(l_i)))
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m10__contribution(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_i, l_j, l_x, l_y] = jargs
    let l_i = jr.as_i(l_i)
    let l_j = jr.as_i(l_j)
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.method(fn() {
            let l_weight = jr.as_d(jr.sub(jr.sub(jr.JDouble(0.5), jr.mul(l_x, l_x)), jr.mul(l_y, l_y)))
            case jr.truth(jr.le(l_weight, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_gradient = jr.as_i(jr.rem(jr.aget(jr.get_field(this, "permutation"), jr.band(jr.add(l_i, jr.aget(jr.get_field(this, "permutation"), jr.band(l_j, jr.JInt(255)))), jr.JInt(255))), jr.alen(jr.get_static("GDNoise2D", "X"))))
            let l_square = jr.as_d(jr.mul(l_weight, l_weight))
            jr.ret(jr.as_d(jr.mul(jr.mul(l_square, l_square), jr.add(jr.mul(l_x, jr.aget(jr.get_static("GDNoise2D", "X"), l_gradient)), jr.mul(l_y, jr.aget(jr.get_static("GDNoise2D", "Y"), l_gradient))))))
        jr.JNull
    })
}

fn c1_m11__value(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        let l_skew = jr.as_d(jr.mul(jr.add(l_x, l_y), jr.get_static("GDNoise2D", "SKEW")))
        let l_i = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.add(l_x, l_skew)])))
        let l_j = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.add(l_y, l_skew)])))
        let l_unskew = jr.as_d(jr.mul(jr.to_d(jr.add(l_i, l_j)), jr.get_static("GDNoise2D", "UNSKEW")))
        let l_a = jr.as_d(jr.add(jr.sub(l_x, jr.to_d(l_i)), l_unskew))
        let l_b = jr.as_d(jr.add(jr.sub(l_y, jr.to_d(l_j)), l_unskew))
        let l_step_x = jr.as_i(case jr.truth(jr.gt(l_a, l_b)) { True -> jr.JInt(1) False -> jr.JInt(0) })
        let l_step_y = jr.as_i(jr.sub(jr.JInt(1), l_step_x))
        let l_far = jr.as_d(jr.sub(jr.mul(jr.JDouble(2.0), jr.get_static("GDNoise2D", "UNSKEW")), jr.JDouble(1.0)))
        let l_total = jr.as_d(jr.add(jr.add(jr.call(this, "contribution_4", [l_i, l_j, l_a, l_b]), jr.call(this, "contribution_4", [jr.add(l_i, l_step_x), jr.add(l_j, l_step_y), jr.add(jr.sub(l_a, jr.to_d(l_step_x)), jr.get_static("GDNoise2D", "UNSKEW")), jr.add(jr.sub(l_b, jr.to_d(l_step_y)), jr.get_static("GDNoise2D", "UNSKEW"))])), jr.call(this, "contribution_4", [jr.add(l_i, jr.JInt(1)), jr.add(l_j, jr.JInt(1)), jr.add(l_a, l_far), jr.add(l_b, l_far)])))
    jr.as_d(jr.call_static("Math", "max_2", [jr.JDouble(-1.0), jr.call_static("Math", "min_2", [jr.JDouble(1.0), jr.mul(jr.JDouble(70.0), l_total)])]))
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(this, "setSeed_1", [jr.JInt(0)])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDNoise2D",
        "org.allbinary.game.canvas.GDNoise2D",
        "Object",
        [],
        False,
        [#("permutation", jr.JNull), #("seed", jr.JInt(0))],
        [#("SKEW", jr.JDouble(0.0)), #("UNSKEW", jr.JDouble(0.0)), #("X", jr.JNull), #("Y", jr.JNull)],
        [
            jr.Method("seed_0", [], False, c1_m8__seed), 
            jr.Method("setSeed_1", ["int"], False, c1_m9__setseed), 
            jr.Method("contribution_4", ["int", "int", "double", "double"], False, c1_m10__contribution), 
            jr.Method("value_2", ["double", "double"], False, c1_m11__value), 
            jr.Method("jinit_0", [], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

