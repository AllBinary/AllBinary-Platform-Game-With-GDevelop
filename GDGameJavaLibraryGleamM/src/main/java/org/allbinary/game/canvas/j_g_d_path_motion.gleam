// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class()]
}

// class GDPathMotion

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "provider", jr.get_static("GDPathMotion", "GRID"))
    jr.set_field(this, "obstacles", jr.new("ArrayList", []))
    jr.set_field(this, "speedLimits", jr.new("WeakHashMap", []))
    jr.set_field(this, "grids", jr.new("WeakHashMap", []))
    jr.set_field(this, "routes", jr.new("WeakHashMap", []))
    jr.set_field(this, "navigationCells", jr.JStr(""))
    jr.set_field(this, "navigationObstacles", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDPathMotion", "GRID", jr.new_with("GDPathMotion$1", jr.JNull, [], []))
    jr.set_static("GDPathMotion", "factory", jr.new_with("GDPathMotion$2", jr.JNull, [], []))
    jr.set_static("GDPathMotion", "EMPTY", jr.new("GDPathMotion", []))
    jr.JNull
}

fn c1_m6__registernavigation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_factory] = jargs
        jr.set_static("GDPathMotion", "factory", l_factory)
    jr.JNull
}

fn c1_m10__movingaround(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_angle, l_tolerance] = jargs
    let l_angle = jr.as_d(l_angle)
    let l_tolerance = jr.as_d(l_tolerance)
        let l_route = jr.call(jr.get_field(this, "routes"), "get_1", [l_layer])
    case jr.truth(case jr.truth(jr.ne(l_route, jr.JNull)) { True -> jr.gt(jr.get_field(l_route, "speed"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.le(jr.call_static("Math", "abs_1", [jr.call_static("Math", "IEEEremainder_2", [jr.sub(jr.get_field(l_route, "heading"), l_angle), jr.JInt(360)])]), l_tolerance) False -> jr.JBool(False) }
}

fn c1_m11__speed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_route = jr.call(jr.get_field(this, "routes"), "get_1", [l_layer])
    jr.as_d(case jr.truth(jr.eq(l_route, jr.JNull)) { True -> jr.JDouble(0.0) False -> jr.get_field(l_route, "speed") })
}

fn c1_m12__found(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_route = jr.call(jr.get_field(this, "routes"), "get_1", [l_layer])
    case jr.truth(case jr.truth(case jr.truth(jr.ne(l_route, jr.JNull)) { True -> jr.not(jr.get_field(l_route, "pending")) False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(l_route, "failedRefresh")) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.get_field(l_route, "points"), "isEmpty_0", [])) False -> jr.JBool(False) }
}

fn c1_m13__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_route = jr.call(jr.get_field(this, "routes"), "get_1", [l_layer])
            case jr.truth(case jr.truth(jr.eq(l_route, jr.JNull)) { True -> jr.JBool(True) False -> jr.get_field(l_route, "pending") }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_previous = jr.as_i(jr.call(l_graphics, "getColor_0", []))
            jr.call(l_graphics, "setColor_1", [jr.JInt(jr.wrap_i(0x4a4a4a))])
            let l_start_x = jr.cell(jr.as_i(jr.add(l_x, jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(2)))))
            let l_start_y = jr.cell(jr.as_i(jr.add(l_y, jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JInt(2)))))
            {
            let l_index = jr.cell(jr.as_i(jr.get_field(l_route, "next")))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(l_route, "points"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_node = jr.call(jr.get_field(l_route, "points"), "get_1", [jr.get(l_index)])
            let l_next_x = jr.as_i(jr.add(jr.sub(jr.add(l_x, jr.aget(l_node, jr.JInt(0))), jr.call(jr.get_field(l_layer, "gdObject"), "X_0", [])), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(2))))
            let l_next_y = jr.as_i(jr.add(jr.sub(jr.add(l_y, jr.aget(l_node, jr.JInt(1))), jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", [])), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JInt(2))))
            jr.call(l_graphics, "drawLine_4", [jr.get(l_start_x), jr.get(l_start_y), l_next_x, l_next_y])
            jr.call(l_graphics, "drawLine_4", [jr.get(l_start_x), jr.add(jr.get(l_start_y), jr.JInt(1)), l_next_x, jr.add(l_next_y, jr.JInt(1))])
            jr.set(l_start_x, jr.as_i(l_next_x))
            jr.set(l_start_y, jr.as_i(l_next_y))
            Nil
        })
            Nil
        }
            jr.call(l_graphics, "setColor_1", [l_previous])
        jr.JNull
    })
}

fn c1_m17__limit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.call(jr.get_field(this, "speedLimits"), "getOrDefault_2", [l_layer, jr.JDouble(0.0)]))
}

fn c1_m18__setspeedlimit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_limit] = jargs
    let l_limit = jr.as_d(l_limit)
        jr.call(jr.get_field(this, "speedLimits"), "put_2", [l_layer, jr.call_static("Math", "max_2", [jr.JInt(0), l_limit])])
    jr.JNull
}

fn c1_m29__containsobstacle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_obstacle] = jargs
    case jr.truth(jr.not(jr.call(jr.get_field(this, "navigationCells"), "isEmpty_0", []))) { True -> jr.call(jr.get_field(this, "navigationObstacles"), "contains_1", [jr.concat(jr.concat(jr.JStr("|"), jr.get_field(jr.get_field(l_obstacle, "gdObject"), "name")), jr.JStr("|"))]) False -> jr.JBool(False) }
}

