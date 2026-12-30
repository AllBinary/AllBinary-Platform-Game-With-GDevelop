// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDLightMap

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lights", jr.new("ArrayList", []))
    jr.set_field(this, "obstacles", jr.new("ArrayList", []))
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "colors", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDLightMap", "NONE", jr.new("GDLightMap", []))
    jr.set_static("GDLightMap", "ANGLE", jr.as_d(jr.div(jr.mul(jr.JDouble(2.0), jr.get_static("Math", "PI")), jr.to_d(jr.get_static("GDLightMap", "RAYS")))))
    jr.JNull
}

fn c1_m12__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "ready", jr.JBool(False))
        jr.call(jr.get_field(this, "lights"), "clear_0", [])
        jr.call(jr.get_field(this, "obstacles"), "clear_0", [])
        jr.set_field(this, "width", jr.JInt(0))
    jr.JNull
}

fn c1_m13__initialized(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.gt(jr.get_field(this, "width"), jr.JInt(0))
}

fn c1_m14__begin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_red, l_green, l_blue] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_red = jr.as_i(l_red)
    let l_green = jr.as_i(l_green)
    let l_blue = jr.as_i(l_blue)
        jr.set_field(this, "width", l_width)
        jr.set_field(this, "height", l_height)
        jr.set_field(this, "ambient", jr.as_i(jr.bor(jr.bor(jr.shl(l_red, jr.JInt(16)), jr.shl(l_green, jr.JInt(8))), l_blue)))
        jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(l_width, l_height)]))
        jr.set_field(this, "colors", jr.new_array("I", 1, [jr.mul(l_width, l_height)]))
    jr.JNull
}

fn c1_m15__addlight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_radius, l_red, l_green, l_blue, l_texture] = jargs
    let l_radius = jr.as_i(l_radius)
    let l_red = jr.as_i(l_red)
    let l_green = jr.as_i(l_green)
    let l_blue = jr.as_i(l_blue)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(jr.call(jr.get_field(this, "lights"), "isEmpty_0", [])) {
                True -> {
                jr.set_field(l_layer, "lightMap", this)
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "lights"), "add_1", [jr.new("GDLightMap$Light", [l_layer, l_radius, l_red, l_green, l_blue, l_texture])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m16__addobstacle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_width, l_height, l_points] = jargs
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "obstacles"), "add_1", [jr.new("GDLightMap$Obstacle", [jr.call(l_layers, "get_1", [jr.get(l_i)]), l_width, l_height, l_points])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m17__finish(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "ready", jr.JBool(True))
    jr.JNull
}

