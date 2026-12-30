// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDLinkedGrid

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__enqueue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_open, l_node] = jargs
        let l_left = jr.cell(jr.as_i(jr.JInt(0)))
        let l_right = jr.cell(jr.as_i(jr.call(l_open, "size_0", [])))
        jr.while_simple(fn() { jr.lt(jr.get(l_left), jr.get(l_right)) }, fn() {
            let l_middle = jr.as_i(jr.div(jr.add(jr.get(l_left), jr.get(l_right)), jr.JInt(2)))
            let l_current = jr.call(l_open, "get_1", [l_middle])
            case jr.truth(case jr.truth(jr.lt(jr.get_field(l_current, "cost"), jr.get_field(l_node, "cost"))) { True -> jr.JBool(True) False -> case jr.truth(jr.eq(jr.get_field(l_current, "cost"), jr.get_field(l_node, "cost"))) { True -> jr.lt(jr.get_field(l_current, "depth"), jr.get_field(l_node, "depth")) False -> jr.JBool(False) } }) {
                True -> {
                jr.set(l_right, jr.as_i(l_middle))
                Nil
            }
                False -> {
                jr.set(l_left, jr.as_i(jr.add(l_middle, jr.JInt(1))))
                Nil
            }
            }
            Nil
        })
        jr.call(l_open, "add_2", [jr.get(l_left), l_node])
    jr.JNull
}

