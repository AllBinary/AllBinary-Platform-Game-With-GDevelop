// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDTopDownMotion

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "motions", jr.new("WeakHashMap", []))
    jr.set_field(this, "bounds", jr.new("HashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "motions"), "clear_0", [])
        jr.call(jr.get_field(this, "bounds"), "clear_0", [])
    jr.JNull
}

fn c1_m5__grid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_cell_size, l_offset_x, l_offset_y] = jargs
    let l_cell_size = jr.as_i(l_cell_size)
    let l_offset_x = jr.as_i(l_offset_x)
    let l_offset_y = jr.as_i(l_offset_y)
        let l_motion = jr.call(this, "motion_1", [l_layer])
        jr.set_field(l_motion, "cellSize", l_cell_size)
        jr.set_field(l_motion, "offsetX", l_offset_x)
        jr.set_field(l_motion, "offsetY", l_offset_y)
    jr.JNull
}

fn c1_m6__usesgrid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    case jr.truth(jr.call(jr.get_field(this, "motions"), "containsKey_1", [l_layer])) { True -> jr.gt(jr.get_field(jr.call(jr.get_field(this, "motions"), "get_1", [l_layer]), "cellSize"), jr.JInt(0)) False -> jr.JBool(False) }
}

fn c1_m7__velocity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_horizontal] = jargs
        let l_motion = jr.call(this, "motion_1", [l_layer])
    jr.as_d(case jr.truth(l_horizontal) { True -> jr.get_field(l_motion, "vx") False -> jr.get_field(l_motion, "vy") })
}

fn c1_m8__angle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.get_field(jr.call(this, "motion_1", [l_layer]), "movementAngle"))
}

fn c1_m9__stoppingcell(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position, l_speed, l_deceleration, l_cell_size, l_offset] = jargs
    let l_position = jr.as_i(l_position)
    let l_speed = jr.as_d(l_speed)
    let l_deceleration = jr.as_d(l_deceleration)
    let l_cell_size = jr.as_i(l_cell_size)
    let l_offset = jr.as_i(l_offset)
        let l_distance = jr.as_d(case jr.truth(jr.gt(l_deceleration, jr.JDouble(0.0))) { True -> jr.div(jr.mul(l_speed, jr.call_static("Math", "abs_1", [l_speed])), jr.mul(jr.JDouble(2.0), l_deceleration)) False -> jr.JInt(0) })
        let l_index = jr.as_d(jr.div(jr.add(jr.to_d(jr.sub(l_position, l_offset)), l_distance), jr.to_d(l_cell_size)))
    jr.as_i(jr.add(l_offset, jr.mul(l_cell_size, jr.to_i(case jr.truth(jr.lt(l_speed, jr.JDouble(0.0))) { True -> jr.call_static("Math", "floor_1", [l_index]) False -> jr.call_static("Math", "ceil_1", [l_index]) }))))
}

fn c1_m10__arrivalvelocity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_distance, l_limit, l_deceleration, l_dt] = jargs
    let l_distance = jr.as_i(l_distance)
    let l_limit = jr.as_d(l_limit)
    let l_deceleration = jr.as_d(l_deceleration)
    let l_dt = jr.as_d(l_dt)
    jr.method(fn() {
            case jr.truth(jr.le(l_dt, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_speed = jr.as_d(case jr.truth(jr.gt(l_deceleration, jr.JDouble(0.0))) { True -> jr.call_static("Math", "min_2", [l_limit, jr.call_static("Math", "sqrt_1", [jr.mul(jr.mul(jr.JDouble(2.0), l_deceleration), jr.call_static("Math", "abs_1", [l_distance]))])]) False -> l_limit })
            jr.ret(jr.as_d(jr.call_static("Math", "copySign_2", [jr.call_static("Math", "min_2", [l_speed, jr.div(jr.call_static("Math", "abs_1", [l_distance]), l_dt)]), l_distance])))
        jr.JNull
    })
}

fn c1_m11__animatedirection(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_prefix, l_directions, l_offset] = jargs
    let l_directions = jr.as_i(l_directions)
    let l_offset = jr.as_d(l_offset)
    jr.method(fn() {
            let l_body = jr.call(this, "motion_1", [l_layer])
            case jr.truth(case jr.truth(jr.lt(l_directions, jr.JInt(1))) { True -> jr.JBool(True) False -> jr.not(jr.call(this, "moving_1", [l_layer])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_degrees = jr.as_d(jr.sub(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get_field(l_body, "vy"), jr.get_field(l_body, "vx")])]), l_offset))
            let l_heading = jr.as_i(jr.call_static("Math", "floorMod_2", [jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.mul(l_degrees, jr.to_d(l_directions)), jr.JDouble(360.0))])), l_directions]))
            let l_animation = jr.call(jr.get_field(l_layer, "gdObject"), "getAnimation_1", [jr.concat(l_prefix, l_heading)])
            case jr.truth(jr.call(jr.get_field(l_layer, "gdObject"), "setAnimation_1", [l_animation])) {
            True -> {
            jr.call(l_layer, "resetAnimation_0", [])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m12__active(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_behavior] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_state, "enabled_2", [l_layer, l_behavior])) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            let l_body = jr.call(this, "motion_1", [l_layer])
            jr.set_field(l_body, "controls", jr.JInt(0))
            jr.set_field(l_body, "vx", jr.JInt(0))
            jr.set_field(l_body, "vy", jr.JInt(0))
            jr.set_field(l_body, "remainderX", jr.JInt(0))
            jr.set_field(l_body, "remainderY", jr.JInt(0))
            jr.set_field(l_body, "brakingX", jr.JBool(False))
            jr.set_field(l_body, "brakingY", jr.JBool(False))
            jr.call(jr.get_field(l_body, "barriers"), "clear_0", [])
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m13__usepixelisometry(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.set_field(jr.call(this, "motion_1", [l_layer]), "pixelIsometric", jr.JBool(True))
    jr.JNull
}