fn c1_m30__traversable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.gt(jr.call(this, "cost_4", [l_x, l_y, jr.JInt(0), jr.JInt(0)]), jr.JDouble(0.0))
}

fn c1_m31__setnavigation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cells, l_x, l_y, l_width, l_height, l_cell_width, l_cell_height, l_obstacles] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_cell_width = jr.as_i(l_cell_width)
    let l_cell_height = jr.as_i(l_cell_height)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "columns"), l_width)) { True -> jr.eq(jr.get_field(this, "rows"), l_height) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(this, "originX"), l_x) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(this, "originY"), l_y) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(this, "cellWidth"), l_cell_width) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(this, "cellHeight"), l_cell_height) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "navigationCells"), "equals_1", [l_cells]) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "navigationObstacles"), "equals_1", [l_obstacles]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.call(l_cells, "length_0", []), jr.mul(l_width, l_height))) { True -> jr.JBool(True) False -> jr.lt(l_cell_width, jr.JInt(1)) }) { True -> jr.JBool(True) False -> jr.lt(l_cell_height, jr.JInt(1)) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Invalid scene navigation dimensions")]))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "provider", jr.call(jr.get_static("GDPathMotion", "factory"), "bake_3", [l_cells, l_width, l_height]))
            jr.set_field(this, "navigationCells", l_cells)
            jr.set_field(this, "navigationObstacles", l_obstacles)
            jr.set_field(this, "originX", jr.as_i(l_x))
            jr.set_field(this, "originY", jr.as_i(l_y))
            jr.set_field(this, "columns", jr.as_i(l_width))
            jr.set_field(this, "rows", jr.as_i(l_height))
            jr.set_field(this, "cellWidth", jr.as_i(l_cell_width))
            jr.set_field(this, "cellHeight", jr.as_i(l_cell_height))
        jr.JNull
    })
}

fn c1_m32__distancesquared(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            let l_route = jr.call(jr.get_field(this, "routes"), "get_1", [l_layer])
            case jr.truth(jr.eq(l_route, jr.JNull)) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_dx = jr.as_d(jr.sub(jr.call(jr.get_field(l_layer, "gdObject"), "X_0", []), jr.get_field(l_route, "targetX")))
            let l_dy = jr.as_d(jr.sub(jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", []), jr.get_field(l_route, "targetY")))
            jr.ret(jr.as_i(jr.to_i(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)))))
        jr.JNull
    })
}

fn c1_m33__moving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    case jr.truth(jr.call(this, "found_1", [l_layer])) { True -> jr.gt(jr.call(this, "speed_1", [l_layer]), jr.JDouble(0.0)) False -> jr.JBool(False) }
}

fn c1_m34__reached(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.not(jr.call(jr.get_field(this, "routes"), "containsKey_1", [l_layer]))
}

fn c1_m35__stepnavigation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_behavior, l_elapsed, l_speed, l_acceleration, l_rotate, l_rotation, l_offset, l_prefix, l_directions, l_direction_offset] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    let l_speed = jr.as_d(l_speed)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_rotation = jr.as_d(l_rotation)
    let l_offset = jr.as_d(l_offset)
    let l_directions = jr.as_i(l_directions)
    let l_direction_offset = jr.as_d(l_direction_offset)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(l_state, "enabled_2", [l_layer, l_behavior]))) {
            True -> {
            jr.call(jr.get_field(this, "routes"), "remove_1", [l_layer])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_width = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.get_field(this, "cellWidth")]))
            let l_height = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.get_field(this, "cellHeight")]))
            jr.call(this, "step_13", [l_layer, l_elapsed, l_width, l_height, jr.JBool(True), l_speed, l_acceleration, l_rotate, l_rotation, l_offset, jr.JInt(0), jr.get_field(this, "originX"), jr.get_field(this, "originY")])
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(this, "moving_1", [l_layer]))) { True -> jr.JBool(True) False -> jr.le(l_directions, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.call(l_prefix, "isEmpty_0", []) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_route = jr.call(jr.get_field(this, "routes"), "get_1", [l_layer])
            let l_angle = jr.as_d(jr.sub(jr.get_field(l_route, "heading"), l_direction_offset))
            let l_direction = jr.as_i(jr.call_static("Math", "floorMod_2", [jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.mul(l_angle, jr.to_d(l_directions)), jr.JDouble(360.0))])), l_directions]))
            let l_animation = jr.call(jr.get_field(l_layer, "gdObject"), "getAnimation_1", [jr.concat(l_prefix, l_direction)])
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

fn c1_m36__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "provider", jr.get_static("GDPathMotion", "GRID"))
        jr.set_field(this, "navigationCells", jr.JStr(""))
        jr.call(jr.get_field(this, "obstacles"), "clear_0", [])
        jr.call(jr.get_field(this, "speedLimits"), "clear_0", [])
        jr.call(jr.get_field(this, "grids"), "clear_0", [])
        jr.call(jr.get_field(this, "routes"), "clear_0", [])
    jr.JNull
}

fn c1_m37__beginframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "obstacles"), "clear_0", [])
    jr.JNull
}

fn c1_m38__obstacles(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_objects, l_blocked, l_cost] = jargs
    let l_cost = jr.as_d(l_cost)
        jr.call(jr.get_field(this, "obstacles"), "add_1", [jr.new("GDPathMotion$Obstacle", [l_objects, case jr.truth(l_blocked) { True -> jr.JInt(-1) False -> jr.call_static("Math", "max_2", [jr.JInt(1), l_cost]) }])])
    jr.JNull
}