fn c1_m6__pathaction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_operation] = jargs
        jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(0)]), jr.get_field(l_data, "selection")])
        let l_terrain = jr.new("ArrayList", [])
        let l_destinations = jr.new("ArrayList", [])
        case jr.truth(jr.call(l_operation, "equals_1", [jr.JStr("MoveTo")])) {
            True -> {
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(2)]), l_terrain])
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(3)]), l_destinations])
            Nil
        }
            False -> Nil
        }
        let l_result = jr.cell(jr.JBool(False))
        {
            jr.set_field(l_data, "selected", jr.JInt(0))
            jr.for_loop("", fn() { jr.lt(jr.get_field(l_data, "selected"), jr.call(jr.get_field(l_data, "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get_field(l_data, "selected") }, fn(jv) { jr.set_field(l_data, "selected", jv) }, 1, True) Nil }, fn() {
            let l_actor = jr.call(jr.get_field(l_data, "selection"), "get_1", [jr.get_field(l_data, "selected")])
            case jr.truth(jr.call(l_actor, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(l_operation, "equals_1", [jr.JStr("MoveTo")])) {
                True -> {
                let l_motion = jr.new("GDLinkedGrid$Motion", [])
                case jr.truth(jr.call(l_motion, "route_5", [l_data, l_actor, l_terrain, l_destinations, jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(4)])])])) {
                    True -> {
                    jr.call(jr.get_field(jr.get_field(l_data, "state"), "linkMotion"), "put_2", [l_actor, l_motion])
                    jr.set(l_result, jr.JBool(True))
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(jr.get_field(l_data, "state"), "linkMotion"), "remove_1", [l_actor])
                    Nil
                }
                }
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_motion = jr.call(jr.get_field(jr.get_field(l_data, "state"), "linkMotion"), "get_1", [l_actor])
            case jr.truth(jr.eq(l_motion, jr.JNull)) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(l_operation, "equals_1", [jr.JStr("ForgetPath")])) {
                True -> {
                jr.call(jr.get_field(jr.get_field(l_data, "state"), "linkMotion"), "remove_1", [l_actor])
                jr.set(l_result, jr.JBool(True))
                Nil
            }
                False -> case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_operation, "equals_1", [jr.JStr("HasReachedNode")])) { True -> jr.get_field(l_motion, "atNode") False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(l_operation, "equals_1", [jr.JStr("HasReachedDestination")])) { True -> jr.call(l_motion, "arrived_0", []) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(l_operation, "equals_1", [jr.JStr("IsMoving")])) { True -> jr.call(l_motion, "moving_0", []) False -> jr.JBool(False) } }) {
                True -> {
                jr.set(l_result, jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
            Nil
        }
    jr.get(l_result)
}

fn c1_m7__reach(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_node, l_weighted] = jargs
    let l_node = jr.as_i(l_node)
    jr.method(fn() {
            let l_matches = jr.call(jr.get_field(l_data, "state"), "picks_1", [l_node])
            jr.call(l_matches, "reset_0", [])
            let l_candidates = jr.new("ArrayList", [])
            jr.call(l_data, "collectScene_2", [jr.call(l_data, "p_1", [jr.JInt(1)]), l_candidates])
            jr.for_each_simple(l_candidates, fn(l_layer) { {
            jr.call(l_matches, "consider_1", [l_layer])
            Nil
        } })
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(1)]), l_candidates])
            let l_available = jr.new("IdentityHashMap", [])
            jr.for_each_simple(l_candidates, fn(l_layer) { {
            case jr.truth(jr.not(jr.call(l_layer, "isDestroyed_0", []))) {
                True -> {
                jr.call(l_available, "put_2", [l_layer, jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            let l_targets = jr.new("ArrayList", [])
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(2)]), l_targets])
            case jr.truth(case jr.truth(jr.call(l_targets, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(l_available, "isEmpty_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_initial = case jr.truth(l_weighted) { True -> jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(3)])]) False -> jr.JStr("") }
            let l_limit = jr.as_d(jr.call(l_data, "n_1", [case jr.truth(l_weighted) { True -> jr.JInt(4) False -> jr.JInt(3) }]))
            let l_cost_class = jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [case jr.truth(l_weighted) { True -> jr.JInt(5) False -> jr.JInt(4) }])])
            let l_max_depth = jr.as_d(case jr.truth(l_weighted) { True -> jr.call(l_data, "n_1", [jr.JInt(6)]) False -> jr.get_static("Integer", "MAX_VALUE") })
            let l_skip_first = case jr.truth(l_weighted) { True -> case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(l_data, "p_1", [jr.JInt(7)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(l_data, "p_1", [jr.JInt(7)])]) } False -> jr.JBool(False) }
            let l_path = jr.concat(jr.JStr("linktools_Cost."), l_cost_class)
            let l_open = jr.new("ArrayList", [])
            jr.for_each("", l_targets, fn(l_target) { {
            case jr.truth(jr.call(l_target, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_start = jr.as_d(case jr.truth(jr.call(l_initial, "isEmpty_0", [])) { True -> jr.JInt(0) False -> jr.call(l_data, "numericVariable_2", [jr.get_field(l_target, "gdObject"), l_initial]) })
            jr.call(jr.get_field(l_data, "variables"), "set_3", [jr.get_field(l_target, "gdObject"), jr.get_static("GDLinkedGrid", "DISTANCE"), l_start])
            jr.call_static("GDLinkedGrid", "enqueue_2", [l_open, jr.new("GDLinkedGrid$Node", [l_target, l_start, jr.JInt(0)])])
            Nil
        } })
            let l_found = jr.cell(jr.JBool(False))
            jr.while_loop("", fn() { jr.not(jr.call(l_open, "isEmpty_0", [])) }, fn() {
            let l_current = jr.call(l_open, "remove_1", [jr.sub(jr.call(l_open, "size_0", []), jr.JInt(1))])
            case jr.truth(jr.ge(jr.get_field(l_current, "depth"), l_max_depth)) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_links = jr.get_field(jr.get_field(l_current, "layer"), "linkedGDGameLayerList")
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_links, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_next = jr.call(l_links, "get_1", [jr.get(l_i)])
                case jr.truth(jr.not(jr.call(l_available, "containsKey_1", [l_next]))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.not(jr.call(l_cost_class, "isEmpty_0", []))) { True -> jr.not(jr.call(jr.get_field(l_data, "variables"), "has_2", [jr.get_field(l_next, "gdObject"), l_path])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_terrain = jr.as_d(case jr.truth(jr.call(l_cost_class, "isEmpty_0", [])) { True -> jr.JInt(1) False -> jr.call(l_data, "numericVariable_2", [jr.get_field(l_next, "gdObject"), l_path]) })
                let l_cost = jr.as_d(case jr.truth(case jr.truth(jr.eq(l_terrain, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> l_weighted }) { True -> l_terrain False -> jr.JInt(1) })
                case jr.truth(jr.gt(jr.add(jr.get_field(l_current, "cost"), l_cost), l_limit)) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_sum = jr.as_d(case jr.truth(case jr.truth(l_skip_first) { True -> jr.eq(jr.get_field(l_current, "depth"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.get_field(l_current, "cost") False -> jr.add(jr.get_field(l_current, "cost"), l_cost) })
                jr.call(l_available, "remove_1", [l_next])
                jr.call(l_matches, "include_1", [l_next])
                jr.set(l_found, jr.JBool(True))
                jr.call(jr.get_field(l_data, "variables"), "set_3", [jr.get_field(l_next, "gdObject"), jr.get_static("GDLinkedGrid", "DISTANCE"), l_sum])
                jr.call_static("GDLinkedGrid", "enqueue_2", [l_open, jr.new("GDLinkedGrid$Node", [l_next, l_sum, jr.add(jr.get_field(l_current, "depth"), jr.JInt(1))])])
                Nil
            })
                Nil
            }
            Nil
        })
            jr.ret(jr.get(l_found))
        jr.JNull
    })
}

fn c1_m8__snap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data] = jargs
    jr.method(fn() {
            let l_width = jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)]))
            let l_height = jr.as_d(jr.call(l_data, "n_1", [jr.JInt(3)]))
            case jr.truth(jr.not(case jr.truth(jr.gt(l_width, jr.JDouble(0.0))) { True -> jr.gt(l_height, jr.JDouble(0.0)) False -> jr.JBool(False) })) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_offset_x = jr.as_d(jr.call(l_data, "n_1", [jr.JInt(4)]))
            let l_offset_y = jr.as_d(jr.call(l_data, "n_1", [jr.JInt(5)]))
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(1)]), jr.get_field(l_data, "selection")])
            jr.for_each("", jr.get_field(l_data, "selection"), fn(l_layer) { {
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_x = jr.as_d(jr.div(jr.sub(jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "X_0", [])), l_offset_x), l_width))
            let l_y = jr.as_d(jr.div(jr.sub(jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", [])), l_offset_y), l_height))
            let l_col = jr.cell(jr.as_j(jr.call_static("Math", "round_1", [jr.mul(jr.JDouble(2.0), l_x)])))
            let l_row = jr.cell(jr.as_j(jr.call_static("Math", "round_1", [jr.mul(jr.JDouble(2.0), l_y)])))
            case jr.truth(jr.ne(jr.rem(jr.add(jr.get(l_col), jr.get(l_row)), jr.JLong(2)), jr.JLong(0))) {
                True -> {
                let l_dx = jr.as_d(jr.sub(l_x, jr.mul(jr.to_d(jr.get(l_col)), jr.JDouble(0.5))))
                let l_dy = jr.as_d(jr.sub(l_y, jr.mul(jr.to_d(jr.get(l_row)), jr.JDouble(0.5))))
                case jr.truth(jr.gt(jr.call_static("Math", "abs_1", [l_dx]), jr.call_static("Math", "abs_1", [l_dy]))) {
                    True -> {
                    jr.compound(fn() { jr.get(l_col) }, fn(jv) { jr.add(jv, jr.to_j(case jr.truth(jr.gt(l_dx, jr.JDouble(0.0))) { True -> jr.JInt(1) False -> jr.JInt(-1) })) }, fn(jv) { jr.set(l_col, jv) })
                    Nil
                }
                    False -> {
                    jr.compound(fn() { jr.get(l_row) }, fn(jv) { jr.add(jv, jr.to_j(case jr.truth(jr.gt(l_dy, jr.JDouble(0.0))) { True -> jr.JInt(1) False -> jr.JInt(-1) })) }, fn(jv) { jr.set(l_row, jv) })
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            jr.call(l_layer, "setPosition_3", [jr.to_i(jr.call_static("Math", "round_1", [jr.add(l_offset_x, jr.mul(jr.mul(jr.to_d(jr.get(l_col)), jr.JDouble(0.5)), l_width))])), jr.to_i(jr.call_static("Math", "round_1", [jr.add(l_offset_y, jr.mul(jr.mul(jr.to_d(jr.get(l_row)), jr.JDouble(0.5)), l_height))])), jr.call(l_layer, "getZP_0", [])])
            jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
            Nil
        } })
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m9__linkisometric(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data] = jargs
    jr.method(fn() {
            let l_width = jr.as_d(jr.call(l_data, "n_1", [jr.JInt(3)]))
            let l_height = jr.as_d(jr.call(l_data, "n_1", [jr.JInt(4)]))
            case jr.truth(jr.not(case jr.truth(jr.gt(l_width, jr.JDouble(0.0))) { True -> jr.gt(l_height, jr.JDouble(0.0)) False -> jr.JBool(False) })) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_diagonal = case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(l_data, "p_1", [jr.JInt(5)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(l_data, "p_1", [jr.JInt(5)])]) }
            let l_neighbors = jr.new("ArrayList", [])
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(1)]), jr.get_field(l_data, "selection")])
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(2)]), l_neighbors])
            jr.for_each("", jr.get_field(l_data, "selection"), fn(l_source) { {
            case jr.truth(jr.call(l_source, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.for_each("", l_neighbors, fn(l_neighbor) { {
                case jr.truth(case jr.truth(jr.eq(l_source, l_neighbor)) { True -> jr.JBool(True) False -> jr.call(l_neighbor, "isDestroyed_0", []) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_x = jr.as_d(jr.call_static("Math", "abs_1", [jr.sub(jr.call(jr.get_field(l_source, "gdObject"), "X_0", []), jr.call(jr.get_field(l_neighbor, "gdObject"), "X_0", []))]))
                let l_y = jr.as_d(jr.call_static("Math", "abs_1", [jr.sub(jr.call(jr.get_field(l_source, "gdObject"), "Y_0", []), jr.call(jr.get_field(l_neighbor, "gdObject"), "Y_0", []))]))
                case jr.truth(case jr.truth(jr.call_static("GDLinkedGrid", "inCell_4", [jr.sub(l_x, jr.mul(l_width, jr.JDouble(0.5))), jr.sub(l_y, jr.mul(l_height, jr.JDouble(0.5))), l_width, l_height])) { True -> jr.JBool(True) False -> case jr.truth(l_diagonal) { True -> case jr.truth(jr.call_static("GDLinkedGrid", "inCell_4", [jr.sub(l_x, l_width), l_y, l_width, l_height])) { True -> jr.JBool(True) False -> jr.call_static("GDLinkedGrid", "inCell_4", [l_x, jr.sub(l_y, l_height), l_width, l_height]) } False -> jr.JBool(False) } }) {
                    True -> {
                    jr.call_static("GDInstruction", "link_2", [l_source, l_neighbor])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            Nil
        } })
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m10__incell(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_width, l_height] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    jr.lt(jr.add(jr.div(jr.call_static("Math", "abs_1", [l_x]), l_width), jr.div(jr.call_static("Math", "abs_1", [l_y]), l_height)), jr.JDouble(0.5))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDLinkedGrid",
        "org.allbinary.game.canvas.GDLinkedGrid",
        "Object",
        [],
        False,
        [],
        [#("DISTANCE", jr.JStr("__linkTools.weightSum"))],
        [
            jr.Method("enqueue_2", ["ArrayList", "GDLinkedGrid$Node"], True, c1_m4__enqueue), 
            jr.Method("pathAction_2", ["GDInstruction", "String"], True, c1_m6__pathaction), 
            jr.Method("reach_3", ["GDInstruction", "int", "boolean"], True, c1_m7__reach), 
            jr.Method("snap_1", ["GDInstruction"], True, c1_m8__snap), 
            jr.Method("linkIsometric_1", ["GDInstruction"], True, c1_m9__linkisometric), 
            jr.Method("inCell_4", ["double", "double", "double", "double"], True, c1_m10__incell), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDLinkedGrid$Node

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_cost, l_depth] = jargs
    let l_cost = jr.as_d(l_cost)
    let l_depth = jr.as_i(l_depth)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "layer", l_layer)
            jr.set_field(this, "cost", jr.as_d(l_cost))
            jr.set_field(this, "depth", jr.as_i(l_depth))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDLinkedGrid$Node",
        "org.allbinary.game.canvas.GDLinkedGrid$Node",
        "Object",
        [],
        False,
        [#("layer", jr.JNull), #("cost", jr.JDouble(0.0)), #("depth", jr.JInt(0))],
        [],
        [
            jr.Method("jinit_3", ["GDGameLayer", "double", "int"], False, c2_jinit4)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDLinkedGrid$Motion

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "path", jr.new("ArrayList", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m7__moving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.lt(jr.get_field(this, "next"), jr.call(jr.get_field(this, "path"), "size_0", []))
}

fn c3_m8__arrived(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.get_field(this, "atNode")) { True -> jr.not(jr.call(this, "moving_0", [])) False -> jr.JBool(False) }
}

fn c3_m9__route(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_actor, l_terrain, l_destinations, l_cost_class] = jargs
            jr.call(jr.get_field(this, "path"), "clear_0", [])
            jr.set_field(this, "next", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "atNode", jr.JBool(False))
            jr.set_field(this, "speed", jr.as_d(jr.JDouble(0.0)))
            jr.set_field(this, "x", jr.as_d(jr.to_d(jr.call(jr.get_field(l_actor, "gdObject"), "X_0", []))))
            jr.set_field(this, "y", jr.as_d(jr.to_d(jr.call(jr.get_field(l_actor, "gdObject"), "Y_0", []))))
            let l_toward = jr.new("IdentityHashMap", [])
            let l_available = jr.new("IdentityHashMap", [])
            jr.for_each_simple(l_terrain, fn(l_cell) { {
                case jr.truth(jr.not(jr.call(l_cell, "isDestroyed_0", []))) {
                    True -> {
                    jr.call(l_available, "put_2", [l_cell, jr.JBool(True)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            let l_open = jr.new("ArrayList", [])
            jr.for_each_simple(l_destinations, fn(l_destination) { {
                case jr.truth(jr.not(jr.call(l_destination, "isDestroyed_0", []))) {
                    True -> {
                    jr.call(l_open, "add_1", [jr.new("GDLinkedGrid$Node", [l_destination, jr.JInt(0), jr.JInt(0)])])
                    jr.call(l_available, "remove_1", [l_destination])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            let l_field = jr.concat(jr.JStr("linktools_Cost."), l_cost_class)
            jr.while_simple(fn() { case jr.truth(jr.not(jr.call(l_open, "isEmpty_0", []))) { True -> jr.not(jr.call(l_toward, "containsKey_1", [l_actor])) False -> jr.JBool(False) } }, fn() {
                let l_current = jr.call(l_open, "remove_1", [jr.sub(jr.call(l_open, "size_0", []), jr.JInt(1))])
                let l_linked = jr.get_field(jr.get_field(l_current, "layer"), "linkedGDGameLayerList")
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_linked, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_adjacent = jr.call(l_linked, "get_1", [jr.get(l_i)])
                    case jr.truth(jr.eq(l_adjacent, l_actor)) {
                        True -> {
                        jr.call(l_toward, "put_2", [l_actor, jr.get_field(l_current, "layer")])
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.eq(jr.call(l_available, "remove_1", [l_adjacent]), jr.JNull)) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(case jr.truth(jr.not(jr.call(l_cost_class, "isEmpty_0", []))) { True -> jr.not(jr.call(jr.get_field(l_data, "variables"), "has_2", [jr.get_field(l_adjacent, "gdObject"), l_field])) False -> jr.JBool(False) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_weight = jr.as_d(case jr.truth(jr.call(l_cost_class, "isEmpty_0", [])) { True -> jr.JInt(1) False -> jr.call(l_data, "numericVariable_2", [jr.get_field(l_adjacent, "gdObject"), l_field]) })
                    jr.call(l_toward, "put_2", [l_adjacent, jr.get_field(l_current, "layer")])
                    jr.call_static("GDLinkedGrid", "enqueue_2", [l_open, jr.new("GDLinkedGrid$Node", [l_adjacent, jr.add(jr.get_field(l_current, "cost"), l_weight), jr.add(jr.get_field(l_current, "depth"), jr.JInt(1))])])
                    Nil
                })
                    Nil
                }
                Nil
            })
            let l_step = jr.cell(l_actor)
            jr.while_simple(fn() { jr.call(l_toward, "containsKey_1", [jr.get(l_step)]) }, fn() {
                let l_destination = jr.call(l_toward, "get_1", [jr.get(l_step)])
                case jr.truth(case jr.truth(jr.ne(jr.call(jr.get_field(l_destination, "gdObject"), "X_0", []), jr.call(jr.get_field(jr.get(l_step), "gdObject"), "X_0", []))) { True -> jr.JBool(True) False -> jr.ne(jr.call(jr.get_field(l_destination, "gdObject"), "Y_0", []), jr.call(jr.get_field(jr.get(l_step), "gdObject"), "Y_0", [])) }) {
                    True -> {
                    jr.call(jr.get_field(this, "path"), "add_1", [jr.array_of("I", [jr.call(jr.get_field(l_destination, "gdObject"), "X_0", []), jr.call(jr.get_field(l_destination, "gdObject"), "Y_0", [])])])
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_step, l_destination)
                Nil
            })
    jr.call(this, "moving_0", [])
}

fn c3_m10__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_actor, l_millis, l_acceleration, l_maximum, l_rotate, l_rotation_speed, l_offset] = jargs
    let l_millis = jr.as_j(l_millis)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_maximum = jr.as_d(l_maximum)
    let l_rotation_speed = jr.as_d(l_rotation_speed)
    let l_offset = jr.as_d(l_offset)
    jr.method(fn() {
                case jr.truth(jr.not(jr.call(this, "moving_0", []))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_dt = jr.as_d(jr.div(jr.to_d(l_millis), jr.JDouble(1000.0)))
                jr.set_field(this, "speed", jr.as_d(jr.call_static("Math", "min_2", [l_maximum, jr.add(jr.get_field(this, "speed"), jr.mul(l_acceleration, l_dt))])))
                let l_target = jr.call(jr.get_field(this, "path"), "get_1", [jr.get_field(this, "next")])
                let l_dx = jr.as_d(jr.sub(jr.to_d(jr.aget(l_target, jr.JInt(0))), jr.get_field(this, "x")))
                let l_dy = jr.as_d(jr.sub(jr.to_d(jr.aget(l_target, jr.JInt(1))), jr.get_field(this, "y")))
                let l_remaining = jr.as_d(jr.call_static("Math", "hypot_2", [l_dx, l_dy]))
                let l_travel = jr.as_d(jr.mul(jr.get_field(this, "speed"), l_dt))
                jr.set_field(this, "atNode", jr.le(l_remaining, l_travel))
                case jr.truth(jr.get_field(this, "atNode")) {
                True -> {
                jr.set_field(this, "x", jr.as_d(jr.to_d(jr.aget(l_target, jr.JInt(0)))))
                jr.set_field(this, "y", jr.as_d(jr.to_d(jr.aget(l_target, jr.JInt(1)))))
                jr.incr(fn() { jr.get_field(this, "next") }, fn(jv) { jr.set_field(this, "next", jv) }, 1, True)
                case jr.truth(jr.not(jr.call(this, "moving_0", []))) {
                    True -> {
                    jr.set_field(this, "speed", jr.as_d(jr.JDouble(0.0)))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                jr.compound(fn() { jr.get_field(this, "x") }, fn(jv) { jr.add(jv, jr.div(jr.mul(l_dx, l_travel), l_remaining)) }, fn(jv) { jr.set_field(this, "x", jv) })
                jr.compound(fn() { jr.get_field(this, "y") }, fn(jv) { jr.add(jv, jr.div(jr.mul(l_dy, l_travel), l_remaining)) }, fn(jv) { jr.set_field(this, "y", jv) })
                Nil
            }
            }
                case jr.truth(l_rotate) {
                True -> {
                let l_heading = jr.as_d(jr.add(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [l_dy, l_dx])]), l_offset))
                let l_angle = jr.as_d(jr.to_d(jr.call(jr.get_field(l_actor, "gdObject"), "Angle_0", [])))
                let l_turn = jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(l_heading, l_angle), jr.JInt(360)]))
                let l_max_turn = jr.as_d(jr.mul(l_rotation_speed, l_dt))
                jr.call(jr.get_field(l_actor, "gdObject"), "setAngle_2", [jr.to_s(jr.call_static("Math", "round_1", [jr.add(l_angle, jr.call_static("Math", "max_2", [jr.neg(l_max_turn), jr.call_static("Math", "min_2", [l_max_turn, l_turn])]))])), l_actor])
                Nil
            }
                False -> Nil
            }
                jr.call(l_actor, "setPosition_3", [jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(this, "x")])), jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(this, "y")])), jr.call(l_actor, "getZP_0", [])])
                jr.call(l_actor, "updateGDObject_1", [jr.JInt(0)])
        jr.JNull
    })
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDLinkedGrid$Motion",
        "org.allbinary.game.canvas.GDLinkedGrid$Motion",
        "Object",
        [],
        False,
        [#("path", jr.JNull), #("next", jr.JInt(0)), #("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("speed", jr.JDouble(0.0)), #("atNode", jr.JBool(False))],
        [],
        [
            jr.Method("moving_0", [], False, c3_m7__moving), 
            jr.Method("arrived_0", [], False, c3_m8__arrived), 
            jr.Method("route_5", ["GDInstruction", "GDGameLayer", "ArrayList", "ArrayList", "String"], False, c3_m9__route), 
            jr.Method("step_7", ["GDGameLayer", "long", "double", "double", "boolean", "double", "double"], False, c3_m10__step), 
            jr.Method("jinit_0", [], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