fn c1_m18__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "ready"))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "width"), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.call_static("GDCameraProjection", "getInstance_0", []), "readFrame_4", [l_graphics, jr.get_field(this, "pixels"), jr.get_field(this, "width"), jr.get_field(this, "height")])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call_static("Arrays", "fill_2", [jr.get_field(this, "colors"), jr.get_field(this, "ambient")])
            jr.for_each_simple(jr.get_field(this, "obstacles"), fn(l_obstacle) { {
            jr.call(l_obstacle, "update_0", [])
            Nil
        } })
            jr.for_each("", jr.get_field(this, "lights"), fn(l_light) { {
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(l_light, "layer"), "isVisible_0", []))) { True -> jr.JBool(True) False -> jr.not(jr.get_field(jr.get_field(l_light, "layer"), "sceneLayerVisible")) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_radius = jr.as_i(jr.get_field(l_light, "radius"))
            jr.call_static("Arrays", "fill_2", [jr.get_field(l_light, "reach"), jr.mul(l_radius, l_radius)])
            jr.for_each_simple(jr.get_field(this, "obstacles"), fn(l_obstacle) { {
                case jr.truth(case jr.truth(jr.call(jr.get_field(l_obstacle, "layer"), "isVisible_0", [])) { True -> jr.get_field(jr.get_field(l_obstacle, "layer"), "sceneLayerVisible") False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_light, "shadow_1", [jr.get_field(l_obstacle, "world")])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            let l_cx = jr.as_i(jr.call(jr.get_field(l_light, "layer"), "getXP_0", []))
            let l_cy = jr.as_i(jr.call(jr.get_field(l_light, "layer"), "getYP_0", []))
            let l_angle = jr.as_i(case jr.truth(jr.get_field(l_light, "textured")) { True -> jr.call(jr.get_field(jr.get_field(l_light, "layer"), "gdObject"), "Angle_0", []) False -> jr.JInt(0) })
            let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [l_angle])]))
            let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [l_angle])]))
            let l_right = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_cx, l_radius), jr.get_field(this, "width")]))
            let l_bottom = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_cy, l_radius), jr.get_field(this, "height")]))
            let l_left = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(l_cx, l_radius)]))
            {
                let l_y = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(l_cy, l_radius)])))
                jr.for_simple(fn() { jr.lt(jr.get(l_y), l_bottom) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
                let l_dy = jr.as_i(jr.sub(jr.get(l_y), l_cy))
                let l_index = jr.cell(jr.as_i(jr.add(jr.mul(jr.get(l_y), jr.get_field(this, "width")), l_left)))
                let l_sample = jr.cell(jr.as_i(jr.add(jr.sub(jr.add(jr.mul(jr.mul(jr.add(l_dy, l_radius), l_radius), jr.JInt(2)), l_left), l_cx), l_radius)))
                {
                    let l_x = jr.cell(jr.as_i(l_left))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_x), l_right) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) jr.incr(fn() { jr.get(l_sample) }, fn(jv) { jr.set(l_sample, jv) }, 1, True) Nil }, fn() {
                    let l_dx = jr.as_i(jr.sub(jr.get(l_x), l_cx))
                    let l_rgb = jr.cell(jr.as_i(jr.JInt(0)))
                    case jr.truth(jr.eq(l_angle, jr.JInt(0))) {
                        True -> {
                        jr.set(l_rgb, jr.as_i(jr.aget(jr.get_field(l_light, "tint"), jr.get(l_sample))))
                        Nil
                    }
                        False -> {
                        let l_u = jr.as_i(jr.add(l_radius, jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(jr.to_d(l_dx), l_cos), jr.mul(jr.to_d(l_dy), l_sin))]))))
                        let l_v = jr.as_i(jr.add(l_radius, jr.to_i(jr.call_static("Math", "round_1", [jr.sub(jr.mul(jr.to_d(l_dy), l_cos), jr.mul(jr.to_d(l_dx), l_sin))]))))
                        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_u, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_v, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_u, jr.mul(l_radius, jr.JInt(2))) }) { True -> jr.JBool(True) False -> jr.ge(l_v, jr.mul(l_radius, jr.JInt(2))) }) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        jr.set(l_rgb, jr.as_i(jr.aget(jr.get_field(l_light, "tint"), jr.add(jr.mul(jr.mul(l_v, l_radius), jr.JInt(2)), l_u))))
                        Nil
                    }
                    }
                    case jr.truth(case jr.truth(jr.eq(jr.get(l_rgb), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.gt(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)), jr.aget(jr.get_field(l_light, "reach"), jr.aget(jr.get_field(l_light, "ray"), jr.get(l_sample)))) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_old = jr.as_i(jr.aget(jr.get_field(this, "colors"), jr.get(l_index)))
                    jr.aset(jr.get_field(this, "colors"), jr.get(l_index), jr.as_i(jr.bor(jr.bor(jr.shl(jr.call_static("Math", "min_2", [jr.JInt(255), jr.add(jr.shr(l_old, jr.JInt(16)), jr.shr(jr.get(l_rgb), jr.JInt(16)))]), jr.JInt(16)), jr.shl(jr.call_static("Math", "min_2", [jr.JInt(255), jr.add(jr.band(jr.shr(l_old, jr.JInt(8)), jr.JInt(255)), jr.band(jr.shr(jr.get(l_rgb), jr.JInt(8)), jr.JInt(255)))]), jr.JInt(8))), jr.call_static("Math", "min_2", [jr.JInt(255), jr.add(jr.band(l_old, jr.JInt(255)), jr.band(jr.get(l_rgb), jr.JInt(255)))]))))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            Nil
        } })
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.alen(jr.get_field(this, "pixels"))) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_pixel = jr.as_i(jr.aget(jr.get_field(this, "pixels"), jr.get(l_index)))
            let l_color = jr.as_i(jr.aget(jr.get_field(this, "colors"), jr.get(l_index)))
            jr.aset(jr.get_field(this, "pixels"), jr.get(l_index), jr.as_i(jr.bor(jr.bor(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.shl(jr.div(jr.mul(jr.band(jr.shr(l_pixel, jr.JInt(16)), jr.JInt(255)), jr.shr(l_color, jr.JInt(16))), jr.JInt(255)), jr.JInt(16))), jr.shl(jr.div(jr.mul(jr.band(jr.shr(l_pixel, jr.JInt(8)), jr.JInt(255)), jr.band(jr.shr(l_color, jr.JInt(8)), jr.JInt(255))), jr.JInt(255)), jr.JInt(8))), jr.div(jr.mul(jr.band(l_pixel, jr.JInt(255)), jr.band(l_color, jr.JInt(255))), jr.JInt(255)))))
            Nil
        })
            Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JBool(False)])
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
        "GDLightMap",
        "org.allbinary.game.layer.GDLightMap",
        "Object",
        [],
        False,
        [#("lights", jr.JNull), #("obstacles", jr.JNull), #("pixels", jr.JNull), #("colors", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("ambient", jr.JInt(0)), #("ready", jr.JBool(False))],
        [#("NONE", jr.JNull), #("RAYS", jr.as_i(jr.JInt(1024))), #("ANGLE", jr.JDouble(0.0))],
        [
            jr.Method("reset_0", [], False, c1_m12__reset), 
            jr.Method("initialized_0", [], False, c1_m13__initialized), 
            jr.Method("begin_5", ["int", "int", "int", "int", "int"], False, c1_m14__begin), 
            jr.Method("addLight_6", ["BasicArrayList", "int", "int", "int", "int", "String"], False, c1_m15__addlight), 
            jr.Method("addObstacle_4", ["BasicArrayList", "double", "double", "doubleArr"], False, c1_m16__addobstacle), 
            jr.Method("finish_0", [], False, c1_m17__finish), 
            jr.Method("paint_1", ["Graphics"], False, c1_m18__paint), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDLightMap$Light

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "reach", jr.new_array("D", 1, [jr.get_static("GDLightMap", "RAYS")]))
    jr.set_field(this, "dx", jr.new_array("D", 1, [jr.get_static("GDLightMap", "RAYS")]))
    jr.set_field(this, "dy", jr.new_array("D", 1, [jr.get_static("GDLightMap", "RAYS")]))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m10__shadow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_points] = jargs
            let l_x = jr.as_i(jr.call(jr.get_field(this, "layer"), "getXP_0", []))
            let l_y = jr.as_i(jr.call(jr.get_field(this, "layer"), "getYP_0", []))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_points)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
                let l_j = jr.as_i(jr.rem(jr.add(jr.get(l_i), jr.JInt(2)), jr.alen(l_points)))
                let l_ax = jr.as_d(jr.sub(jr.aget(l_points, jr.get(l_i)), jr.to_d(l_x)))
                let l_ay = jr.as_d(jr.sub(jr.aget(l_points, jr.add(jr.get(l_i), jr.JInt(1))), jr.to_d(l_y)))
                let l_ex = jr.as_d(jr.sub(jr.aget(l_points, l_j), jr.aget(l_points, jr.get(l_i))))
                let l_ey = jr.as_d(jr.sub(jr.aget(l_points, jr.add(l_j, jr.JInt(1))), jr.aget(l_points, jr.add(jr.get(l_i), jr.JInt(1)))))
                let l_cross = jr.as_d(jr.sub(jr.mul(l_ax, l_ey), jr.mul(l_ay, l_ex)))
                {
                    let l_ray_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_ray_index), jr.get_static("GDLightMap", "RAYS")) }, fn() { jr.incr(fn() { jr.get(l_ray_index) }, fn(jv) { jr.set(l_ray_index, jv) }, 1, True) Nil }, fn() {
                    let l_determinant = jr.as_d(jr.sub(jr.mul(jr.aget(jr.get_field(this, "dx"), jr.get(l_ray_index)), l_ey), jr.mul(jr.aget(jr.get_field(this, "dy"), jr.get(l_ray_index)), l_ex)))
                    case jr.truth(jr.lt(jr.call_static("Math", "abs_1", [l_determinant]), jr.JDouble(0.000001))) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_distance = jr.as_d(jr.div(l_cross, l_determinant))
                    case jr.truth(case jr.truth(jr.lt(l_distance, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.ge(jr.mul(l_distance, l_distance), jr.aget(jr.get_field(this, "reach"), jr.get(l_ray_index))) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_position = jr.as_d(jr.div(jr.sub(jr.mul(l_ax, jr.aget(jr.get_field(this, "dy"), jr.get(l_ray_index))), jr.mul(l_ay, jr.aget(jr.get_field(this, "dx"), jr.get(l_ray_index)))), l_determinant))
                    case jr.truth(case jr.truth(jr.ge(l_position, jr.JDouble(0.0))) { True -> jr.le(l_position, jr.JDouble(1.0)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.aset(jr.get_field(this, "reach"), jr.get(l_ray_index), jr.as_d(jr.mul(l_distance, l_distance)))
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
    jr.JNull
}

fn c2_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_radius, l_red, l_green, l_blue, l_texture] = jargs
    let l_radius = jr.as_i(l_radius)
    let l_red = jr.as_i(l_red)
    let l_green = jr.as_i(l_green)
    let l_blue = jr.as_i(l_blue)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "layer", l_layer)
            jr.set_field(this, "textured", jr.not(jr.call(l_texture, "isEmpty_0", [])))
            jr.set_field(this, "radius", jr.as_i(l_radius))
            let l_side = jr.as_i(jr.mul(l_radius, jr.JInt(2)))
            jr.set_field(this, "tint", jr.new_array("I", 1, [jr.mul(l_side, l_side)]))
            jr.set_field(this, "ray", jr.new_array("S", 1, [jr.mul(l_side, l_side)]))
            let l_width = jr.cell(jr.as_i(jr.JInt(1)))
            let l_height = jr.cell(jr.as_i(jr.JInt(1)))
            let l_source = jr.cell(jr.array_of("I", [jr.JInt(-1)]))
            case jr.truth(jr.not(jr.call(l_texture, "isEmpty_0", []))) {
                True -> {
                let l_image = jr.call_static("GDWorldImage", "load_1", [l_texture])
                jr.set(l_width, jr.as_i(jr.call(l_image, "getWidth_0", [])))
                jr.set(l_height, jr.as_i(jr.call(l_image, "getHeight_0", [])))
                jr.set(l_source, jr.new_array("I", 1, [jr.mul(jr.get(l_width), jr.get(l_height))]))
                jr.call(l_image, "getRGB_7", [jr.get(l_source), jr.JInt(0), jr.get(l_width), jr.JInt(0), jr.JInt(0), jr.get(l_width), jr.get(l_height)])
                Nil
            }
                False -> Nil
            }
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get_static("GDLightMap", "RAYS")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.get_field(this, "dx"), jr.get(l_i), jr.as_d(jr.call_static("Math", "cos_1", [jr.mul(jr.to_d(jr.get(l_i)), jr.get_static("GDLightMap", "ANGLE"))])))
                jr.aset(jr.get_field(this, "dy"), jr.get(l_i), jr.as_d(jr.call_static("Math", "sin_1", [jr.mul(jr.to_d(jr.get(l_i)), jr.get_static("GDLightMap", "ANGLE"))])))
                Nil
            })
                Nil
            }
            {
                let l_y = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_y), l_side) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
                {
                    let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_x), l_side) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                    let l_index = jr.as_i(jr.add(jr.mul(jr.get(l_y), l_side), jr.get(l_x)))
                    let l_distance = jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(jr.get(l_x), l_radius), jr.sub(jr.get(l_y), l_radius)]))
                    case jr.truth(jr.ge(l_distance, jr.to_d(l_radius))) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_angle = jr.as_d(jr.call_static("Math", "atan2_2", [jr.sub(jr.get(l_y), l_radius), jr.sub(jr.get(l_x), l_radius)]))
                    jr.aset(jr.get_field(this, "ray"), l_index, jr.as_s(jr.to_s(jr.band(jr.to_i(jr.call_static("Math", "round_1", [jr.div(l_angle, jr.get_static("GDLightMap", "ANGLE"))])), jr.sub(jr.get_static("GDLightMap", "RAYS"), jr.JInt(1))))))
                    let l_pixel = jr.as_i(jr.aget(jr.get(l_source), jr.add(jr.mul(jr.div(jr.mul(jr.get(l_y), jr.get(l_height)), l_side), jr.get(l_width)), jr.div(jr.mul(jr.get(l_x), jr.get(l_width)), l_side))))
                    let l_strength = jr.as_d(jr.div(jr.mul(jr.mul(jr.sub(jr.JDouble(1.0), jr.div(l_distance, jr.to_d(l_radius))), jr.to_d(jr.ushr(l_pixel, jr.JInt(24)))), jr.to_d(jr.band(l_pixel, jr.JInt(255)))), jr.JDouble(65025.0)))
                    jr.aset(jr.get_field(this, "tint"), l_index, jr.as_i(jr.bor(jr.bor(jr.shl(jr.to_i(jr.mul(jr.to_d(l_red), l_strength)), jr.JInt(16)), jr.shl(jr.to_i(jr.mul(jr.to_d(l_green), l_strength)), jr.JInt(8))), jr.to_i(jr.mul(jr.to_d(l_blue), l_strength)))))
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
        "GDLightMap$Light",
        "org.allbinary.game.layer.GDLightMap$Light",
        "Object",
        [],
        False,
        [#("layer", jr.JNull), #("textured", jr.JBool(False)), #("radius", jr.JInt(0)), #("tint", jr.JNull), #("ray", jr.JNull), #("reach", jr.JNull), #("dx", jr.JNull), #("dy", jr.JNull)],
        [],
        [
            jr.Method("shadow_1", ["doubleArr"], False, c2_m10__shadow), 
            jr.Method("jinit_6", ["GDGameLayer", "int", "int", "int", "int", "String"], False, c2_jinit9)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDLightMap$Obstacle

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m7__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_angle = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(jr.get_field(jr.get_field(this, "layer"), "gdObject"), "Angle_0", [])]))
            let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [l_angle]))
            let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [l_angle]))
            let l_w = jr.as_i(jr.get_field(jr.get_field(jr.get_field(this, "layer"), "gdObject"), "width"))
            let l_h = jr.as_i(jr.get_field(jr.get_field(jr.get_field(this, "layer"), "gdObject"), "height"))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "vertices"))) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
                let l_x = jr.as_d(jr.mul(jr.sub(jr.div(jr.aget(jr.get_field(this, "vertices"), jr.get(l_i)), jr.get_field(this, "width")), jr.JDouble(0.5)), l_w))
                let l_y = jr.as_d(jr.mul(jr.sub(jr.div(jr.aget(jr.get_field(this, "vertices"), jr.add(jr.get(l_i), jr.JInt(1))), jr.get_field(this, "height")), jr.JDouble(0.5)), l_h))
                jr.aset(jr.get_field(this, "world"), jr.get(l_i), jr.as_d(jr.sub(jr.add(jr.add(jr.call(jr.get_field(this, "layer"), "getXP_0", []), jr.mul(jr.to_d(l_w), jr.JDouble(0.5))), jr.mul(l_cos, l_x)), jr.mul(l_sin, l_y))))
                jr.aset(jr.get_field(this, "world"), jr.add(jr.get(l_i), jr.JInt(1)), jr.as_d(jr.add(jr.add(jr.add(jr.call(jr.get_field(this, "layer"), "getYP_0", []), jr.mul(jr.to_d(l_h), jr.JDouble(0.5))), jr.mul(l_sin, l_x)), jr.mul(l_cos, l_y))))
                Nil
            })
                Nil
            }
    jr.JNull
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_width, l_height, l_vertices] = jargs
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "layer", l_layer)
            jr.set_field(this, "width", l_width)
            jr.set_field(this, "height", l_height)
            jr.set_field(this, "vertices", l_vertices)
            jr.set_field(this, "world", jr.new_array("D", 1, [jr.alen(l_vertices)]))
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDLightMap$Obstacle",
        "org.allbinary.game.layer.GDLightMap$Obstacle",
        "Object",
        [],
        False,
        [#("layer", jr.JNull), #("vertices", jr.JNull), #("world", jr.JNull), #("width", jr.JDouble(0.0)), #("height", jr.JDouble(0.0))],
        [],
        [
            jr.Method("update_0", [], False, c3_m7__update), 
            jr.Method("jinit_4", ["GDGameLayer", "double", "double", "doubleArr"], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
    )
}