fn c1_m39__destination(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_previous = jr.call(jr.get_field(this, "routes"), "get_1", [l_layer])
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_previous, jr.JNull)) { True -> jr.eq(jr.get_field(l_previous, "targetX"), l_x) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(l_previous, "targetY"), l_y) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_previous, "failedRefresh", jr.JBool(False))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_route = jr.new("GDPathMotion$Route", [jr.get_field(l_layer, "gdObject"), l_x, l_y])
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_previous, jr.JNull)) { True -> jr.eq(jr.call_static("Math", "round_1", [jr.get_field(l_previous, "x")]), jr.call(jr.get_field(l_layer, "gdObject"), "X_0", [])) False -> jr.JBool(False) }) { True -> jr.eq(jr.call_static("Math", "round_1", [jr.get_field(l_previous, "y")]), jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_route, "x", jr.get_field(l_previous, "x"))
            jr.set_field(l_route, "y", jr.get_field(l_previous, "y"))
            jr.set_field(l_route, "speed", jr.get_field(l_previous, "speed"))
            jr.set_field(l_route, "angle", jr.get_field(l_previous, "angle"))
            jr.set_field(l_route, "heading", jr.get_field(l_previous, "heading"))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "routes"), "put_2", [l_layer, l_route])
            let l_grid = jr.call(jr.get_field(this, "grids"), "get_1", [l_layer])
            case jr.truth(jr.ne(l_grid, jr.JNull)) {
            True -> {
            jr.call(this, "plan_8", [l_route, l_layer, jr.aget(l_grid, jr.JInt(0)), jr.aget(l_grid, jr.JInt(1)), jr.ne(jr.aget(l_grid, jr.JInt(2)), jr.JInt(0)), jr.aget(l_grid, jr.JInt(3)), jr.aget(l_grid, jr.JInt(4)), jr.aget(l_grid, jr.JInt(5))])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(l_route, "points"), "isEmpty_0", [])) { True -> jr.ne(l_previous, jr.JNull) False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(l_previous, "next"), jr.call(jr.get_field(l_previous, "points"), "size_0", [])) False -> jr.JBool(False) }) { True -> jr.eq(jr.call_static("Math", "round_1", [jr.get_field(l_previous, "x")]), jr.call(jr.get_field(l_layer, "gdObject"), "X_0", [])) False -> jr.JBool(False) }) { True -> jr.eq(jr.call_static("Math", "round_1", [jr.get_field(l_previous, "y")]), jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(l_previous, "failedRefresh", jr.JBool(True))
                jr.call(jr.get_field(this, "routes"), "put_2", [l_layer, l_previous])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m40__cellcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_costs, l_index, l_x, l_y, l_border_x, l_border_y] = jargs
    let l_index = jr.as_i(l_index)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_border_x = jr.as_i(l_border_x)
    let l_border_y = jr.as_i(l_border_y)
        case jr.truth(jr.eq(jr.aget(l_costs, l_index), jr.JDouble(0.0))) {
            True -> {
            jr.aset(l_costs, l_index, jr.as_d(jr.call(this, "cost_4", [l_x, l_y, l_border_x, l_border_y])))
            Nil
        }
            False -> Nil
        }
    jr.as_d(jr.aget(l_costs, l_index))
}

fn c1_m41__cost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_border_x, l_border_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_border_x = jr.as_i(l_border_x)
    let l_border_y = jr.as_i(l_border_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "navigationCells"), "isEmpty_0", []))) {
            True -> {
            let l_col = jr.as_i(jr.call_static("Math", "floorDiv_2", [jr.sub(l_x, jr.get_field(this, "originX")), jr.get_field(this, "cellWidth")]))
            let l_row = jr.as_i(jr.call_static("Math", "floorDiv_2", [jr.sub(l_y, jr.get_field(this, "originY")), jr.get_field(this, "cellHeight")]))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_col, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_row, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_col, jr.get_field(this, "columns")) }) { True -> jr.JBool(True) False -> jr.ge(l_row, jr.get_field(this, "rows")) }) {
                True -> {
                jr.ret(jr.as_d(jr.to_d(jr.JInt(-1))))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.eq(jr.call(jr.get_field(this, "navigationCells"), "charAt_1", [jr.add(jr.mul(l_row, jr.get_field(this, "columns")), l_col)]), jr.JChar(49))) { True -> jr.JInt(-1) False -> jr.JInt(1) })))
            Nil
        }
            False -> Nil
        }
            let l_rate = jr.cell(jr.as_d(jr.JDouble(1.0)))
            jr.for_each_simple(jr.get_field(this, "obstacles"), fn(l_set) { {
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(l_set, "objects"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_obstacle = jr.call(jr.get_field(l_set, "objects"), "get_1", [jr.get(l_i)])
                case jr.truth(jr.call(l_obstacle, "isDestroyed_0", [])) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_obj = jr.get_field(l_obstacle, "gdObject")
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.sub(jr.call(l_obj, "X_0", []), l_border_x))) { True -> jr.lt(l_x, jr.add(jr.add(jr.call(l_obj, "X_0", []), jr.get_field(l_obj, "width")), l_border_x)) False -> jr.JBool(False) }) { True -> jr.ge(l_y, jr.sub(jr.call(l_obj, "Y_0", []), l_border_y)) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.add(jr.add(jr.call(l_obj, "Y_0", []), jr.get_field(l_obj, "height")), l_border_y)) False -> jr.JBool(False) }) {
                    True -> {
                    case jr.truth(jr.lt(jr.get_field(l_set, "cost"), jr.JInt(0))) {
                        True -> {
                        jr.ret(jr.as_d(jr.to_d(jr.JInt(-1))))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_rate, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_rate), jr.get_field(l_set, "cost")])))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        } })
            jr.ret(jr.as_d(jr.get(l_rate)))
        jr.JNull
    })
}