fn c1_m14__needsbounds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "bounds"), "isEmpty_0", [])
}

fn c1_m15__registerbounds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_animation, l_origin_x, l_origin_y, l_polygons] = jargs
    let l_animation = jr.as_i(l_animation)
    let l_origin_x = jr.as_d(l_origin_x)
    let l_origin_y = jr.as_d(l_origin_y)
        let l_rectangles = jr.new("ArrayList", [])
        jr.for_each("", l_polygons, fn(l_points) { {
            case jr.truth(jr.lt(jr.alen(l_points), jr.JInt(6))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_left = jr.cell(jr.as_d(jr.aget(l_points, jr.JInt(0))))
            let l_right = jr.cell(jr.as_d(jr.get(l_left)))
            let l_top = jr.cell(jr.as_d(jr.aget(l_points, jr.JInt(1))))
            let l_bottom = jr.cell(jr.as_d(jr.get(l_top)))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(2)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_points)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
                jr.set(l_left, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_left), jr.aget(l_points, jr.get(l_i))])))
                jr.set(l_right, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_right), jr.aget(l_points, jr.get(l_i))])))
                jr.set(l_top, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_top), jr.aget(l_points, jr.add(jr.get(l_i), jr.JInt(1)))])))
                jr.set(l_bottom, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_bottom), jr.aget(l_points, jr.add(jr.get(l_i), jr.JInt(1)))])))
                Nil
            })
                Nil
            }
            case jr.truth(case jr.truth(jr.gt(jr.get(l_right), jr.get(l_left))) { True -> jr.gt(jr.get(l_bottom), jr.get(l_top)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_rectangles, "add_1", [jr.array_of("I", [jr.to_i(jr.call_static("Math", "floor_1", [jr.sub(jr.get(l_left), l_origin_x)])), jr.to_i(jr.call_static("Math", "floor_1", [jr.sub(jr.get(l_top), l_origin_y)])), jr.to_i(jr.call_static("Math", "ceil_1", [jr.sub(jr.get(l_right), l_origin_x)])), jr.to_i(jr.call_static("Math", "ceil_1", [jr.sub(jr.get(l_bottom), l_origin_y)]))])])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        jr.call(jr.get_field(this, "bounds"), "put_2", [jr.concat(jr.concat(l_name, jr.JStr("/")), l_animation), jr.call(l_rectangles, "toArray_1", [jr.new_array("I", 2, [jr.JInt(0)])])])
    jr.JNull
}

fn c1_m16__motion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "motions"), "put_2", [l_layer, jr.new("GDTopDownMotion$Motion", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "motions"), "get_1", [l_layer])
}

fn c1_m17__movingaround(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_center, l_tolerance] = jargs
    let l_center = jr.as_d(l_center)
    let l_tolerance = jr.as_d(l_tolerance)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "moving_1", [l_layer]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_body = jr.call(this, "motion_1", [l_layer])
            let l_delta = jr.as_d(jr.sub(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get_field(l_body, "vy"), jr.get_field(l_body, "vx")])]), l_center))
            jr.ret(jr.le(jr.call_static("Math", "abs_1", [jr.call_static("Math", "IEEEremainder_2", [l_delta, jr.JDouble(360.0)])]), l_tolerance))
        jr.JNull
    })
}

fn c1_m18__moving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_body = jr.call(jr.get_field(this, "motions"), "get_1", [l_layer])
    case jr.truth(jr.ne(l_body, jr.JNull)) { True -> case jr.truth(jr.ne(jr.get_field(l_body, "vx"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_body, "vy"), jr.JInt(0)) } False -> jr.JBool(False) }
}