fn c1_m42__plan(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_route, l_layer, l_width, l_height, l_diagonal, l_border, l_offset_x, l_offset_y] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_border = jr.as_i(l_border)
    let l_offset_x = jr.as_i(l_offset_x)
    let l_offset_y = jr.as_i(l_offset_y)
    jr.method(fn() {
            jr.set_field(l_route, "pending", jr.JBool(False))
            let l_obj = jr.get_field(l_layer, "gdObject")
            case jr.truth(jr.ne(jr.get_field(this, "provider"), jr.get_static("GDPathMotion", "GRID"))) {
            True -> {
            jr.call(this, "findRoute_5", [jr.call(l_obj, "X_0", []), jr.call(l_obj, "Y_0", []), jr.get_field(l_route, "targetX"), jr.get_field(l_route, "targetY"), jr.get_field(l_route, "points")])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_half_width = jr.as_i(case jr.truth(case jr.truth(jr.call(l_layer, "hasPathOrigin_0", [])) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "navigationCells"), "isEmpty_0", [])) }) { True -> jr.JInt(0) False -> jr.div(jr.get_field(l_obj, "width"), jr.JInt(2)) })
            let l_half_height = jr.as_i(case jr.truth(case jr.truth(jr.call(l_layer, "hasPathOrigin_0", [])) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "navigationCells"), "isEmpty_0", [])) }) { True -> jr.JInt(0) False -> jr.div(jr.get_field(l_obj, "height"), jr.JInt(2)) })
            let l_border_x = jr.as_i(jr.add(l_half_width, l_border))
            let l_border_y = jr.as_i(jr.add(l_half_height, l_border))
            let l_sx = jr.as_i(jr.call_static("Math", "floorDiv_2", [jr.sub(jr.add(jr.call(l_obj, "X_0", []), l_half_width), l_offset_x), l_width]))
            let l_sy = jr.as_i(jr.call_static("Math", "floorDiv_2", [jr.sub(jr.add(jr.call(l_obj, "Y_0", []), l_half_height), l_offset_y), l_height]))
            let l_tx = jr.as_i(jr.call_static("Math", "floorDiv_2", [jr.sub(jr.add(jr.get_field(l_route, "targetX"), l_half_width), l_offset_x), l_width]))
            let l_ty = jr.as_i(jr.call_static("Math", "floorDiv_2", [jr.sub(jr.add(jr.get_field(l_route, "targetY"), l_half_height), l_offset_y), l_height]))
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_sx, l_tx)) { True -> jr.JBool(True) False -> jr.ne(l_sy, l_ty) }) { True -> jr.lt(jr.call(this, "cost_4", [jr.add(jr.add(l_offset_x, jr.mul(l_tx, l_width)), jr.div(l_width, jr.JInt(2))), jr.add(jr.add(l_offset_y, jr.mul(l_ty, l_height)), jr.div(l_height, jr.JInt(2))), l_border_x, l_border_y]), jr.JDouble(0.0)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_left = jr.as_i(jr.sub(jr.call_static("Math", "min_2", [l_sx, l_tx]), jr.JInt(32)))
            let l_top = jr.as_i(jr.sub(jr.call_static("Math", "min_2", [l_sy, l_ty]), jr.JInt(32)))
            let l_cols = jr.as_i(jr.add(jr.call_static("Math", "abs_1", [jr.sub(l_tx, l_sx)]), jr.JInt(65)))
            let l_rows = jr.as_i(jr.add(jr.call_static("Math", "abs_1", [jr.sub(l_ty, l_sy)]), jr.JInt(65)))
            case jr.truth(case jr.truth(case jr.truth(jr.lt(l_cols, jr.JInt(1))) { True -> jr.JBool(True) False -> jr.lt(l_rows, jr.JInt(1)) }) { True -> jr.JBool(True) False -> jr.gt(jr.mul(jr.to_j(l_cols), jr.to_j(l_rows)), jr.JLong(1000000)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_size = jr.as_i(jr.mul(l_cols, l_rows))
            let l_start = jr.as_i(jr.sub(jr.add(jr.mul(jr.sub(l_sy, l_top), l_cols), l_sx), l_left))
            let l_end = jr.as_i(jr.sub(jr.add(jr.mul(jr.sub(l_ty, l_top), l_cols), l_tx), l_left))
            let l_distances = jr.new_array("D", 1, [l_size])
            let l_costs = jr.new_array("D", 1, [l_size])
            let l_parent = jr.new_array("I", 1, [l_size])
            let l_visited = jr.new_array("Z", 1, [l_size])
            let l_queue = jr.new("PriorityQueue", [])
            jr.call(l_queue, "add_1", [jr.new("GDPathMotion$Node", [l_start, jr.JInt(0)])])
            jr.while_loop("", fn() { jr.not(jr.call(l_queue, "isEmpty_0", [])) }, fn() {
            let l_id = jr.as_i(jr.get_field(jr.call(l_queue, "remove_0", []), "id"))
            case jr.truth(jr.aget(l_visited, l_id)) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.aset(l_visited, l_id, jr.JBool(True))
            case jr.truth(jr.eq(l_id, l_end)) {
                True -> {
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            let l_x = jr.as_i(jr.rem(l_id, l_cols))
            let l_y = jr.as_i(jr.div(l_id, l_cols))
            {
                let l_dy = jr.cell(jr.as_i(jr.JInt(-1)))
                jr.for_simple(fn() { jr.le(jr.get(l_dy), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_dy) }, fn(jv) { jr.set(l_dy, jv) }, 1, True) Nil }, fn() {
                {
                    let l_dx = jr.cell(jr.as_i(jr.JInt(-1)))
                    jr.for_loop("", fn() { jr.le(jr.get(l_dx), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_dx) }, fn(jv) { jr.set(l_dx, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(l_diagonal)) { True -> jr.ne(jr.mul(jr.get(l_dx), jr.get(l_dy)), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> jr.lt(jr.add(l_x, jr.get(l_dx)), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(jr.add(l_x, jr.get(l_dx)), l_cols) }) { True -> jr.JBool(True) False -> jr.lt(jr.add(l_y, jr.get(l_dy)), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(jr.add(l_y, jr.get(l_dy)), l_rows) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_next = jr.as_i(jr.add(jr.add(l_id, jr.get(l_dx)), jr.mul(jr.get(l_dy), l_cols)))
                    case jr.truth(jr.aget(l_visited, l_next)) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_px = jr.as_i(jr.add(jr.add(l_offset_x, jr.mul(jr.add(jr.add(l_x, jr.get(l_dx)), l_left), l_width)), jr.div(l_width, jr.JInt(2))))
                    let l_py = jr.as_i(jr.add(jr.add(l_offset_y, jr.mul(jr.add(jr.add(l_y, jr.get(l_dy)), l_top), l_height)), jr.div(l_height, jr.JInt(2))))
                    let l_cost = jr.as_d(jr.call(this, "cellCost_6", [l_costs, l_next, l_px, l_py, l_border_x, l_border_y]))
                    case jr.truth(case jr.truth(jr.lt(l_cost, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> case jr.truth(jr.ne(jr.mul(jr.get(l_dx), jr.get(l_dy)), jr.JInt(0))) { True -> case jr.truth(jr.lt(jr.call(this, "cellCost_6", [l_costs, jr.sub(l_next, jr.get(l_dx)), jr.sub(l_px, jr.mul(jr.get(l_dx), l_width)), l_py, l_border_x, l_border_y]), jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.lt(jr.call(this, "cellCost_6", [l_costs, jr.sub(l_next, jr.mul(jr.get(l_dy), l_cols)), l_px, jr.sub(l_py, jr.mul(jr.get(l_dy), l_height)), l_border_x, l_border_y]), jr.JDouble(0.0)) } False -> jr.JBool(False) } }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_d = jr.as_d(jr.add(jr.aget(l_distances, l_id), jr.mul(jr.call_static("Math", "hypot_2", [jr.mul(jr.get(l_dx), l_width), jr.mul(jr.get(l_dy), l_height)]), l_cost)))
                    case jr.truth(case jr.truth(jr.ne(jr.aget(l_distances, l_next), jr.JDouble(0.0))) { True -> jr.le(jr.aget(l_distances, l_next), l_d) False -> jr.JBool(False) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    jr.aset(l_distances, l_next, jr.as_d(l_d))
                    jr.aset(l_parent, l_next, jr.as_i(l_id))
                    jr.call(l_queue, "add_1", [jr.new("GDPathMotion$Node", [l_next, jr.add(l_d, jr.call_static("Math", "hypot_2", [jr.mul(jr.sub(jr.sub(jr.sub(l_tx, l_x), jr.get(l_dx)), l_left), l_width), jr.mul(jr.sub(jr.sub(jr.sub(l_ty, l_y), jr.get(l_dy)), l_top), l_height)]))])])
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
            case jr.truth(jr.not(jr.aget(l_visited, l_end))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(l_route, "points"), "add_1", [jr.array_of("I", [jr.get_field(l_route, "targetX"), jr.get_field(l_route, "targetY")])])
            case jr.truth(jr.ne(l_end, l_start)) {
            True -> {
            {
                let l_v = jr.cell(jr.as_i(jr.aget(l_parent, l_end)))
                jr.for_simple(fn() { jr.ne(jr.get(l_v), l_start) }, fn() { jr.set(l_v, jr.as_i(jr.aget(l_parent, jr.get(l_v)))) Nil }, fn() {
                jr.call(jr.get_field(l_route, "points"), "add_1", [jr.array_of("I", [jr.sub(jr.add(jr.add(l_offset_x, jr.mul(jr.add(jr.rem(jr.get(l_v), l_cols), l_left), l_width)), jr.div(l_width, jr.JInt(2))), l_half_width), jr.sub(jr.add(jr.add(l_offset_y, jr.mul(jr.add(jr.div(jr.get(l_v), l_cols), l_top), l_height)), jr.div(l_height, jr.JInt(2))), l_half_height)])])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.call_static("Collections", "reverse_1", [jr.get_field(l_route, "points")])
        jr.JNull
    })
}

fn c1_m43__findroute(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_tx, l_ty, l_points] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_tx = jr.as_i(l_tx)
    let l_ty = jr.as_i(l_ty)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.call(this, "traversable_2", [l_x, l_y]))) { True -> jr.JBool(True) False -> jr.not(jr.call(this, "traversable_2", [l_tx, l_ty])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_path = jr.call(jr.get_field(this, "provider"), "findPath_4", [jr.add(jr.call_static("Math", "floorDiv_2", [jr.sub(l_x, jr.get_field(this, "originX")), jr.get_field(this, "cellWidth")]), jr.JFloat(0.5)), jr.add(jr.call_static("Math", "floorDiv_2", [jr.sub(l_y, jr.get_field(this, "originY")), jr.get_field(this, "cellHeight")]), jr.JFloat(0.5)), jr.add(jr.call_static("Math", "floorDiv_2", [jr.sub(l_tx, jr.get_field(this, "originX")), jr.get_field(this, "cellWidth")]), jr.JFloat(0.5)), jr.add(jr.call_static("Math", "floorDiv_2", [jr.sub(l_ty, jr.get_field(this, "originY")), jr.get_field(this, "cellHeight")]), jr.JFloat(0.5))])
            case jr.truth(jr.eq(jr.alen(l_path), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(3)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.sub(jr.alen(l_path), jr.JInt(3))) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(3)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
            jr.call(l_points, "add_1", [jr.array_of("I", [jr.add(jr.get_field(this, "originX"), jr.call_static("Math", "round_1", [jr.mul(jr.aget(l_path, jr.get(l_i)), jr.to_f(jr.get_field(this, "cellWidth")))])), jr.add(jr.get_field(this, "originY"), jr.call_static("Math", "round_1", [jr.mul(jr.aget(l_path, jr.add(jr.get(l_i), jr.JInt(1))), jr.to_f(jr.get_field(this, "cellHeight")))]))])])
            Nil
        })
            Nil
        }
            jr.call(l_points, "add_1", [jr.array_of("I", [l_tx, l_ty])])
        jr.JNull
    })
}

fn c1_m44__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_milliseconds, l_cell_width, l_cell_height, l_diagonal, l_speed, l_acceleration, l_rotate, l_rotation_speed, l_offset, l_border, l_offset_x, l_offset_y] = jargs
    let l_milliseconds = jr.as_j(l_milliseconds)
    let l_cell_width = jr.as_i(l_cell_width)
    let l_cell_height = jr.as_i(l_cell_height)
    let l_speed = jr.as_d(l_speed)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_rotation_speed = jr.as_d(l_rotation_speed)
    let l_offset = jr.as_d(l_offset)
    let l_border = jr.as_i(l_border)
    let l_offset_x = jr.as_i(l_offset_x)
    let l_offset_y = jr.as_i(l_offset_y)
    jr.method(fn() {
            let l_route = jr.call(jr.get_field(this, "routes"), "get_1", [l_layer])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "grids"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "grids"), "put_2", [l_layer, jr.array_of("I", [jr.call_static("Math", "max_2", [jr.JInt(1), l_cell_width]), jr.call_static("Math", "max_2", [jr.JInt(1), l_cell_height]), case jr.truth(l_diagonal) { True -> jr.JInt(1) False -> jr.JInt(0) }, l_border, l_offset_x, l_offset_y])])
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.eq(l_route, jr.JNull)) { True -> jr.JBool(True) False -> jr.le(l_milliseconds, jr.JLong(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_obj = jr.get_field(l_layer, "gdObject")
            case jr.truth(jr.get_field(l_route, "pending")) {
            True -> {
            jr.call(this, "plan_8", [l_route, l_layer, jr.call_static("Math", "max_2", [jr.JInt(1), l_cell_width]), jr.call_static("Math", "max_2", [jr.JInt(1), l_cell_height]), l_diagonal, l_border, l_offset_x, l_offset_y])
            Nil
        }
            False -> Nil
        }
            let l_seconds = jr.as_d(jr.mul(jr.to_d(l_milliseconds), jr.JDouble(0.001)))
            let l_limit_speed = jr.as_d(jr.call(jr.get_field(this, "speedLimits"), "getOrDefault_2", [l_layer, l_speed]))
            jr.set_field(l_route, "speed", case jr.truth(jr.gt(l_acceleration, jr.JDouble(0.0))) { True -> jr.call_static("Math", "min_2", [l_limit_speed, jr.add(jr.get_field(l_route, "speed"), jr.mul(l_acceleration, l_seconds))]) False -> l_limit_speed })
            let l_remaining = jr.cell(jr.as_d(jr.mul(jr.get_field(l_route, "speed"), l_seconds)))
            jr.while_loop("", fn() { case jr.truth(jr.lt(jr.get_field(l_route, "next"), jr.call(jr.get_field(l_route, "points"), "size_0", []))) { True -> jr.gt(jr.get(l_remaining), jr.JDouble(0.0)) False -> jr.JBool(False) } }, fn() {
            let l_point = jr.call(jr.get_field(l_route, "points"), "get_1", [jr.get_field(l_route, "next")])
            let l_dx = jr.as_d(jr.sub(jr.aget(l_point, jr.JInt(0)), jr.get_field(l_route, "x")))
            let l_dy = jr.as_d(jr.sub(jr.aget(l_point, jr.JInt(1)), jr.get_field(l_route, "y")))
            let l_distance = jr.as_d(jr.call_static("Math", "hypot_2", [l_dx, l_dy]))
            case jr.truth(jr.gt(l_distance, jr.JDouble(0.0))) {
                True -> {
                jr.set_field(l_route, "heading", jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [l_dy, l_dx])]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(l_rotate) { True -> jr.gt(l_distance, jr.JDouble(0.0)) False -> jr.JBool(False) }) {
                True -> {
                let l_turn = jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(jr.add(jr.get_field(l_route, "heading"), l_offset), jr.get_field(l_route, "angle")), jr.JInt(360)]))
                let l_limit = jr.as_d(jr.mul(l_rotation_speed, l_seconds))
                jr.compound(fn() { jr.get_field(l_route, "angle") }, fn(jv) { jr.add(jv, jr.call_static("Math", "max_2", [jr.neg(l_limit), jr.call_static("Math", "min_2", [l_turn, l_limit])])) }, fn(jv) { jr.set_field(l_route, "angle", jv) })
                jr.call(l_obj, "setAngle_2", [jr.to_s(jr.call_static("Math", "round_1", [jr.get_field(l_route, "angle")])), l_layer])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.le(l_distance, jr.get(l_remaining))) {
                True -> {
                jr.set_field(l_route, "x", jr.aget(l_point, jr.JInt(0)))
                jr.set_field(l_route, "y", jr.aget(l_point, jr.JInt(1)))
                jr.compound(fn() { jr.get(l_remaining) }, fn(jv) { jr.sub(jv, l_distance) }, fn(jv) { jr.set(l_remaining, jv) })
                jr.incr(fn() { jr.get_field(l_route, "next") }, fn(jv) { jr.set_field(l_route, "next", jv) }, 1, True)
                Nil
            }
                False -> {
                jr.compound(fn() { jr.get_field(l_route, "x") }, fn(jv) { jr.add(jv, jr.div(jr.mul(l_dx, jr.get(l_remaining)), l_distance)) }, fn(jv) { jr.set_field(l_route, "x", jv) })
                jr.compound(fn() { jr.get_field(l_route, "y") }, fn(jv) { jr.add(jv, jr.div(jr.mul(l_dy, jr.get(l_remaining)), l_distance)) }, fn(jv) { jr.set_field(l_route, "y", jv) })
                jr.brk("")
                Nil
            }
            }
            Nil
        })
            case jr.truth(jr.not(jr.call(jr.get_field(l_route, "points"), "isEmpty_0", []))) {
            True -> {
            jr.call(l_obj, "setX_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_route, "x")]))])
            jr.call(l_obj, "setY_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_route, "y")]))])
            jr.call(l_layer, "updatePosition_0", [])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ge(jr.get_field(l_route, "next"), jr.call(jr.get_field(l_route, "points"), "size_0", []))) {
            True -> {
            jr.call(jr.get_field(this, "routes"), "remove_1", [l_layer])
            Nil
        }
            False -> Nil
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
        "GDPathMotion",
        "org.allbinary.game.canvas.GDPathMotion",
        "Object",
        [],
        False,
        [#("provider", jr.JNull), #("obstacles", jr.JNull), #("speedLimits", jr.JNull), #("grids", jr.JNull), #("routes", jr.JNull), #("navigationCells", jr.JNull), #("originX", jr.JInt(0)), #("originY", jr.JInt(0)), #("columns", jr.JInt(0)), #("rows", jr.JInt(0)), #("cellWidth", jr.JInt(0)), #("cellHeight", jr.JInt(0)), #("navigationObstacles", jr.JNull)],
        [#("GRID", jr.JNull), #("factory", jr.JNull), #("EMPTY", jr.JNull)],
        [
            jr.Method("registerNavigation_1", ["GDPathMotion$NavigationFactory"], True, c1_m6__registernavigation), 
            jr.Method("movingAround_3", ["GDGameLayer", "double", "double"], False, c1_m10__movingaround), 
            jr.Method("speed_1", ["GDGameLayer"], False, c1_m11__speed), 
            jr.Method("found_1", ["GDGameLayer"], False, c1_m12__found), 
            jr.Method("paint_4", ["GDGameLayer", "Graphics", "int", "int"], False, c1_m13__paint), 
            jr.Method("limit_1", ["GDGameLayer"], False, c1_m17__limit), 
            jr.Method("setSpeedLimit_2", ["GDGameLayer", "double"], False, c1_m18__setspeedlimit), 
            jr.Method("containsObstacle_1", ["GDGameLayer"], False, c1_m29__containsobstacle), 
            jr.Method("traversable_2", ["int", "int"], False, c1_m30__traversable), 
            jr.Method("setNavigation_8", ["String", "int", "int", "int", "int", "int", "int", "String"], False, c1_m31__setnavigation), 
            jr.Method("distanceSquared_1", ["GDGameLayer"], False, c1_m32__distancesquared), 
            jr.Method("moving_1", ["GDGameLayer"], False, c1_m33__moving), 
            jr.Method("reached_1", ["GDGameLayer"], False, c1_m34__reached), 
            jr.Method("stepNavigation_12", ["GDGameLayer", "GDInstructionState", "String", "long", "double", "double", "boolean", "double", "double", "String", "int", "double"], False, c1_m35__stepnavigation), 
            jr.Method("clear_0", [], False, c1_m36__clear), 
            jr.Method("beginFrame_0", [], False, c1_m37__beginframe), 
            jr.Method("obstacles_3", ["BasicArrayList", "boolean", "double"], False, c1_m38__obstacles), 
            jr.Method("destination_3", ["GDGameLayer", "int", "int"], False, c1_m39__destination), 
            jr.Method("cellCost_6", ["doubleArr", "int", "int", "int", "int", "int"], False, c1_m40__cellcost), 
            jr.Method("cost_4", ["int", "int", "int", "int"], False, c1_m41__cost), 
            jr.Method("plan_8", ["GDPathMotion$Route", "GDGameLayer", "int", "int", "boolean", "int", "int", "int"], False, c1_m42__plan), 
            jr.Method("findRoute_5", ["int", "int", "int", "int", "ArrayList"], False, c1_m43__findroute), 
            jr.Method("step_13", ["GDGameLayer", "long", "int", "int", "boolean", "double", "double", "boolean", "double", "double", "int", "int", "int"], False, c1_m44__step), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDPathMotion$Navigation

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDPathMotion$Navigation",
        "org.allbinary.game.canvas.GDPathMotion$Navigation",
        "Object",
        [],
        True,
        [],
        [],
        [],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDPathMotion$NavigationFactory

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDPathMotion$NavigationFactory",
        "org.allbinary.game.canvas.GDPathMotion$NavigationFactory",
        "Object",
        [],
        True,
        [],
        [],
        [],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDPathMotion$1

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m1__findpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_tx, l_ty] = jargs
    let l_x = jr.as_f(l_x)
    let l_y = jr.as_f(l_y)
    let l_tx = jr.as_f(l_tx)
    let l_ty = jr.as_f(l_ty)
    jr.new_array("F", 1, [jr.JInt(0)])
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDPathMotion$Navigation", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDPathMotion$1",
        "org.allbinary.game.canvas.GDPathMotion$1",
        "GDPathMotion$Navigation",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("findPath_4", ["float", "float", "float", "float"], False, c4_m1__findpath), 
            jr.Method("jinit_0", [], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GDPathMotion$2

fn c5_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m1__bake(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cells, l_columns, l_rows] = jargs
    let l_columns = jr.as_i(l_columns)
    let l_rows = jr.as_i(l_rows)
    jr.get_static("GDPathMotion", "GRID")
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDPathMotion$NavigationFactory", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GDPathMotion$2",
        "org.allbinary.game.canvas.GDPathMotion$2",
        "GDPathMotion$NavigationFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("bake_3", ["String", "int", "int"], False, c5_m1__bake), 
            jr.Method("jinit_0", [], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GDPathMotion$Obstacle

fn c6_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c6_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c6_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_objects, l_cost] = jargs
    let l_cost = jr.as_d(l_cost)
    jr.super_init("Object", this, [])
    c6_jfields(this)
            jr.set_field(this, "objects", l_objects)
            jr.set_field(this, "cost", jr.as_d(l_cost))
    this
}

fn c6_class() -> jr.Class {
    jr.Class(
        "GDPathMotion$Obstacle",
        "org.allbinary.game.canvas.GDPathMotion$Obstacle",
        "Object",
        [],
        False,
        [#("objects", jr.JNull), #("cost", jr.JDouble(0.0))],
        [],
        [
            jr.Method("jinit_2", ["BasicArrayList", "double"], False, c6_jinit3)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GDPathMotion$Node

fn c7_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c7_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c7_m4__compareto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_other] = jargs
    jr.as_i(jr.call_static("Double", "compare_2", [jr.get_field(this, "score"), jr.get_field(l_other, "score")]))
}

fn c7_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_score] = jargs
    let l_id = jr.as_i(l_id)
    let l_score = jr.as_d(l_score)
    jr.super_init("Object", this, [])
    c7_jfields(this)
            jr.set_field(this, "id", jr.as_i(l_id))
            jr.set_field(this, "score", jr.as_d(l_score))
    this
}

fn c7_class() -> jr.Class {
    jr.Class(
        "GDPathMotion$Node",
        "org.allbinary.game.canvas.GDPathMotion$Node",
        "Object",
        ["Comparable"],
        False,
        [#("id", jr.JInt(0)), #("score", jr.JDouble(0.0))],
        [],
        [
            jr.Method("compareTo_1", ["GDPathMotion$Node"], False, c7_m4__compareto), 
            jr.Method("jinit_2", ["int", "double"], False, c7_jinit3)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GDPathMotion$Route

fn c8_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "points", jr.new("ArrayList", []))
    jr.set_field(this, "pending", jr.JBool(True))
    jr.JNull
}

fn c8_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c8_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.super_init("Object", this, [])
    c8_jfields(this)
            jr.set_field(this, "x", jr.as_d(jr.to_d(jr.call(l_any_type, "X_0", []))))
            jr.set_field(this, "y", jr.as_d(jr.to_d(jr.call(l_any_type, "Y_0", []))))
            jr.set_field(this, "angle", jr.as_d(jr.to_d(jr.call(l_any_type, "Angle_0", []))))
            jr.set_field(this, "targetX", jr.as_i(l_x))
            jr.set_field(this, "targetY", jr.as_i(l_y))
    this
}

fn c8_class() -> jr.Class {
    jr.Class(
        "GDPathMotion$Route",
        "org.allbinary.game.canvas.GDPathMotion$Route",
        "Object",
        [],
        False,
        [#("points", jr.JNull), #("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("speed", jr.JDouble(0.0)), #("angle", jr.JDouble(0.0)), #("heading", jr.JDouble(0.0)), #("targetX", jr.JInt(0)), #("targetY", jr.JInt(0)), #("next", jr.JInt(0)), #("pending", jr.JBool(False)), #("failedRefresh", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_3", ["GDObject", "int", "int"], False, c8_jinit12)],
        c8_jfields,
        c8_jclinit,
    )
}