fn c1_m19__remappedcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_behavior, l_up, l_left, l_down, l_right] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(l_state, "enabled_2", [l_layer, l_behavior]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.not(jr.call(l_up, "isEmpty_0", []))) { True -> jr.call(l_state, "held_1", [l_up]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Up")])
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.not(jr.call(l_left, "isEmpty_0", []))) { True -> jr.call(l_state, "held_1", [l_left]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Left")])
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.not(jr.call(l_down, "isEmpty_0", []))) { True -> jr.call(l_state, "held_1", [l_down]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Down")])
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.not(jr.call(l_right, "isEmpty_0", []))) { True -> jr.call(l_state, "held_1", [l_right]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Right")])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m20__control(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
        let l_body = jr.call(this, "motion_1", [l_layer])
        case jr.truth(jr.call(jr.JStr("Left"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.compound(fn() { jr.get_field(l_body, "controls") }, fn(jv) { jr.bor(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(l_body, "controls", jv) })
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.JStr("Right"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.compound(fn() { jr.get_field(l_body, "controls") }, fn(jv) { jr.bor(jv, jr.JInt(2)) }, fn(jv) { jr.set_field(l_body, "controls", jv) })
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.JStr("Up"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.compound(fn() { jr.get_field(l_body, "controls") }, fn(jv) { jr.bor(jv, jr.JInt(4)) }, fn(jv) { jr.set_field(l_body, "controls", jv) })
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.JStr("Down"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.compound(fn() { jr.get_field(l_body, "controls") }, fn(jv) { jr.bor(jv, jr.JInt(8)) }, fn(jv) { jr.set_field(l_body, "controls", jv) })
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m21__usenavigationcollision(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.set_field(jr.call(this, "motion_1", [l_layer]), "navigationCollision", jr.JBool(True))
    jr.JNull
}

fn c1_m22__separate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_obstacle] = jargs
        let l_body = jr.call(this, "motion_1", [l_layer])
        case jr.truth(jr.not(jr.call(jr.get_field(l_body, "barriers"), "contains_1", [l_obstacle]))) {
            True -> {
            jr.call(jr.get_field(l_body, "barriers"), "add_1", [l_obstacle])
            Nil
        }
            False -> Nil
        }
        jr.call(this, "pushOut_3", [l_layer, l_obstacle, l_body])
    jr.JNull
}

fn c1_m23__pushout(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_obstacle, l_body] = jargs
    jr.method(fn() {
            let l_surfaces = jr.get_field(l_obstacle, "tileSurfaces")
            case jr.truth(jr.ne(l_surfaces, jr.get_static("GDGameLayer", "NO_TILE_SURFACES"))) {
            True -> {
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_surfaces)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
                jr.call(this, "separateRectangle_6", [l_layer, l_body, jr.add(jr.call(l_obstacle, "getXP_0", []), jr.aget(l_surfaces, jr.get(l_i))), jr.add(jr.call(l_obstacle, "getYP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(1)))), jr.add(jr.call(l_obstacle, "getXP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(2)))), jr.add(jr.call(l_obstacle, "getYP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(3))))])
                Nil
            })
                Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_key = jr.concat(jr.concat(jr.get_field(jr.get_field(l_obstacle, "gdObject"), "name"), jr.JStr("/")), jr.get_field(jr.get_field(l_obstacle, "gdObject"), "animation"))
            case jr.truth(jr.call(jr.get_field(this, "bounds"), "containsKey_1", [l_key])) {
            True -> {
            jr.for_each_simple(jr.call(jr.get_field(this, "bounds"), "get_1", [l_key]), fn(l_rectangle) { {
                jr.call(this, "separateRectangle_6", [l_layer, l_body, jr.add(jr.call(l_obstacle, "getXP_0", []), jr.aget(l_rectangle, jr.JInt(0))), jr.add(jr.call(l_obstacle, "getYP_0", []), jr.aget(l_rectangle, jr.JInt(1))), jr.add(jr.call(l_obstacle, "getXP_0", []), jr.aget(l_rectangle, jr.JInt(2))), jr.add(jr.call(l_obstacle, "getYP_0", []), jr.aget(l_rectangle, jr.JInt(3)))])
                Nil
            } })
            Nil
        }
            False -> {
            jr.call(this, "separateRectangle_6", [l_layer, l_body, jr.call(l_obstacle, "getXP_0", []), jr.call(l_obstacle, "getYP_0", []), jr.add(jr.call(l_obstacle, "getXP_0", []), jr.get_field(jr.get_field(l_obstacle, "gdObject"), "width")), jr.add(jr.call(l_obstacle, "getYP_0", []), jr.get_field(jr.get_field(l_obstacle, "gdObject"), "height"))])
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m24__separaterectangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_body, l_min_x, l_min_y, l_max_x, l_max_y] = jargs
    let l_min_x = jr.as_i(l_min_x)
    let l_min_y = jr.as_i(l_min_y)
    let l_max_x = jr.as_i(l_max_x)
    let l_max_y = jr.as_i(l_max_y)
        let l_x = jr.as_i(jr.call(l_layer, "getXP_0", []))
        let l_y = jr.as_i(jr.call(l_layer, "getYP_0", []))
        let l_key = jr.concat(jr.concat(jr.get_field(jr.get_field(l_layer, "gdObject"), "name"), jr.JStr("/")), jr.get_field(jr.get_field(l_layer, "gdObject"), "animation"))
        let l_shapes = jr.call(jr.get_field(this, "bounds"), "get_1", [l_key])
        case jr.truth(jr.ne(l_shapes, jr.JNull)) {
            True -> {
            jr.for_each_simple(l_shapes, fn(l_shape) { {
                jr.call(this, "resolveOverlap_6", [l_layer, l_body, jr.sub(jr.add(jr.call(l_layer, "getXP_0", []), jr.aget(l_shape, jr.JInt(2))), l_min_x), jr.sub(jr.sub(l_max_x, jr.call(l_layer, "getXP_0", [])), jr.aget(l_shape, jr.JInt(0))), jr.sub(jr.add(jr.call(l_layer, "getYP_0", []), jr.aget(l_shape, jr.JInt(3))), l_min_y), jr.sub(jr.sub(l_max_y, jr.call(l_layer, "getYP_0", [])), jr.aget(l_shape, jr.JInt(1)))])
                Nil
            } })
            Nil
        }
            False -> {
            jr.call(this, "resolveOverlap_6", [l_layer, l_body, jr.sub(jr.add(l_x, jr.get_field(jr.get_field(l_layer, "gdObject"), "width")), l_min_x), jr.sub(l_max_x, l_x), jr.sub(jr.add(l_y, jr.get_field(jr.get_field(l_layer, "gdObject"), "height")), l_min_y), jr.sub(l_max_y, l_y)])
            Nil
        }
        }
    jr.JNull
}

fn c1_m25__resolveoverlap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_body, l_left, l_right, l_top, l_bottom] = jargs
    let l_left = jr.as_i(l_left)
    let l_right = jr.as_i(l_right)
    let l_top = jr.as_i(l_top)
    let l_bottom = jr.as_i(l_bottom)
    jr.method(fn() {
            let l_x = jr.as_i(jr.call(l_layer, "getXP_0", []))
            let l_y = jr.as_i(jr.call(l_layer, "getYP_0", []))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.le(l_left, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_right, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(l_top, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(l_bottom, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(jr.call_static("Math", "min_2", [l_left, l_right]), jr.call_static("Math", "min_2", [l_top, l_bottom]))) {
            True -> {
            jr.call(l_layer, "setPosition_3", [jr.add(l_x, case jr.truth(jr.lt(l_left, l_right)) { True -> jr.neg(l_left) False -> l_right }), l_y, jr.call(l_layer, "getZP_0", [])])
            jr.set_field(l_body, "vx", jr.JInt(0))
            jr.set_field(l_body, "remainderX", jr.JInt(0))
            Nil
        }
            False -> {
            jr.call(l_layer, "setPosition_3", [l_x, jr.add(l_y, case jr.truth(jr.lt(l_top, l_bottom)) { True -> jr.neg(l_top) False -> l_bottom }), jr.call(l_layer, "getZP_0", [])])
            jr.set_field(l_body, "vy", jr.JInt(0))
            jr.set_field(l_body, "remainderY", jr.JInt(0))
            Nil
        }
        }
            jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
        jr.JNull
    })
}

fn c1_m26__ignoredefaultcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_ignore] = jargs
        jr.set_field(jr.call(this, "motion_1", [l_layer]), "defaultControls", case jr.truth(l_ignore) { True -> jr.JInt(0) False -> jr.JInt(1) })
    jr.JNull
}

fn c1_m27__setting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_speed, l_initial] = jargs
    let l_initial = jr.as_d(l_initial)
        let l_motion = jr.call(this, "motion_1", [l_layer])
        let l_setting = jr.as_d(case jr.truth(l_speed) { True -> jr.get_field(l_motion, "speedSetting") False -> jr.get_field(l_motion, "decelerationSetting") })
    jr.as_d(case jr.truth(jr.lt(l_setting, jr.JDouble(0.0))) { True -> l_initial False -> l_setting })
}

fn c1_m28__configure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_speed, l_value] = jargs
    let l_value = jr.as_d(l_value)
        case jr.truth(l_speed) {
            True -> {
            jr.set_field(jr.call(this, "motion_1", [l_layer]), "speedSetting", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
            Nil
        }
            False -> {
            jr.set_field(jr.call(this, "motion_1", [l_layer]), "decelerationSetting", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
            Nil
        }
        }
    jr.JNull
}

fn c1_m29__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_elapsed, l_initial_controls, l_diagonals, l_default_speed, l_acceleration, l_default_deceleration, l_rotate, l_turn_rate, l_offset, l_movement_offset] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    let l_default_speed = jr.as_d(l_default_speed)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_default_deceleration = jr.as_d(l_default_deceleration)
    let l_turn_rate = jr.as_d(l_turn_rate)
    let l_offset = jr.as_d(l_offset)
    let l_movement_offset = jr.as_d(l_movement_offset)
    jr.method(fn() {
            let l_body = jr.call(this, "motion_1", [l_layer])
            let l_speed = jr.as_d(case jr.truth(jr.lt(jr.get_field(l_body, "speedSetting"), jr.JInt(0))) { True -> l_default_speed False -> jr.get_field(l_body, "speedSetting") })
            let l_defaults = case jr.truth(jr.lt(jr.get_field(l_body, "defaultControls"), jr.JInt(0))) { True -> l_initial_controls False -> jr.eq(jr.get_field(l_body, "defaultControls"), jr.JInt(1)) }
            let l_deceleration = jr.as_d(case jr.truth(jr.lt(jr.get_field(l_body, "decelerationSetting"), jr.JInt(0))) { True -> l_default_deceleration False -> jr.get_field(l_body, "decelerationSetting") })
            let l_dt = jr.as_d(jr.mul(jr.call_static("Math", "max_2", [jr.JInt(0), l_elapsed]), jr.JDouble(0.001)))
            let l_keys = jr.as_i(jr.get_field(l_body, "controls"))
            jr.set_field(l_body, "controls", jr.JInt(0))
            let l_x = jr.as_i(jr.sub(case jr.truth(case jr.truth(jr.ne(jr.band(l_keys, jr.JInt(2)), jr.JInt(0))) { True -> jr.JBool(True) False -> case jr.truth(l_defaults) { True -> jr.call(l_state, "held_1", [jr.JStr("Right")]) False -> jr.JBool(False) } }) { True -> jr.JInt(1) False -> jr.JInt(0) }, case jr.truth(case jr.truth(jr.ne(jr.band(l_keys, jr.JInt(1)), jr.JInt(0))) { True -> jr.JBool(True) False -> case jr.truth(l_defaults) { True -> jr.call(l_state, "held_1", [jr.JStr("Left")]) False -> jr.JBool(False) } }) { True -> jr.JInt(1) False -> jr.JInt(0) }))
            let l_y = jr.as_i(case jr.truth(case jr.truth(jr.not(l_diagonals)) { True -> jr.ne(l_x, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.JInt(0) False -> jr.sub(case jr.truth(case jr.truth(jr.ne(jr.band(l_keys, jr.JInt(8)), jr.JInt(0))) { True -> jr.JBool(True) False -> case jr.truth(l_defaults) { True -> jr.call(l_state, "held_1", [jr.JStr("Down")]) False -> jr.JBool(False) } }) { True -> jr.JInt(1) False -> jr.JInt(0) }, case jr.truth(case jr.truth(jr.ne(jr.band(l_keys, jr.JInt(4)), jr.JInt(0))) { True -> jr.JBool(True) False -> case jr.truth(l_defaults) { True -> jr.call(l_state, "held_1", [jr.JStr("Up")]) False -> jr.JBool(False) } }) { True -> jr.JInt(1) False -> jr.JInt(0) }) })
            let l_grid = case jr.truth(jr.gt(jr.get_field(l_body, "cellSize"), jr.JInt(0))) { True -> jr.eq(l_movement_offset, jr.JDouble(0.0)) False -> jr.JBool(False) }
            let l_brake_x = case jr.truth(case jr.truth(l_grid) { True -> jr.eq(l_x, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.call_static("Math", "abs_1", [jr.get_field(l_body, "vx")]), jr.JDouble(0.00001)) False -> jr.JBool(False) }
            let l_brake_y = case jr.truth(case jr.truth(l_grid) { True -> jr.eq(l_y, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.call_static("Math", "abs_1", [jr.get_field(l_body, "vy")]), jr.JDouble(0.00001)) False -> jr.JBool(False) }
            case jr.truth(case jr.truth(l_brake_x) { True -> jr.not(jr.get_field(l_body, "brakingX")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "targetX", jr.call_static("GDTopDownMotion", "stoppingCell_5", [jr.call(l_layer, "getXP_0", []), jr.get_field(l_body, "vx"), l_deceleration, jr.get_field(l_body, "cellSize"), jr.get_field(l_body, "offsetX")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(l_brake_y) { True -> jr.not(jr.get_field(l_body, "brakingY")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "targetY", jr.call_static("GDTopDownMotion", "stoppingCell_5", [jr.call(l_layer, "getYP_0", []), jr.get_field(l_body, "vy"), l_deceleration, jr.get_field(l_body, "cellSize"), jr.get_field(l_body, "offsetY")]))
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "brakingX", l_brake_x)
            jr.set_field(l_body, "brakingY", l_brake_y)
            let l_active = case jr.truth(jr.ne(l_x, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(l_y, jr.JInt(0)) }
            let l_heading = jr.as_d(jr.add(jr.call_static("Math", "atan2_2", [l_y, l_x]), jr.call_static("Math", "toRadians_1", [l_movement_offset])))
            let l_goal_x = jr.as_d(case jr.truth(l_active) { True -> jr.mul(l_speed, jr.call_static("Math", "cos_1", [l_heading])) False -> jr.JInt(0) })
            let l_goal_y = jr.as_d(case jr.truth(l_active) { True -> jr.mul(l_speed, jr.call_static("Math", "sin_1", [l_heading])) False -> jr.JInt(0) })
            let l_difference = jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(l_goal_x, jr.get_field(l_body, "vx")), jr.sub(l_goal_y, jr.get_field(l_body, "vy"))]))
            let l_limit = jr.as_d(jr.mul(l_dt, case jr.truth(l_active) { True -> l_acceleration False -> l_deceleration }))
            case jr.truth(jr.le(l_difference, l_limit)) {
            True -> {
            jr.set_field(l_body, "vx", l_goal_x)
            jr.set_field(l_body, "vy", l_goal_y)
            Nil
        }
            False -> {
            jr.compound(fn() { jr.get_field(l_body, "vx") }, fn(jv) { jr.add(jv, jr.div(jr.mul(jr.sub(l_goal_x, jr.get_field(l_body, "vx")), l_limit), l_difference)) }, fn(jv) { jr.set_field(l_body, "vx", jv) })
            jr.compound(fn() { jr.get_field(l_body, "vy") }, fn(jv) { jr.add(jv, jr.div(jr.mul(jr.sub(l_goal_y, jr.get_field(l_body, "vy")), l_limit), l_difference)) }, fn(jv) { jr.set_field(l_body, "vy", jv) })
            Nil
        }
        }
            case jr.truth(l_brake_x) {
            True -> {
            jr.set_field(l_body, "vx", jr.call_static("GDTopDownMotion", "arrivalVelocity_4", [jr.sub(jr.get_field(l_body, "targetX"), jr.call(l_layer, "getXP_0", [])), l_speed, l_deceleration, l_dt]))
            case jr.truth(jr.not(l_diagonals)) {
                True -> {
                jr.set_field(l_body, "vy", jr.JInt(0))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(l_brake_y) {
            True -> {
            jr.set_field(l_body, "vy", jr.call_static("GDTopDownMotion", "arrivalVelocity_4", [jr.sub(jr.get_field(l_body, "targetY"), jr.call(l_layer, "getYP_0", [])), l_speed, l_deceleration, l_dt]))
            case jr.truth(jr.not(l_diagonals)) {
                True -> {
                jr.set_field(l_body, "vx", jr.JInt(0))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(this, "moving_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(l_body, "barriers"), "clear_0", [])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "movementAngle", jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get_field(l_body, "vy"), jr.get_field(l_body, "vx")])]))
            case jr.truth(jr.get_field(l_body, "pixelIsometric")) {
            True -> {
            let l_projected = jr.as_d(jr.mul(jr.call_static("Math", "sqrt_1", [jr.JDouble(0.5)]), l_dt))
            jr.compound(fn() { jr.get_field(l_body, "remainderX") }, fn(jv) { jr.add(jv, jr.mul(jr.sub(jr.get_field(l_body, "vx"), jr.get_field(l_body, "vy")), l_projected)) }, fn(jv) { jr.set_field(l_body, "remainderX", jv) })
            jr.compound(fn() { jr.get_field(l_body, "remainderY") }, fn(jv) { jr.add(jv, jr.mul(jr.mul(jr.add(jr.get_field(l_body, "vx"), jr.get_field(l_body, "vy")), l_projected), jr.JDouble(0.5))) }, fn(jv) { jr.set_field(l_body, "remainderY", jv) })
            Nil
        }
            False -> {
            jr.compound(fn() { jr.get_field(l_body, "remainderX") }, fn(jv) { jr.add(jv, jr.mul(jr.get_field(l_body, "vx"), l_dt)) }, fn(jv) { jr.set_field(l_body, "remainderX", jv) })
            jr.compound(fn() { jr.get_field(l_body, "remainderY") }, fn(jv) { jr.add(jv, jr.mul(jr.get_field(l_body, "vy"), l_dt)) }, fn(jv) { jr.set_field(l_body, "remainderY", jv) })
            Nil
        }
        }
            let l_dx = jr.as_i(jr.to_i(jr.get_field(l_body, "remainderX")))
            let l_dy = jr.as_i(jr.to_i(jr.get_field(l_body, "remainderY")))
            jr.compound(fn() { jr.get_field(l_body, "remainderX") }, fn(jv) { jr.sub(jv, l_dx) }, fn(jv) { jr.set_field(l_body, "remainderX", jv) })
            jr.compound(fn() { jr.get_field(l_body, "remainderY") }, fn(jv) { jr.sub(jv, l_dy) }, fn(jv) { jr.set_field(l_body, "remainderY", jv) })
            case jr.truth(l_rotate) {
            True -> {
            let l_diff = jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(jr.add(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get_field(l_body, "vy"), jr.get_field(l_body, "vx")])]), l_offset), jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", []))), jr.JInt(360)]))
            jr.compound(fn() { jr.get_field(l_body, "remainderAngle") }, fn(jv) { jr.add(jv, jr.call_static("Math", "max_2", [jr.mul(jr.neg(l_turn_rate), l_dt), jr.call_static("Math", "min_2", [l_diff, jr.mul(l_turn_rate, l_dt)])])) }, fn(jv) { jr.set_field(l_body, "remainderAngle", jv) })
            let l_change = jr.as_i(jr.to_i(jr.get_field(l_body, "remainderAngle")))
            jr.compound(fn() { jr.get_field(l_body, "remainderAngle") }, fn(jv) { jr.sub(jv, l_change) }, fn(jv) { jr.set_field(l_body, "remainderAngle", jv) })
            case jr.truth(jr.ne(l_change, jr.JInt(0))) {
                True -> {
                jr.call(jr.get_field(l_layer, "gdObject"), "setAngle_2", [jr.to_s(jr.add(jr.to_i(jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", [])), l_change)), l_layer])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(l_brake_x) { True -> jr.eq(jr.add(jr.call(l_layer, "getXP_0", []), l_dx), jr.get_field(l_body, "targetX")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "vx", jr.JInt(0))
            jr.set_field(l_body, "remainderX", jr.JInt(0))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(l_brake_y) { True -> jr.eq(jr.add(jr.call(l_layer, "getYP_0", []), l_dy), jr.get_field(l_body, "targetY")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "vy", jr.JInt(0))
            jr.set_field(l_body, "remainderY", jr.JInt(0))
            Nil
        }
            False -> Nil
        }
            let l_next_x = jr.cell(jr.as_i(jr.add(jr.call(l_layer, "getXP_0", []), l_dx)))
            let l_next_y = jr.cell(jr.as_i(jr.add(jr.call(l_layer, "getYP_0", []), l_dy)))
            case jr.truth(case jr.truth(jr.get_field(l_body, "navigationCollision")) { True -> jr.not(jr.call(jr.get_field(l_state, "navigation"), "traversable_2", [jr.get(l_next_x), jr.get(l_next_y)])) False -> jr.JBool(False) }) {
            True -> {
            case jr.truth(jr.call(jr.get_field(l_state, "navigation"), "traversable_2", [jr.get(l_next_x), jr.call(l_layer, "getYP_0", [])])) {
                True -> {
                jr.set(l_next_y, jr.as_i(jr.call(l_layer, "getYP_0", [])))
                Nil
            }
                False -> case jr.truth(jr.call(jr.get_field(l_state, "navigation"), "traversable_2", [jr.call(l_layer, "getXP_0", []), jr.get(l_next_y)])) {
                True -> {
                jr.set(l_next_x, jr.as_i(jr.call(l_layer, "getXP_0", [])))
                Nil
            }
                False -> {
                jr.set(l_next_x, jr.as_i(jr.call(l_layer, "getXP_0", [])))
                jr.set(l_next_y, jr.as_i(jr.call(l_layer, "getYP_0", [])))
                Nil
            }
            }
            }
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "navigationCollision", jr.JBool(False))
            jr.call(l_layer, "setPosition_3", [jr.get(l_next_x), jr.get(l_next_y), jr.call(l_layer, "getZP_0", [])])
            jr.call(l_layer, "updateGDObject_1", [l_elapsed])
            jr.for_each_simple(jr.get_field(l_body, "barriers"), fn(l_barrier) { {
            case jr.truth(jr.not(jr.call(l_barrier, "isDestroyed_0", []))) {
                True -> {
                jr.call(this, "pushOut_3", [l_layer, l_barrier, l_body])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.call(jr.get_field(l_body, "barriers"), "clear_0", [])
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
        "GDTopDownMotion",
        "org.allbinary.game.canvas.GDTopDownMotion",
        "Object",
        [],
        False,
        [#("motions", jr.JNull), #("bounds", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c1_m4__reset), 
            jr.Method("grid_4", ["GDGameLayer", "int", "int", "int"], False, c1_m5__grid), 
            jr.Method("usesGrid_1", ["GDGameLayer"], False, c1_m6__usesgrid), 
            jr.Method("velocity_2", ["GDGameLayer", "boolean"], False, c1_m7__velocity), 
            jr.Method("angle_1", ["GDGameLayer"], False, c1_m8__angle), 
            jr.Method("stoppingCell_5", ["int", "double", "double", "int", "int"], True, c1_m9__stoppingcell), 
            jr.Method("arrivalVelocity_4", ["int", "double", "double", "double"], True, c1_m10__arrivalvelocity), 
            jr.Method("animateDirection_4", ["GDGameLayer", "String", "int", "double"], False, c1_m11__animatedirection), 
            jr.Method("active_3", ["GDGameLayer", "GDInstructionState", "String"], False, c1_m12__active), 
            jr.Method("usePixelIsometry_1", ["GDGameLayer"], False, c1_m13__usepixelisometry), 
            jr.Method("needsBounds_0", [], False, c1_m14__needsbounds), 
            jr.Method("registerBounds_5", ["String", "int", "double", "double", "doubleArrArr"], False, c1_m15__registerbounds), 
            jr.Method("motion_1", ["GDGameLayer"], False, c1_m16__motion), 
            jr.Method("movingAround_3", ["GDGameLayer", "double", "double"], False, c1_m17__movingaround), 
            jr.Method("moving_1", ["GDGameLayer"], False, c1_m18__moving), 
            jr.Method("remappedControls_7", ["GDGameLayer", "GDInstructionState", "String", "String", "String", "String", "String"], False, c1_m19__remappedcontrols), 
            jr.Method("control_2", ["GDGameLayer", "String"], False, c1_m20__control), 
            jr.Method("useNavigationCollision_1", ["GDGameLayer"], False, c1_m21__usenavigationcollision), 
            jr.Method("separate_2", ["GDGameLayer", "GDGameLayer"], False, c1_m22__separate), 
            jr.Method("pushOut_3", ["GDGameLayer", "GDGameLayer", "GDTopDownMotion$Motion"], False, c1_m23__pushout), 
            jr.Method("separateRectangle_6", ["GDGameLayer", "GDTopDownMotion$Motion", "int", "int", "int", "int"], False, c1_m24__separaterectangle), 
            jr.Method("resolveOverlap_6", ["GDGameLayer", "GDTopDownMotion$Motion", "int", "int", "int", "int"], False, c1_m25__resolveoverlap), 
            jr.Method("ignoreDefaultControls_2", ["GDGameLayer", "boolean"], False, c1_m26__ignoredefaultcontrols), 
            jr.Method("setting_3", ["GDGameLayer", "boolean", "double"], False, c1_m27__setting), 
            jr.Method("configure_3", ["GDGameLayer", "boolean", "double"], False, c1_m28__configure), 
            jr.Method("step_12", ["GDGameLayer", "GDInstructionState", "long", "boolean", "boolean", "double", "double", "double", "boolean", "double", "double", "double"], False, c1_m29__step), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDTopDownMotion$Motion

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "speedSetting", jr.as_d(jr.to_d(jr.JInt(-1))))
    jr.set_field(this, "decelerationSetting", jr.as_d(jr.to_d(jr.JInt(-1))))
    jr.set_field(this, "defaultControls", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "barriers", jr.new("ArrayList", []))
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
        "GDTopDownMotion$Motion",
        "org.allbinary.game.canvas.GDTopDownMotion$Motion",
        "Object",
        [],
        False,
        [#("vx", jr.JDouble(0.0)), #("vy", jr.JDouble(0.0)), #("remainderX", jr.JDouble(0.0)), #("remainderY", jr.JDouble(0.0)), #("remainderAngle", jr.JDouble(0.0)), #("movementAngle", jr.JDouble(0.0)), #("speedSetting", jr.JDouble(0.0)), #("decelerationSetting", jr.JDouble(0.0)), #("defaultControls", jr.JInt(0)), #("controls", jr.JInt(0)), #("cellSize", jr.JInt(0)), #("offsetX", jr.JInt(0)), #("offsetY", jr.JInt(0)), #("brakingX", jr.JBool(False)), #("brakingY", jr.JBool(False)), #("pixelIsometric", jr.JBool(False)), #("navigationCollision", jr.JBool(False)), #("targetX", jr.JInt(0)), #("targetY", jr.JInt(0)), #("barriers", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

