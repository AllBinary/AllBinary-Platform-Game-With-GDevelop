// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDInstructionOperands

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "util", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "arguments", jr.new("HashMap", []))
    jr.set_field(this, "selection", jr.new("ArrayList", []))
    jr.set_field(this, "other", jr.new("ArrayList", []))
    jr.set_field(this, "context", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "nearestNode", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "instanceFilters", jr.get_static("GDInstructionOperands", "NO_FILTERS"))
    jr.set_field(this, "pointerSelection", jr.JStr(""))
    jr.set_field(this, "countLayers", jr.new("ArrayList", []))
    jr.set_field(this, "positionFilters", jr.new("ArrayList", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDInstructionOperands", "NO_FILTERS", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m3__cardcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    let l_id = jr.as_d(l_id)
    case jr.truth(jr.le(l_id, jr.to_d(jr.sub(jr.mul(jr.JInt(2), jr.get_static("GDInstructionOperands", "RANKS_PER_SUIT")), jr.JInt(1))))) { True -> jr.JStr("Red") False -> jr.JStr("Black") }
}

fn c1_m4__cardid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior] = jargs
    jr.method(fn() {
            let l_path = jr.concat(jr.concat(jr.JStr("__behavior."), l_behavior), jr.JStr(".CardId"))
            case jr.truth(jr.not(jr.call(jr.get_field(this, "variables"), "has_2", [jr.get_field(l_layer, "gdObject"), l_path]))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(l_layer, "gdObject"), l_path])))
        jr.JNull
    })
}

fn c1_m5__setcardid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior, l_id] = jargs
    let l_id = jr.as_d(l_id)
        jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.concat(jr.concat(jr.JStr("__behavior."), l_behavior), jr.JStr(".CardId")), l_id])
    jr.JNull
}

fn c1_m6__cardnumber(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_member] = jargs
    let l_id = jr.as_d(l_id)
    jr.method(fn() {
            case jr.truth(jr.call(jr.JStr("Value"), "equals_1", [l_member])) {
            True -> {
            jr.ret(jr.as_d(jr.rem(l_id, jr.to_d(jr.get_static("GDInstructionOperands", "RANKS_PER_SUIT")))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("SuiteId"), "equals_1", [l_member])) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("Math", "floor_1", [jr.div(l_id, jr.to_d(jr.get_static("GDInstructionOperands", "RANKS_PER_SUIT")))])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Id"), "equals_1", [l_member])) {
            True -> {
            jr.ret(jr.as_d(l_id))
            Nil
        }
            False -> Nil
        }
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unknown card property "), l_member)]))
        jr.JNull
    })
}

fn c1_m7__checkcard(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_type, l_behavior, l_expression] = jargs
    jr.method(fn() {
            let l_id = jr.as_d(jr.call(this, "cardId_2", [l_layer, l_behavior]))
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::CheckColor")])) {
            True -> {
            jr.ret(jr.call(jr.call_static("GDInstructionOperands", "cardColor_1", [l_id]), "equals_1", [jr.call(this, "text_1", [l_expression])]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.eq(jr.call_static("GDInstructionOperands", "cardNumber_2", [l_id, jr.call(l_type, "substring_1", [jr.add(jr.call(l_type, "lastIndexOf_1", [jr.JStr("::Check")]), jr.JInt(7))])]), jr.call(this, "number_1", [l_expression])))
        jr.JNull
    })
}

fn c1_m24__sourcelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_candidates] = jargs
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "pointerSource")) {
            True -> {
            jr.for_each_simple(l_candidates, fn(l_candidate) { {
                case jr.truth(jr.call(jr.get_field(this, "state"), "overPointer_3", [l_candidate, jr.call(jr.get_field(this, "util"), "MouseX_0", []), jr.call(jr.get_field(this, "util"), "MouseY_0", [])])) {
                    True -> {
                    jr.ret(l_candidate)
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "nearestNode"), jr.JInt(0))) { True -> jr.call(jr.get_field(jr.get_field(this, "state"), "nearestByNode"), "containsKey_1", [jr.get_field(this, "nearestNode")]) False -> jr.JBool(False) }) {
            True -> {
            let l_nearest = jr.call(jr.get_field(jr.get_field(this, "state"), "nearestByNode"), "get_1", [jr.get_field(this, "nearestNode")])
            case jr.truth(jr.call(l_candidates, "contains_1", [l_nearest])) {
                True -> {
                jr.ret(l_nearest)
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.lt(jr.get_field(this, "selected"), jr.call(jr.get_field(this, "selection"), "size_0", []))) { True -> jr.call(l_candidates, "contains_1", [jr.call(jr.get_field(this, "selection"), "get_1", [jr.get_field(this, "selected")])]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(jr.get_field(this, "selection"), "get_1", [jr.get_field(this, "selected")]))
            Nil
        }
            False -> Nil
        }
            jr.for_each_simple(jr.get_field(this, "context"), fn(l_candidate) { {
            case jr.truth(case jr.truth(jr.ne(l_candidate, jr.JNull)) { True -> jr.call(l_candidates, "contains_1", [l_candidate]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(l_candidate)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.call(l_candidates, "get_1", [jr.JInt(0)]))
        jr.JNull
    })
}

fn c1_m28__addpositionfilter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_target, l_horizontal, l_op, l_threshold, l_inverted] = jargs
        jr.call(jr.get_field(this, "positionFilters"), "add_1", [jr.new("GDInstructionOperands$PositionFilter", [l_target, l_horizontal, l_op, l_threshold, l_inverted])])
    jr.JNull
}

fn c1_m29__pickedcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_target, l_candidates] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "positionFilters"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.as_i(jr.call(l_candidates, "size_0", [])))
            Nil
        }
            False -> Nil
        }
            let l_count = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_each_simple(l_candidates, fn(l_candidate) { {
            let l_picked = jr.cell(jr.JBool(True))
            jr.for_each("", jr.get_field(this, "positionFilters"), fn(l_filter) { {
                case jr.truth(jr.call(jr.get_field(l_filter, "target"), "equals_1", [l_target])) {
                    True -> {
                    let l_position = jr.as_d(jr.to_d(case jr.truth(jr.get_field(l_filter, "horizontal")) { True -> jr.call(jr.get_field(l_candidate, "gdObject"), "X_0", []) False -> jr.call(jr.get_field(l_candidate, "gdObject"), "Y_0", []) }))
                    case jr.truth(jr.eq(jr.get_field(l_filter, "inverted"), jr.call_static("GDInstructionOperands", "compare_3", [l_position, jr.get_field(l_filter, "op"), jr.call(this, "number_1", [jr.get_field(l_filter, "threshold")])]))) {
                        True -> {
                        jr.set(l_picked, jr.JBool(False))
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            case jr.truth(jr.get(l_picked)) {
                True -> {
                jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.as_i(jr.get(l_count)))
        jr.JNull
    })
}

fn c1_m30__countinstances(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_target, l_picked] = jargs
        case jr.truth(l_picked) {
            True -> {
            jr.call(this, "collect_2", [l_target, jr.get_field(this, "countLayers")])
            Nil
        }
            False -> {
            jr.call(this, "collectScene_2", [l_target, jr.get_field(this, "countLayers")])
            Nil
        }
        }
    jr.as_i(case jr.truth(l_picked) { True -> jr.call(this, "pickedCount_2", [l_target, jr.get_field(this, "countLayers")]) False -> jr.call(jr.get_field(this, "countLayers"), "size_0", []) })
}

fn c1_m32__collect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_list] = jargs
        jr.call(this, "collectScene_2", [l_name, l_list])
        case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "pointerSelection"), "isEmpty_0", []))) { True -> jr.call(jr.get_field(this, "pointerSelection"), "equals_1", [l_name]) False -> jr.JBool(False) }) {
            True -> {
            {
                let l_n = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_n), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_n) }, fn(jv) { jr.set(l_n, jv) }, -1, True) Nil }, fn() {
                case jr.truth(jr.not(jr.call(jr.get_field(this, "state"), "overPointer_3", [jr.call(l_list, "get_1", [jr.get(l_n)]), jr.call(jr.get_field(this, "util"), "MouseX_0", []), jr.call(jr.get_field(this, "util"), "MouseY_0", [])]))) {
                    True -> {
                    jr.call(l_list, "remove_1", [jr.get(l_n)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.for_each_simple(jr.get_field(this, "instanceFilters"), fn(l_node) { {
            jr.call(jr.call(jr.get_field(this, "state"), "picks_1", [l_node]), "restrict_1", [l_list])
            Nil
        } })
    jr.JNull
}

fn c1_m33__copygridfields(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_target, l_fields] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_source, jr.JNull)) { True -> jr.JBool(True) False -> jr.eq(l_target, jr.JNull) }) { True -> jr.JBool(True) False -> jr.call(l_source, "isDestroyed_0", []) }) { True -> jr.JBool(True) False -> jr.call(l_target, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.for_each("", l_fields, fn(l_field) { {
            case jr.truth(jr.not(jr.call(jr.get_field(jr.get_field(l_source, "gdObject"), "name"), "equals_1", [jr.aget(l_field, jr.JInt(0))]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_path = jr.aget(l_field, jr.JInt(1))
            let l_value = case jr.truth(jr.call(jr.get_field(this, "variables"), "has_2", [jr.get_field(l_source, "gdObject"), l_path])) { True -> jr.call(jr.get_field(this, "variables"), "get_2", [jr.get_field(l_source, "gdObject"), l_path]) False -> jr.aget(l_field, jr.JInt(2)) }
            jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_target, "gdObject"), l_path, l_value])
            Nil
        } })
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m34__collectscene(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_list] = jargs
    jr.method(fn() {
            jr.call(l_list, "clear_0", [])
            case jr.truth(jr.call(jr.get_field(jr.get_field(this, "state"), "releasedGroups"), "containsKey_1", [l_name])) {
            True -> {
            let l_picked = jr.call(jr.get_field(jr.get_field(this, "state"), "releasedGroups"), "get_1", [l_name])
            case jr.truth(jr.not(jr.call(l_picked, "isDestroyed_0", []))) {
                True -> {
                jr.call(l_list, "add_1", [l_picked])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "variables"), "collect_3", [jr.get_field(this, "scene"), l_name, l_list])
            case jr.truth(jr.call(l_list, "isEmpty_0", [])) {
            True -> {
            jr.call(jr.get_field(this, "variables"), "collect_3", [jr.get_field(this, "game"), l_name, l_list])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m35__owner(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path] = jargs
    jr.method(fn() {
            let l_dot = jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(46)]))
            let l_bracket = jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(91)]))
            let l_end = jr.as_i(case jr.truth(jr.lt(l_bracket, jr.JInt(0))) { True -> l_dot False -> case jr.truth(jr.lt(l_dot, jr.JInt(0))) { True -> l_bracket False -> jr.call_static("Math", "min_2", [l_dot, l_bracket]) } })
            let l_root = case jr.truth(jr.lt(l_end, jr.JInt(0))) { True -> l_path False -> jr.call(l_path, "substring_2", [jr.JInt(0), l_end]) }
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "variables"), "has_2", [jr.get_field(this, "scene"), l_root]))) { True -> jr.call(jr.get_field(this, "variables"), "has_2", [jr.get_field(this, "game"), l_root]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.get_field(this, "game"))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.get_field(this, "scene"))
        jr.JNull
    })
}

fn c1_m36__unquote(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.call(l_value, "length_0", []), jr.JInt(2))) { True -> jr.call(l_value, "startsWith_1", [jr.JStr("\"")]) False -> jr.JBool(False) }) { True -> jr.call(l_value, "endsWith_1", [jr.JStr("\"")]) False -> jr.JBool(False) }) {
            True -> {
            let l_literal = jr.call(l_value, "substring_2", [jr.JInt(1), jr.sub(jr.call(l_value, "length_0", []), jr.JInt(1))])
            case jr.truth(jr.lt(jr.call(l_literal, "indexOf_1", [jr.JChar(92)]), jr.JInt(0))) {
                True -> {
                jr.ret(l_literal)
                Nil
            }
                False -> Nil
            }
            let l_text = jr.new("StringBuilder", [])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_literal, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_ch = jr.as_c(jr.call(l_literal, "charAt_1", [jr.get(l_i)]))
                case jr.truth(case jr.truth(jr.eq(l_ch, jr.JChar(92))) { True -> jr.lt(jr.add(jr.get(l_i), jr.JInt(1)), jr.call(l_literal, "length_0", [])) False -> jr.JBool(False) }) {
                    True -> {
                    let l_escaped = jr.as_c(jr.call(l_literal, "charAt_1", [jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, False)]))
                    case jr.truth(case jr.truth(jr.ne(l_escaped, jr.JChar(92))) { True -> jr.ne(l_escaped, jr.JChar(34)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(l_text, "append_1", [jr.JChar(92)])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(l_text, "append_1", [l_escaped])
                    Nil
                }
                    False -> {
                    jr.call(l_text, "append_1", [l_ch])
                    Nil
                }
                }
                Nil
            })
                Nil
            }
            jr.ret(jr.call(l_text, "toString_0", []))
            Nil
        }
            False -> Nil
        }
            jr.ret(l_value)
        jr.JNull
    })
}

fn c1_m37__compare(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_left, l_op, l_right] = jargs
    let l_left = jr.as_d(l_left)
    let l_right = jr.as_d(l_right)
    jr.method(fn() {
            {
        jr.switch(l_op, [
        #(False, [jr.JStr("=")], fn() {
            Nil
        }),
        #(False, [jr.JStr("==")], fn() {
                jr.ret(jr.eq(l_left, l_right))
            Nil
        }),
        #(False, [jr.JStr("!=")], fn() {
            Nil
        }),
        #(False, [jr.JStr("<>")], fn() {
                jr.ret(jr.ne(l_left, l_right))
            Nil
        }),
        #(False, [jr.JStr("<")], fn() {
                jr.ret(jr.lt(l_left, l_right))
            Nil
        }),
        #(False, [jr.JStr("<=")], fn() {
                jr.ret(jr.le(l_left, l_right))
            Nil
        }),
        #(False, [jr.JStr(">")], fn() {
                jr.ret(jr.gt(l_left, l_right))
            Nil
        }),
        #(False, [jr.JStr(">=")], fn() {
                jr.ret(jr.ge(l_left, l_right))
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Comparison "), l_op)]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m40__expressionproperty(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_name] = jargs
    jr.as_d(jr.call_static("GDInstructionOperands", "property_2", [l_any_type, l_name]))
}

fn c1_m41__halfextent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_horizontal] = jargs
    jr.method(fn() {
            let l_width = jr.as_d(jr.to_d(case jr.truth(l_horizontal) { True -> jr.get_field(l_any_type, "width") False -> jr.get_field(l_any_type, "height") }))
            let l_height = jr.as_d(jr.to_d(case jr.truth(l_horizontal) { True -> jr.get_field(l_any_type, "height") False -> jr.get_field(l_any_type, "width") }))
            let l_angle = jr.as_i(jr.rem(jr.to_i(jr.call(l_any_type, "Angle_0", [])), jr.JInt(180)))
            case jr.truth(jr.eq(l_angle, jr.JInt(0))) {
            True -> {
            jr.ret(jr.as_d(jr.mul(l_width, jr.JDouble(0.5))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.call_static("Math", "abs_1", [l_angle]), jr.JInt(90))) {
            True -> {
            jr.ret(jr.as_d(jr.mul(l_height, jr.JDouble(0.5))))
            Nil
        }
            False -> Nil
        }
            let l_radians = jr.as_d(jr.call_static("Math", "toRadians_1", [l_angle]))
            jr.ret(jr.as_d(jr.mul(jr.add(jr.mul(jr.call_static("Math", "abs_1", [jr.call_static("Math", "cos_1", [l_radians])]), l_width), jr.mul(jr.call_static("Math", "abs_1", [jr.call_static("Math", "sin_1", [l_radians])]), l_height)), jr.JDouble(0.5))))
        jr.JNull
    })
}

fn c1_m42__edgecoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_side] = jargs
        let l_horizontal = case jr.truth(jr.call(jr.JStr("BoundingBoxLeft"), "equals_1", [l_side])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("BoundingBoxRight"), "equals_1", [l_side]) }
    jr.as_d(jr.sub(jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(l_layer, "gdObject"), l_side]), case jr.truth(l_horizontal) { True -> jr.call(l_layer, "spriteOriginX_0", []) False -> jr.call(l_layer, "spriteOriginY_0", []) }))
}

fn c1_m43__movingcenter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_horizontal] = jargs
    jr.method(fn() {
            let l_origin = jr.as_i(case jr.truth(l_horizontal) { True -> jr.call(l_layer, "spriteOriginX_0", []) False -> jr.call(l_layer, "spriteOriginY_0", []) })
            case jr.truth(jr.eq(l_origin, jr.JInt(0))) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(l_layer, "gdObject"), case jr.truth(l_horizontal) { True -> jr.JStr("BoundingBoxCenterX") False -> jr.JStr("BoundingBoxCenterY") }])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.sub(case jr.truth(l_horizontal) { True -> jr.add(jr.call(jr.get_field(l_layer, "gdObject"), "X_0", []), jr.mul(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JDouble(0.5))) False -> jr.add(jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", []), jr.mul(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JDouble(0.5))) }, l_origin)))
        jr.JNull
    })
}

fn c1_m44__distancetoclosestedge(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_center, l_moving] = jargs
    jr.method(fn() {
            let l_x = jr.as_d(jr.call_static("GDInstructionOperands", "movingCenter_2", [l_moving, jr.JBool(True)]))
            let l_y = jr.as_d(jr.call_static("GDInstructionOperands", "movingCenter_2", [l_moving, jr.JBool(False)]))
            let l_left = jr.as_d(jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_center, jr.JStr("BoundingBoxLeft")]))
            let l_right = jr.as_d(jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_center, jr.JStr("BoundingBoxRight")]))
            let l_top = jr.as_d(jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_center, jr.JStr("BoundingBoxTop")]))
            let l_bottom = jr.as_d(jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_center, jr.JStr("BoundingBoxBottom")]))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, l_left)) { True -> jr.le(l_x, l_right) False -> jr.JBool(False) }) { True -> jr.ge(l_y, l_top) False -> jr.JBool(False) }) { True -> jr.le(l_y, l_bottom) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("Math", "min_2", [jr.call_static("Math", "min_2", [jr.sub(l_x, l_left), jr.sub(l_right, l_x)]), jr.call_static("Math", "min_2", [jr.sub(l_y, l_top), jr.sub(l_bottom, l_y)])])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(l_x, jr.call_static("Math", "max_2", [l_left, jr.call_static("Math", "min_2", [l_right, l_x])])), jr.sub(l_y, jr.call_static("Math", "max_2", [l_top, jr.call_static("Math", "min_2", [l_bottom, l_y])]))])))
        jr.JNull
    })
}

fn c1_m45__rectangleobjects(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        case jr.truth(jr.instance_of(jr.call(jr.get_field(this, "arguments"), "get_1", [l_name]), "GDGameLayer")) {
            True -> {
            jr.call(jr.get_field(this, "other"), "clear_0", [])
            jr.call(jr.get_field(this, "other"), "add_1", [jr.call(jr.get_field(this, "arguments"), "get_1", [l_name])])
            Nil
        }
            False -> {
            jr.call(this, "collect_2", [l_name, jr.get_field(this, "other")])
            Nil
        }
        }
    jr.JNull
}

fn c1_m46__property(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_name] = jargs
    jr.method(fn() {
            {
        jr.switch(l_name, [
        #(False, [jr.JStr("Opacity")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.get_field(l_any_type, "opacity"))))
            Nil
        }),
        #(False, [jr.JStr("CurrentTime")], fn() {
                jr.ret(jr.as_d(jr.call(jr.get_field(l_any_type, "video"), "time_0", [])))
            Nil
        }),
        #(False, [jr.JStr("Duration")], fn() {
                jr.ret(jr.as_d(jr.call(jr.get_field(l_any_type, "video"), "duration_0", [])))
            Nil
        }),
        #(False, [jr.JStr("Volume")], fn() {
                jr.ret(jr.as_d(jr.call(jr.get_field(l_any_type, "video"), "volume_0", [])))
            Nil
        }),
        #(False, [jr.JStr("PlaybackSpeed")], fn() {
                jr.ret(jr.as_d(jr.JDouble(1.0)))
            Nil
        }),
        #(False, [jr.JStr("Width")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.get_field(l_any_type, "width"))))
            Nil
        }),
        #(False, [jr.JStr("Height")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.get_field(l_any_type, "height"))))
            Nil
        }),
        #(False, [jr.JStr("X")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.call(l_any_type, "X_0", []))))
            Nil
        }),
        #(False, [jr.JStr("Y")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.call(l_any_type, "Y_0", []))))
            Nil
        }),
        #(False, [jr.JStr("BoundingBoxLeft")], fn() {
                jr.ret(jr.as_d(jr.sub(jr.add(jr.to_d(jr.call(l_any_type, "X_0", [])), jr.mul(jr.to_d(jr.get_field(l_any_type, "width")), jr.JDouble(0.5))), jr.call_static("GDInstructionOperands", "halfExtent_2", [l_any_type, jr.JBool(True)]))))
            Nil
        }),
        #(False, [jr.JStr("BoundingBoxTop")], fn() {
                jr.ret(jr.as_d(jr.sub(jr.add(jr.to_d(jr.call(l_any_type, "Y_0", [])), jr.mul(jr.to_d(jr.get_field(l_any_type, "height")), jr.JDouble(0.5))), jr.call_static("GDInstructionOperands", "halfExtent_2", [l_any_type, jr.JBool(False)]))))
            Nil
        }),
        #(False, [jr.JStr("CenterX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("BoundingBoxCenterX")], fn() {
                jr.ret(jr.as_d(jr.add(jr.to_d(jr.call(l_any_type, "X_0", [])), jr.mul(jr.to_d(jr.get_field(l_any_type, "width")), jr.sub(jr.JDouble(0.5), jr.get_field(l_any_type, "maskAnchorX"))))))
            Nil
        }),
        #(False, [jr.JStr("CenterY")], fn() {
            Nil
        }),
        #(False, [jr.JStr("BoundingBoxCenterY")], fn() {
                jr.ret(jr.as_d(jr.add(jr.to_d(jr.call(l_any_type, "Y_0", [])), jr.mul(jr.to_d(jr.get_field(l_any_type, "height")), jr.sub(jr.JDouble(0.5), jr.get_field(l_any_type, "maskAnchorY"))))))
            Nil
        }),
        #(False, [jr.JStr("BoundingBoxRight")], fn() {
                jr.ret(jr.as_d(jr.add(jr.add(jr.to_d(jr.call(l_any_type, "X_0", [])), jr.mul(jr.to_d(jr.get_field(l_any_type, "width")), jr.JDouble(0.5))), jr.call_static("GDInstructionOperands", "halfExtent_2", [l_any_type, jr.JBool(True)]))))
            Nil
        }),
        #(False, [jr.JStr("BoundingBoxBottom")], fn() {
                jr.ret(jr.as_d(jr.add(jr.add(jr.to_d(jr.call(l_any_type, "Y_0", [])), jr.mul(jr.to_d(jr.get_field(l_any_type, "height")), jr.JDouble(0.5))), jr.call_static("GDInstructionOperands", "halfExtent_2", [l_any_type, jr.JBool(False)]))))
            Nil
        }),
        #(False, [jr.JStr("Animation")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.get_field(l_any_type, "animation"))))
            Nil
        }),
        #(False, [jr.JStr("AnimationSpeedScale")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.get_field(l_any_type, "timeScale"))))
            Nil
        }),
        #(False, [jr.JStr("SpineObject::Animation")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SpineObject::SpineObject::Animation")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.get_field(l_any_type, "animationMixingDuration"))))
            Nil
        }),
        #(False, [jr.JStr("ZOrder")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.sub(jr.get_field(l_any_type, "zOrder"), jr.get_field(l_any_type, "placementDepthBase")))))
            Nil
        }),
        #(False, [jr.JStr("Direction")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.call(l_any_type, "directionOrAngle_0", []))))
            Nil
        }),
        #(False, [jr.JStr("ScaleX")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.get_field(l_any_type, "scaleX"))))
            Nil
        }),
        #(False, [jr.JStr("ScaleY")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.get_field(l_any_type, "scaleY"))))
            Nil
        }),
        #(False, [jr.JStr("Angle")], fn() {
                jr.ret(jr.as_d(jr.to_d(jr.call(l_any_type, "Angle_0", []))))
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Object property "), l_name)]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m47__operator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression, l_operators] = jargs
        let l_depth = jr.cell(jr.as_i(jr.JInt(0)))
        let l_last = jr.cell(jr.as_i(jr.JInt(-1)))
        let l_quoted = jr.cell(jr.JBool(False))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_expression, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_ch = jr.as_c(jr.call(l_expression, "charAt_1", [jr.get(l_i)]))
            case jr.truth(case jr.truth(jr.get(l_quoted)) { True -> jr.eq(l_ch, jr.JChar(92)) False -> jr.JBool(False) }) {
                True -> {
                jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True)
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(l_ch, jr.JChar(34))) {
                True -> {
                jr.set(l_quoted, jr.not(jr.get(l_quoted)))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.get(l_quoted)) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.eq(l_ch, jr.JChar(40))) { True -> jr.JBool(True) False -> jr.eq(l_ch, jr.JChar(91)) }) {
                True -> {
                jr.incr(fn() { jr.get(l_depth) }, fn(jv) { jr.set(l_depth, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.eq(l_ch, jr.JChar(41))) { True -> jr.JBool(True) False -> jr.eq(l_ch, jr.JChar(93)) }) {
                True -> {
                jr.incr(fn() { jr.get(l_depth) }, fn(jv) { jr.set(l_depth, jv) }, -1, True)
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.lt(jr.get(l_depth), jr.JInt(0))) {
                True -> {
                jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unbalanced expression "), l_expression)]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.eq(jr.get(l_depth), jr.JInt(0))) { True -> jr.ge(jr.call(l_operators, "indexOf_1", [l_ch]), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                let l_previous = jr.cell(jr.as_i(jr.sub(jr.get(l_i), jr.JInt(1))))
                jr.while_simple(fn() { case jr.truth(jr.ge(jr.get(l_previous), jr.JInt(0))) { True -> jr.call_static("Character", "isWhitespace_1", [jr.call(l_expression, "charAt_1", [jr.get(l_previous)])]) False -> jr.JBool(False) } }, fn() {
                    jr.incr(fn() { jr.get(l_previous) }, fn(jv) { jr.set(l_previous, jv) }, -1, True)
                    Nil
                })
                case jr.truth(case jr.truth(jr.lt(jr.get(l_previous), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(jr.call(jr.JStr("+-*/("), "indexOf_1", [jr.call(l_expression, "charAt_1", [jr.get(l_previous)])]), jr.JInt(0)) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.get(l_previous), jr.JInt(0))) { True -> jr.ge(jr.call(jr.JStr("eE"), "indexOf_1", [jr.call(l_expression, "charAt_1", [jr.get(l_previous)])]), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_expression, "charAt_1", [jr.sub(jr.get(l_previous), jr.JInt(1))])]) False -> jr.JBool(False) }) { True -> case jr.truth(jr.eq(l_ch, jr.JChar(43))) { True -> jr.JBool(True) False -> jr.eq(l_ch, jr.JChar(45)) } False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_last, jr.as_i(jr.get(l_i)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        case jr.truth(case jr.truth(jr.ne(jr.get(l_depth), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.get(l_quoted) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unbalanced expression "), l_expression)]))
            Nil
        }
            False -> Nil
        }
    jr.as_i(jr.get(l_last))
}

fn c1_m48__term(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            let l_term = jr.call(l_value, "trim_0", [])
            case jr.truth(jr.call(l_term, "startsWith_1", [jr.JStr("this.gdUtil.")])) {
            True -> {
            jr.ret(jr.call(l_term, "substring_1", [jr.call(jr.JStr("this.gdUtil."), "length_0", [])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_term, "startsWith_1", [jr.JStr("gdUtil.")])) {
            True -> {
            jr.ret(jr.call(l_term, "substring_1", [jr.call(jr.JStr("gdUtil."), "length_0", [])]))
            Nil
        }
            False -> Nil
        }
            jr.ret(l_term)
        jr.JNull
    })
}

fn c1_m49__path(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            let l_name = jr.call(l_value, "trim_0", [])
            case jr.truth(jr.call(l_name, "startsWith_1", [jr.JStr("this.globals.")])) {
            True -> {
            jr.ret(jr.call(l_name, "substring_1", [jr.call(jr.JStr("this.globals."), "length_0", [])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "startsWith_1", [jr.JStr("this.gameGlobals.")])) {
            True -> {
            jr.ret(jr.call(l_name, "substring_1", [jr.call(jr.JStr("this.gameGlobals."), "length_0", [])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "startsWith_1", [jr.JStr("globals.")])) {
            True -> {
            jr.ret(jr.call(l_name, "substring_1", [jr.call(jr.JStr("globals."), "length_0", [])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "startsWith_1", [jr.JStr("gameGlobals.")])) {
            True -> {
            jr.ret(jr.call(l_name, "substring_1", [jr.call(jr.JStr("gameGlobals."), "length_0", [])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "startsWith_1", [jr.JStr("this.")])) {
            True -> {
            jr.ret(jr.call(l_name, "substring_1", [jr.call(jr.JStr("this."), "length_0", [])]))
            Nil
        }
            False -> Nil
        }
            jr.ret(l_name)
        jr.JNull
    })
}

fn c1_m50__scope(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("this.gameGlobals.")])) { True -> jr.JBool(True) False -> jr.call(l_expression, "startsWith_1", [jr.JStr("gameGlobals.")]) }) {
            True -> {
            jr.ret(jr.get_field(this, "game"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("this.")])) { True -> jr.JBool(True) False -> jr.call(l_expression, "startsWith_1", [jr.JStr("globals.")]) }) {
            True -> {
            jr.ret(jr.get_field(this, "scene"))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(this, "owner_1", [l_expression]))
        jr.JNull
    })
}

fn c1_m51__stringvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            case jr.truth(jr.instance_of(l_value, "Number")) {
            True -> {
            let l_number = l_value
            case jr.truth(jr.eq(jr.call(l_number, "doubleValue_0", []), jr.call(l_number, "longValue_0", []))) {
                True -> {
                jr.ret(jr.call_static("Long", "toString_1", [jr.call(l_number, "longValue_0", [])]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call_static("String", "valueOf_1", [l_value]))
        jr.JNull
    })
}

fn c1_m52__variabletext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path] = jargs
    jr.method(fn() {
            let l_open = jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(91)]))
            case jr.truth(case jr.truth(case jr.truth(jr.gt(l_open, jr.JInt(0))) { True -> jr.call(l_path, "endsWith_1", [jr.JStr("]")]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_path, "contains_1", [jr.JStr("][")])) False -> jr.JBool(False) }) {
            True -> {
            let l_base = jr.call(l_path, "substring_2", [jr.JInt(0), l_open])
            case jr.truth(jr.call(jr.get_field(this, "variables"), "has_2", [l_owner, l_base])) {
                True -> {
                let l_array = jr.call(jr.get_field(this, "variables"), "get_2", [l_owner, l_base])
                case jr.truth(jr.call(jr.call(l_array, "getClass_0", []), "isArray_0", [])) {
                    True -> {
                    let l_index = jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_path, "substring_2", [jr.add(l_open, jr.JInt(1)), jr.sub(jr.call(l_path, "length_0", []), jr.JInt(1))])])))
                    case jr.truth(case jr.truth(jr.lt(l_index, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(l_index, jr.call_static("Array", "getLength_1", [l_array])) }) {
                        True -> {
                        jr.ret(jr.JStr(""))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.call_static("GDInstructionOperands", "stringValue_1", [jr.call_static("Array", "get_2", [l_array, l_index])]))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "variables"), "has_2", [l_owner, l_path]))) {
            True -> {
            jr.ret(jr.JStr(""))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call_static("GDInstructionOperands", "stringValue_1", [jr.call(jr.get_field(this, "variables"), "get_2", [l_owner, l_path])]))
        jr.JNull
    })
}

fn c1_m53__channel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_hue, l_saturation, l_lightness, l_offset] = jargs
    let l_hue = jr.as_d(l_hue)
    let l_saturation = jr.as_d(l_saturation)
    let l_lightness = jr.as_d(l_lightness)
    let l_offset = jr.as_i(l_offset)
        let l_k = jr.as_d(jr.rem(jr.add(jr.to_d(l_offset), jr.div(l_hue, jr.JDouble(30.0))), jr.JDouble(12.0)))
        let l_amplitude = jr.as_d(jr.mul(l_saturation, jr.call_static("Math", "min_2", [l_lightness, jr.sub(jr.JDouble(1.0), l_lightness)])))
        let l_factor = jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(-1), jr.call_static("Math", "min_2", [jr.JInt(1), jr.call_static("Math", "min_2", [jr.sub(l_k, jr.JDouble(3.0)), jr.sub(jr.JDouble(9.0), l_k)])])]))
    jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.JDouble(255.0), jr.sub(l_lightness, jr.mul(l_amplitude, l_factor)))])))
}

fn c1_m54__rgbmean(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_arguments] = jargs
        let l_last = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arguments, jr.JStr(",")]))
        let l_first = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arguments, "substring_2", [jr.JInt(0), l_last]), jr.JStr(",")]))
        let l_low = jr.as_i(jr.call_static("GDRichText", "rgb_1", [jr.call(this, "text_1", [jr.call(l_arguments, "substring_2", [jr.JInt(0), l_first])])]))
        let l_high = jr.as_i(jr.call_static("GDRichText", "rgb_1", [jr.call(this, "text_1", [jr.call(l_arguments, "substring_2", [jr.add(l_first, jr.JInt(1)), l_last])])]))
        let l_ratio = jr.as_d(jr.call(this, "number_1", [jr.call(l_arguments, "substring_1", [jr.add(l_last, jr.JInt(1))])]))
        let l_color = jr.new("StringBuilder", [])
        {
            let l_shift = jr.cell(jr.as_i(jr.JInt(16)))
            jr.for_simple(fn() { jr.ge(jr.get(l_shift), jr.JInt(0)) }, fn() { jr.compound(fn() { jr.get(l_shift) }, fn(jv) { jr.sub(jv, jr.JInt(8)) }, fn(jv) { jr.set(l_shift, jv) }) Nil }, fn() {
            case jr.truth(jr.lt(jr.get(l_shift), jr.JInt(16))) {
                True -> {
                jr.call(l_color, "append_1", [jr.JChar(59)])
                Nil
            }
                False -> Nil
            }
            let l_a = jr.as_i(jr.band(jr.ushr(l_low, jr.get(l_shift)), jr.JInt(255)))
            let l_b = jr.as_i(jr.band(jr.ushr(l_high, jr.get(l_shift)), jr.JInt(255)))
            jr.call(l_color, "append_1", [jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(l_a), jr.mul(l_ratio, jr.to_d(jr.sub(l_b, l_a))))]))])])])
            Nil
        })
            Nil
        }
    jr.call(l_color, "toString_0", [])
}

fn c1_m55__hsltorgb(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_arguments] = jargs
        let l_last = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arguments, jr.JStr(",")]))
        case jr.truth(jr.le(l_last, jr.JInt(0))) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Expected HSL components")]))
            Nil
        }
            False -> Nil
        }
        let l_first = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arguments, "substring_2", [jr.JInt(0), l_last]), jr.JStr(",")]))
        case jr.truth(case jr.truth(jr.le(l_first, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arguments, "substring_2", [jr.JInt(0), l_first]), jr.JStr(",")]), jr.JInt(0)) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Expected three HSL components")]))
            Nil
        }
            False -> Nil
        }
        let l_hue = jr.as_d(jr.rem(jr.add(jr.rem(jr.call(this, "number_1", [jr.call(l_arguments, "substring_2", [jr.JInt(0), l_first])]), jr.JDouble(360.0)), jr.JDouble(360.0)), jr.JDouble(360.0)))
        let l_saturation = jr.as_d(jr.div(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(100), jr.call(this, "number_1", [jr.call(l_arguments, "substring_2", [jr.add(l_first, jr.JInt(1)), l_last])])])]), jr.JInt(100)))
        let l_lightness = jr.as_d(jr.div(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(100), jr.call(this, "number_1", [jr.call(l_arguments, "substring_1", [jr.add(l_last, jr.JInt(1))])])])]), jr.JInt(100)))
    jr.concat(jr.concat(jr.concat(jr.concat(jr.call_static("GDInstructionOperands", "channel_4", [l_hue, l_saturation, l_lightness, jr.JInt(0)]), jr.JStr(";")), jr.call_static("GDInstructionOperands", "channel_4", [l_hue, l_saturation, l_lightness, jr.JInt(8)])), jr.JStr(";")), jr.call_static("GDInstructionOperands", "channel_4", [l_hue, l_saturation, l_lightness, jr.JInt(4)]))
}

fn c1_m56__cameralayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_arguments] = jargs
        let l_comma = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arguments, jr.JStr(",")]))
    jr.call(this, "text_1", [case jr.truth(jr.lt(l_comma, jr.JInt(0))) { True -> l_arguments False -> jr.call(l_arguments, "substring_2", [jr.JInt(0), l_comma]) }])
}

fn c1_m57__structurepath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_raw] = jargs
    jr.method(fn() {
            let l_path = jr.call_static("GDInstructionOperands", "path_1", [l_raw])
            let l_result = jr.new("StringBuilder", [])
            let l_start = jr.cell(jr.as_i(jr.JInt(0)))
            let l_open = jr.cell(jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(91)])))
            jr.while_simple(fn() { jr.ge(jr.get(l_open), jr.JInt(0)) }, fn() {
            let l_end = jr.as_i(jr.call(l_path, "indexOf_2", [jr.JChar(93), jr.get(l_open)]))
            case jr.truth(jr.eq(l_end, jr.JInt(-1))) {
                True -> {
                jr.ret(l_path)
                Nil
            }
                False -> Nil
            }
            let l_identifier = jr.call(l_path, "substring_2", [jr.add(jr.get(l_open), jr.JInt(1)), l_end])
            let l_base = jr.call(l_path, "substring_2", [jr.JInt(0), jr.get(l_open)])
            let l_array_owner = jr.call(this, "owner_1", [l_base])
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get(l_start), jr.JInt(0))) { True -> jr.call(jr.get_field(this, "variables"), "has_2", [l_array_owner, l_base]) False -> jr.JBool(False) }) { True -> jr.call(jr.call(jr.call(jr.get_field(this, "variables"), "get_2", [l_array_owner, l_base]), "getClass_0", []), "isArray_0", []) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.call(jr.call(l_result, "append_1", [l_base]), "append_1", [jr.JChar(46)]), "append_1", [jr.to_i(jr.call(this, "number_1", [l_identifier]))])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.gt(jr.call(l_identifier, "indexOf_1", [jr.JChar(46)]), jr.JInt(0))) { True -> jr.not(jr.call(l_identifier, "startsWith_1", [jr.JStr("\"")])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.call(jr.call(l_result, "append_3", [l_path, jr.get(l_start), jr.get(l_open)]), "append_1", [jr.JChar(46)]), "append_1", [jr.call(this, "text_1", [l_identifier])])
                Nil
            }
                False -> case jr.truth(jr.call(jr.get_field(this, "arguments"), "containsKey_1", [l_identifier])) {
                True -> {
                jr.call(jr.call(jr.call(l_result, "append_3", [l_path, jr.get(l_start), jr.get(l_open)]), "append_1", [jr.JChar(46)]), "append_1", [jr.call(jr.get_field(this, "arguments"), "get_1", [l_identifier])])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_identifier, "startsWith_1", [jr.JStr("\"")])) { True -> jr.JBool(True) False -> jr.call(l_identifier, "endsWith_1", [jr.JStr(")")]) }) {
                True -> {
                jr.call(jr.call(jr.call(l_result, "append_3", [l_path, jr.get(l_start), jr.get(l_open)]), "append_1", [jr.JChar(46)]), "append_1", [jr.call(this, "text_1", [l_identifier])])
                Nil
            }
                False -> {
                jr.call(jr.call(jr.call(l_result, "append_3", [l_path, jr.get(l_start), jr.get(l_open)]), "append_1", [jr.JChar(46)]), "append_1", [l_identifier])
                Nil
            }
            }
            }
            }
            }
            jr.set(l_start, jr.as_i(jr.add(l_end, jr.JInt(1))))
            jr.set(l_open, jr.as_i(jr.call(l_path, "indexOf_2", [jr.JChar(91), jr.get(l_start)])))
            Nil
        })
            jr.ret(jr.call(jr.call(l_result, "append_1", [jr.call(l_path, "substring_1", [jr.get(l_start)])]), "toString_0", []))
        jr.JNull
    })
}

fn c1_m58__objecttext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_field] = jargs
    jr.method(fn() {
            jr.call(this, "collect_2", [l_name, jr.get_field(this, "other")])
            case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JStr(""))
            Nil
        }
            False -> Nil
        }
            let l_owner = jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject")
            jr.ret(case jr.truth(jr.call(jr.get_field(this, "variables"), "has_2", [l_owner, l_field])) { True -> jr.call(this, "variableText_2", [l_owner, l_field]) False -> jr.JStr("") })
        jr.JNull
    })
}

fn c1_m59__choose(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_argument] = jargs
        let l_choices = jr.call(jr.call(this, "text_1", [l_argument]), "split_2", [jr.JStr(","), jr.JInt(-1)])
    jr.aget(l_choices, jr.call(jr.get_field(this, "util"), "Random_1", [jr.sub(jr.alen(l_choices), jr.JInt(1))]))
}

fn c1_m60__parsechoice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_raw] = jargs
    jr.method(fn() {
            let l_value = jr.call(l_raw, "trim_0", [])
            let l_index = jr.cell(jr.as_i(case jr.truth(case jr.truth(jr.call(l_value, "startsWith_1", [jr.JStr("+")])) { True -> jr.JBool(True) False -> jr.call(l_value, "startsWith_1", [jr.JStr("-")]) }) { True -> jr.JInt(1) False -> jr.JInt(0) }))
            let l_start = jr.as_i(jr.get(l_index))
            jr.while_simple(fn() { case jr.truth(case jr.truth(jr.lt(jr.get(l_index), jr.call(l_value, "length_0", []))) { True -> jr.ge(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(48)) False -> jr.JBool(False) }) { True -> jr.le(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(57)) False -> jr.JBool(False) } }, fn() {
            jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
            Nil
        })
            let l_digits = jr.cell(jr.as_i(jr.sub(jr.get(l_index), l_start)))
            case jr.truth(case jr.truth(jr.lt(jr.get(l_index), jr.call(l_value, "length_0", []))) { True -> jr.eq(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(46)) False -> jr.JBool(False) }) {
            True -> {
            jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
            jr.while_simple(fn() { case jr.truth(case jr.truth(jr.lt(jr.get(l_index), jr.call(l_value, "length_0", []))) { True -> jr.ge(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(48)) False -> jr.JBool(False) }) { True -> jr.le(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(57)) False -> jr.JBool(False) } }, fn() {
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                jr.incr(fn() { jr.get(l_digits) }, fn(jv) { jr.set(l_digits, jv) }, 1, True)
                Nil
            })
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get(l_digits), jr.JInt(0))) {
            True -> {
            jr.ret(jr.as_d(jr.get_static("Double", "NaN")))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.lt(jr.get(l_index), jr.call(l_value, "length_0", []))) { True -> case jr.truth(jr.eq(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(69))) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(101)) } False -> jr.JBool(False) }) {
            True -> {
            let l_exp = jr.as_i(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True))
            case jr.truth(case jr.truth(jr.lt(jr.get(l_index), jr.call(l_value, "length_0", []))) { True -> case jr.truth(jr.eq(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(45))) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(43)) } False -> jr.JBool(False) }) {
                True -> {
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            let l_after = jr.as_i(jr.get(l_index))
            jr.while_simple(fn() { case jr.truth(case jr.truth(jr.lt(jr.get(l_index), jr.call(l_value, "length_0", []))) { True -> jr.ge(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(48)) False -> jr.JBool(False) }) { True -> jr.le(jr.call(l_value, "charAt_1", [jr.get(l_index)]), jr.JChar(57)) False -> jr.JBool(False) } }, fn() {
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
            case jr.truth(jr.eq(jr.get(l_index), l_after)) {
                True -> {
                jr.set(l_index, jr.as_i(l_exp))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call_static("Double", "parseDouble_1", [jr.call(l_value, "substring_2", [jr.JInt(0), jr.get(l_index)])])))
        jr.JNull
    })
}

fn c1_m61__digits(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value, l_size] = jargs
    let l_value = jr.as_j(l_value)
    let l_size = jr.as_i(l_size)
        let l_text = jr.call_static("Long", "toString_1", [l_value])
    case jr.truth(jr.lt(jr.call(l_text, "length_0", []), l_size)) { True -> jr.concat(jr.call(jr.JStr("000"), "substring_2", [jr.JInt(0), jr.sub(l_size, jr.call(l_text, "length_0", []))]), l_text) False -> l_text }
}

fn c1_m62__text(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            let l_expression = jr.call_static("GDInstructionOperands", "term_1", [l_value])
            case jr.truth(case jr.truth(jr.call(l_expression, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(l_expression, "equals_1", [jr.JStr("EMPTY_STRING")]) }) {
            True -> {
            jr.ret(jr.JStr(""))
            Nil
        }
            False -> Nil
        }
            let l_plus = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_expression, jr.JStr("+")]))
            case jr.truth(jr.gt(l_plus, jr.JInt(0))) {
            True -> {
            jr.ret(jr.add(jr.call(this, "text_1", [jr.call(l_expression, "substring_2", [jr.JInt(0), l_plus])]), jr.call(this, "text_1", [jr.call(l_expression, "substring_1", [jr.add(l_plus, jr.JInt(1))])])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("\"")])) {
            True -> {
            jr.ret(jr.call_static("GDInstructionOperands", "unquote_1", [l_expression]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_expression, "endsWith_1", [jr.JStr(".ClickedButtonId()")])) {
            True -> {
            let l_object_name = jr.call_static("GDInstructionOperands", "path_1", [jr.call(l_expression, "substring_2", [jr.JInt(0), jr.call(l_expression, "indexOf_1", [jr.JStr(".ClickedButtonId()")])])])
            jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "titleClicks"), "getOrDefault_2", [l_object_name, jr.JStr("")]))
            Nil
        }
            False -> Nil
        }
            let l_open = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(40)]))
            case jr.truth(case jr.truth(jr.ge(l_open, jr.JInt(0))) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr(")")]) False -> jr.JBool(False) }) {
            True -> {
            let l_function = jr.call(l_expression, "substring_2", [jr.JInt(0), l_open])
            let l_arg = jr.call(jr.call(l_expression, "substring_2", [jr.add(l_open, jr.JInt(1)), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(1))]), "trim_0", [])
            case jr.truth(jr.call(l_function, "startsWith_1", [jr.JStr("DialogueTree::")])) {
                True -> {
                let l_operation = jr.call_static("GDInstructionOperands", "term_1", [jr.call(l_function, "substring_1", [jr.call(jr.JStr("DialogueTree::"), "length_0", [])])])
                case jr.truth(jr.call(jr.JStr("Option"), "equals_1", [l_operation])) {
                    True -> {
                    jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "dialogue"), "option_1", [jr.to_i(jr.call(this, "number_1", [l_arg]))]))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.JStr("OptionsCount"), "equals_1", [l_operation])) {
                    True -> {
                    jr.ret(jr.call_static("Integer", "toString_1", [jr.call(jr.get_field(jr.get_field(this, "state"), "dialogue"), "optionCount_0", [])]))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "dialogue"), "expression_2", [l_operation, jr.call_static("GDInstructionOperands", "unquote_1", [l_arg])]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".PickedChoice")])) { True -> jr.JBool(True) False -> jr.call(l_function, "endsWith_1", [jr.JStr(".FocusedChoice")]) }) { True -> jr.JBool(True) False -> jr.call(l_function, "endsWith_1", [jr.JStr(".Speaker")]) }) { True -> jr.JBool(True) False -> jr.call(l_function, "endsWith_1", [jr.JStr(".Portrait")]) }) {
                True -> {
                jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.call(l_function, "indexOf_1", [jr.JChar(46)])]), jr.get_field(this, "other")])
                case jr.truth(jr.not(jr.call(jr.get_field(this, "other"), "isEmpty_0", []))) {
                    True -> {
                    let l_box = jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "dialogueBox")
                    case jr.truth(jr.ne(l_box, jr.get_static("GDDialogueBox", "EMPTY"))) {
                        True -> {
                        case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".PickedChoice")])) {
                            True -> {
                            jr.ret(jr.call(l_box, "picked_1", [jr.call(jr.get_field(this, "state"), "frameIndex_0", [])]))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".FocusedChoice")])) {
                            True -> {
                            jr.ret(jr.call(l_box, "focusedChoice_0", []))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".Speaker")])) {
                            True -> {
                            jr.ret(jr.call(l_box, "speaker_0", []))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.ret(jr.call(l_box, "portrait_0", []))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".SelectedItem")])) { True -> jr.JBool(True) False -> jr.call(l_function, "endsWith_1", [jr.JStr(".LockedItemChoice")]) }) { True -> jr.JBool(True) False -> jr.call(l_function, "endsWith_1", [jr.JStr(".FocusedItem")]) }) {
                True -> {
                jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.call(l_function, "indexOf_1", [jr.JChar(46)])]), jr.get_field(this, "other")])
                case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                    True -> {
                    jr.ret(jr.JStr(""))
                    Nil
                }
                    False -> Nil
                }
                let l_owner = jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")])
                case jr.truth(jr.ne(jr.get_field(l_owner, "characterSelector"), jr.get_static("GDCharacterSelector", "EMPTY"))) {
                    True -> {
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".LockedItemChoice")])) {
                        True -> {
                        jr.ret(jr.call(jr.get_field(l_owner, "characterSelector"), "lockedChoice_0", []))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".FocusedItem")])) {
                        True -> {
                        jr.ret(jr.call(jr.get_field(l_owner, "characterSelector"), "focused_0", []))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.call(jr.get_field(l_owner, "characterSelector"), "selected_0", []))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.call(this, "variableText_2", [jr.get_field(l_owner, "gdObject"), jr.JStr("SelectedItemId")]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".ItemIcon")])) { True -> jr.JBool(True) False -> jr.call(l_function, "endsWith_1", [jr.JStr(".EquippedItem")]) }) { True -> jr.JBool(True) False -> jr.call(l_function, "endsWith_1", [jr.JStr(".FailureReason")]) }) {
                True -> {
                jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.call(l_function, "indexOf_1", [jr.JChar(46)])]), jr.get_field(this, "other")])
                case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                    True -> {
                    jr.ret(jr.JStr(""))
                    Nil
                }
                    False -> Nil
                }
                let l_shop = jr.get_field(jr.call(jr.get_field(this, "other"), "get_1", [jr.JInt(0)]), "shop")
                case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".FailureReason")])) {
                    True -> {
                    jr.ret(jr.call(l_shop, "failure_0", []))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".ItemIcon")])) { True -> jr.call(l_shop, "image_1", [jr.call(this, "text_1", [l_arg])]) False -> jr.call(l_shop, "equipped_1", [jr.call(this, "text_1", [l_arg])]) })
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.call(l_function, "equals_1", [jr.JStr("SettingsDialog::ChoiceValue")])) { True -> jr.JBool(True) False -> jr.call(l_function, "equals_1", [jr.JStr("SettingsDialog::this.gdUtil.ChoiceValue")]) }) {
                True -> {
                jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "dialogs"), "label_1", [jr.call(this, "text_1", [l_arg])]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.call(l_function, "contains_1", [jr.JStr(".Swipe::")])) { True -> jr.call(l_function, "endsWith_1", [jr.JStr("Average4Direction")]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "objectSwipe"), "average_1", [jr.JBool(False)]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.call(l_function, "contains_1", [jr.JStr(".Swipe::")])) { True -> jr.call(l_function, "endsWith_1", [jr.JStr("Average8Direction")]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "objectSwipe"), "average_1", [jr.JBool(True)]))
                Nil
            }
                False -> Nil
            }
            {
                    let l_global_text_path = jr.cell(jr.JNull)
                    let l_comma = jr.cell(jr.JInt(0))
                    let l_source = jr.cell(jr.JNull)
                    let l_values = jr.cell(jr.JNull)
                    let l_end = jr.cell(jr.JInt(0))
                    let l_split = jr.cell(jr.JInt(0))
                    let l_original = jr.cell(jr.JNull)
                    let l_begin = jr.cell(jr.JInt(0))
                    let l_length = jr.cell(jr.JInt(0))
                    let l_layout_comma = jr.cell(jr.JInt(0))
                    let l_millis = jr.cell(jr.JLong(0))
                    let l_clock = jr.cell(jr.JNull)
            jr.switch(l_function, [
            #(False, [jr.JStr("")], fn() {
                    jr.ret(jr.call(this, "text_1", [l_arg]))
                Nil
            }),
            #(False, [jr.JStr("FileSystem.DesktopPath")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FileSystem::DesktopPath")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FileSystem::this.gdUtil.DesktopPath")], fn() {
                    jr.ret(jr.call(jr.call_static("GDDirectories", "getInstance_0", []), "desktopPath_0", []))
                Nil
            }),
            #(False, [jr.JStr("FileSystem.DocumentsPath")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FileSystem::DocumentsPath")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FileSystem::this.gdUtil.DocumentsPath")], fn() {
                    jr.ret(jr.call(jr.call_static("GDDirectories", "getInstance_0", []), "documentsPath_0", []))
                Nil
            }),
            #(False, [jr.JStr("FileSystem.PathDelimiter")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FileSystem::PathDelimiter")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FileSystem::this.gdUtil.PathDelimiter")], fn() {
                    jr.ret(jr.call_static("String", "valueOf_1", [jr.call_static("FileSystem", "PathDelimiter_0", [])]))
                Nil
            }),
            #(False, [jr.JStr("LastPressedKey")], fn() {
                    jr.ret(jr.call(jr.get_field(this, "state"), "lastPressedKey_0", []))
                Nil
            }),
            #(False, [jr.JStr("Toolbar::SelectedTool")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Toolbar::this.gdUtil.SelectedTool")], fn() {
                    jr.ret(jr.get_field(jr.get_field(this, "state"), "selectedTool"))
                Nil
            }),
            #(False, [jr.JStr("NewLine")], fn() {
                    jr.ret(jr.JStr("\n"))
                Nil
            }),
            #(False, [jr.JStr("GetArgumentAsString")], fn() {
                    jr.ret(jr.call_static("GDInstructionOperands", "stringValue_1", [jr.call(jr.get_field(this, "arguments"), "getOrDefault_2", [jr.call_static("GDInstructionOperands", "unquote_1", [l_arg]), jr.JStr("")])]))
                Nil
            }),
            #(False, [jr.JStr("VariableString")], fn() {
                    jr.ret(jr.call(this, "variableText_2", [jr.call(this, "scope_1", [l_arg]), case jr.truth(jr.call(l_arg, "contains_1", [jr.JStr("[")])) { True -> jr.call(this, "structurePath_1", [l_arg]) False -> jr.call_static("GDInstructionOperands", "path_1", [l_arg]) }]))
                Nil
            }),
            #(False, [jr.JStr("GlobalVariableString")], fn() {
                    jr.set(l_global_text_path, case jr.truth(case jr.truth(jr.call(l_arg, "contains_1", [jr.JStr("][")])) { True -> jr.JBool(True) False -> jr.call(l_arg, "contains_1", [jr.JStr(".")]) }) { True -> jr.call(this, "structurePath_1", [l_arg]) False -> jr.call_static("GDInstructionOperands", "path_1", [l_arg]) })
                    case jr.truth(jr.call(jr.get_field(jr.get_field(this, "game"), "implicitStructureStrings"), "containsKey_1", [jr.get(l_global_text_path)])) {
                        True -> {
                        jr.ret(jr.call(jr.get_field(jr.get_field(this, "game"), "implicitStructureStrings"), "get_1", [jr.get(l_global_text_path)]))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.call(this, "variableText_2", [jr.get_field(this, "game"), jr.get(l_global_text_path)]))
                Nil
            }),
            #(False, [jr.JStr("Choose::RandomString")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Choose::this.gdUtil.RandomString")], fn() {
                    jr.ret(jr.call(this, "choose_1", [l_arg]))
                Nil
            }),
            #(False, [jr.JStr("ArrayTools::Join")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ArrayTools::this.gdUtil.Join")], fn() {
                    jr.set(l_comma, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_source, jr.call(jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_comma)]), "trim_0", []))
                    jr.set(l_values, jr.call(jr.get_field(this, "variables"), "get_2", [jr.call(this, "scope_1", [jr.get(l_source)]), jr.call_static("GDInstructionOperands", "path_1", [jr.get(l_source)])]))
                    case jr.truth(jr.not(jr.instance_of(jr.get(l_values), "StringArr"))) {
                        True -> {
                        jr.ret(jr.JStr(""))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.call_static("String", "join_2", [jr.call(this, "text_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_comma), jr.JInt(1))])]), jr.get(l_values)]))
                Nil
            }),
            #(False, [jr.JStr("SubStr")], fn() {
                    jr.set(l_end, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_split, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_end)]), jr.JStr(",")])))
                    jr.set(l_original, jr.call(this, "text_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_split)])]))
                    jr.set(l_begin, jr.as_i(jr.call_static("Math", "min_2", [jr.call(jr.get(l_original), "length_0", []), jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.add(jr.get(l_split), jr.JInt(1)), jr.get(l_end)])]))])])))
                    jr.set(l_length, jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_end), jr.JInt(1))])]))])))
                    jr.ret(jr.call(jr.get(l_original), "substring_2", [jr.get(l_begin), jr.add(jr.get(l_begin), jr.call_static("Math", "min_2", [jr.get(l_length), jr.sub(jr.call(jr.get(l_original), "length_0", []), jr.get(l_begin))]))]))
                Nil
            }),
            #(False, [jr.JStr("VoiceRecognition::RetrieveStatus")], fn() {
                Nil
            }),
            #(False, [jr.JStr("VoiceRecognition::this.gdUtil.RetrieveStatus")], fn() {
                    jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "voiceRecognition"), "status_0", []))
                Nil
            }),
            #(False, [jr.JStr("VoiceRecognition::RetrieveError")], fn() {
                Nil
            }),
            #(False, [jr.JStr("VoiceRecognition::this.gdUtil.RetrieveError")], fn() {
                    jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "voiceRecognition"), "error_0", []))
                Nil
            }),
            #(False, [jr.JStr("VoiceRecognition::RetrievetResultText")], fn() {
                Nil
            }),
            #(False, [jr.JStr("VoiceRecognition::this.gdUtil.RetrievetResultText")], fn() {
                    jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "voiceRecognition"), "result_0", []))
                Nil
            }),
            #(False, [jr.JStr("Gamepads::this.gdUtil.GamepadType")], fn() {
                    jr.ret(jr.call(jr.get_field(this, "state"), "gamepadType_1", [jr.to_i(jr.call(this, "number_1", [l_arg]))]))
                Nil
            }),
            #(False, [jr.JStr("Gamepads::this.gdUtil.LastButtonString")], fn() {
                    jr.set(l_layout_comma, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.ret(jr.call(jr.get_field(this, "state"), "lastGamepadButton_2", [jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_layout_comma)])])), jr.call(this, "text_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_layout_comma), jr.JInt(1))])])]))
                Nil
            }),
            #(False, [jr.JStr("CommonUtils::this.gdUtil.ToLocaleString")], fn() {
                    jr.ret(jr.call(jr.call_static("NumberFormat", "getNumberInstance_0", []), "format_1", [jr.call(this, "number_1", [l_arg])]))
                Nil
            }),
            #(False, [jr.JStr("TimeFormatter::ClipTime")], fn() {
                Nil
            }),
            #(False, [jr.JStr("TimeFormatter::this.gdUtil.ClipTime")], fn() {
                    {
                        let l_seconds = jr.as_j(jr.call_static("Math", "max_2", [jr.JLong(0), jr.call_static("Math", "round_1", [jr.call(this, "number_1", [l_arg])])]))
                        let l_partial = jr.concat(jr.concat(jr.call(this, "digits_2", [jr.rem(jr.div(l_seconds, jr.JLong(60)), jr.JLong(60)), jr.JInt(2)]), jr.JStr(":")), jr.call(this, "digits_2", [jr.rem(l_seconds, jr.JLong(60)), jr.JInt(2)]))
                        jr.ret(case jr.truth(jr.lt(l_seconds, jr.JLong(3600))) { True -> l_partial False -> jr.concat(jr.concat(jr.call(this, "digits_2", [jr.div(l_seconds, jr.JLong(3600)), jr.JInt(2)]), jr.JStr(":")), l_partial) })
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("TimeFormatter::this.gdUtil.SecondsToHHMMSS000")], fn() {
                    jr.set(l_millis, jr.as_j(jr.call_static("Math", "floorMod_2", [jr.to_j(jr.mul(jr.call(this, "number_1", [l_arg]), jr.JDouble(1000.0))), jr.JLong(86400000)])))
                    jr.set(l_clock, jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.call(this, "digits_2", [jr.div(jr.get(l_millis), jr.JLong(3600000)), jr.JInt(2)]), jr.JStr(":")), jr.call(this, "digits_2", [jr.rem(jr.div(jr.get(l_millis), jr.JLong(60000)), jr.JLong(60)), jr.JInt(2)])), jr.JStr(":")), jr.call(this, "digits_2", [jr.rem(jr.div(jr.get(l_millis), jr.JLong(1000)), jr.JLong(60)), jr.JInt(2)])), jr.JStr(".")), jr.call(this, "digits_2", [jr.rem(jr.get(l_millis), jr.JLong(1000)), jr.JInt(3)])))
                    jr.ret(case jr.truth(jr.lt(jr.get(l_millis), jr.JLong(3600000))) { True -> jr.call(jr.get(l_clock), "substring_1", [jr.JInt(3)]) False -> jr.get(l_clock) })
                Nil
            }),
            #(False, [jr.JStr("PlayerAuthentication::this.gdUtil.Username")], fn() {
                    jr.ret(jr.JStr(""))
                Nil
            }),
            #(False, [jr.JStr("SwipeGesture::Layer")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SwipeGesture::this.gdUtil.Layer")], fn() {
                    jr.ret(jr.get_field(jr.get_field(jr.get_field(this, "state"), "swipe"), "layer"))
                Nil
            }),
            #(False, [jr.JStr("LargeNumberToString")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ToString")], fn() {
                    jr.ret(jr.call_static("GDInstructionOperands", "stringValue_1", [jr.call(this, "number_1", [l_arg])]))
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::Color")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::this.gdUtil.Color")], fn() {
                    jr.ret(jr.call_static("GDInstructionOperands", "cardColor_1", [jr.call(this, "number_1", [l_arg])]))
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::HslToRgb")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::this.gdUtil.HslToRgb")], fn() {
                    jr.ret(jr.call(this, "hslToRgb_1", [l_arg]))
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::RgbMean")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::this.gdUtil.RgbMean")], fn() {
                    jr.ret(jr.call(this, "rgbMean_1", [l_arg]))
                Nil
            }),
            #(True, [], fn() {
                    case jr.truth(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".VariableString")])) { True -> jr.lt(jr.get_field(this, "selected"), jr.call(jr.get_field(this, "selection"), "size_0", [])) False -> jr.JBool(False) }) {
                        True -> {
                        let l_any_type = jr.get_field(jr.call(jr.get_field(this, "selection"), "get_1", [jr.get_field(this, "selected")]), "gdObject")
                        case jr.truth(jr.call(l_function, "equals_1", [jr.concat(jr.get_field(l_any_type, "name"), jr.JStr(".VariableString"))])) {
                            True -> {
                            jr.ret(jr.call(this, "variableText_2", [l_any_type, jr.call_static("GDInstructionOperands", "path_1", [l_arg])]))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".AnimationName")])) {
                        True -> {
                        jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_function, "length_0", []), jr.call(jr.JStr(".AnimationName"), "length_0", []))]), jr.get_field(this, "other")])
                        case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                            True -> {
                            jr.ret(jr.JStr(""))
                            Nil
                        }
                            False -> Nil
                        }
                        let l_any_type = jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject")
                        jr.ret(jr.call(l_any_type, "getAnimationFromIndex_1", [jr.get_field(l_any_type, "animation")]))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".ObjectName")])) {
                        True -> {
                        jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_function, "length_0", []), jr.call(jr.JStr(".ObjectName"), "length_0", []))]), jr.get_field(this, "other")])
                        jr.ret(case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) { True -> jr.JStr("") False -> jr.get_field(jr.get_field(jr.call(jr.get_field(this, "other"), "get_1", [jr.JInt(0)]), "gdObject"), "name") })
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".String")])) {
                        True -> {
                        jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_function, "length_0", []), jr.call(jr.JStr(".String"), "length_0", []))]), jr.get_field(this, "other")])
                        jr.ret(case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) { True -> jr.JStr("") False -> jr.call(jr.call(jr.get_field(this, "other"), "get_1", [jr.JInt(0)]), "Text_0", []) })
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("GDGameLayer.Text")])) {
                        True -> {
                        jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_function, "length_0", []), jr.call(jr.JStr("GDGameLayer.Text"), "length_0", []))]), jr.get_field(this, "other")])
                        jr.ret(case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) { True -> jr.JStr("") False -> jr.call(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "Text_0", []) })
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".VariableString")])) {
                        True -> {
                        jr.ret(jr.call(this, "objectText_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.call(l_function, "indexOf_1", [jr.JChar(46)])]), l_arg]))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".Animation::Name")])) { True -> jr.JBool(True) False -> jr.call(l_function, "endsWith_1", [jr.JStr(".Animation::this.gdUtil.Name")]) }) {
                        True -> {
                        jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.call(l_function, "indexOf_1", [jr.JChar(46)])]), jr.get_field(this, "other")])
                        case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                            True -> {
                            jr.ret(jr.JStr(""))
                            Nil
                        }
                            False -> Nil
                        }
                        let l_animated = jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject")
                        jr.ret(jr.call(l_animated, "getAnimationFromIndex_1", [jr.get_field(l_animated, "animation")]))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".AnimationName")])) {
                        True -> {
                        jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_function, "length_0", []), jr.call(jr.JStr(".AnimationName"), "length_0", []))]), jr.get_field(this, "other")])
                        case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                            True -> {
                            jr.ret(jr.JStr(""))
                            Nil
                        }
                            False -> Nil
                        }
                        let l_any_type = jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject")
                        jr.ret(jr.call(l_any_type, "getAnimationFromIndex_1", [jr.get_field(l_any_type, "animation")]))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".ObjectName")])) {
                        True -> {
                        case jr.truth(jr.not(jr.call(jr.get_field(jr.get_field(this, "state"), "clickedObject"), "isEmpty_0", []))) {
                            True -> {
                            jr.ret(jr.get_field(jr.get_field(this, "state"), "clickedObject"))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.call(this, "collect_2", [jr.call(l_function, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_function, "length_0", []), jr.JInt(11))]), jr.get_field(this, "other")])
                        jr.ret(case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) { True -> jr.JStr("") False -> jr.get_field(jr.get_field(jr.call(jr.get_field(this, "other"), "get_1", [jr.JInt(0)]), "gdObject"), "name") })
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr(".Layer")])) {
                        True -> {
                        let l_name = jr.call(l_function, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_function, "length_0", []), jr.JInt(6))])
                        case jr.truth(jr.instance_of(jr.call(jr.get_field(this, "arguments"), "get_1", [l_name]), "GDGameLayer")) {
                            True -> {
                            jr.ret(jr.get_field(jr.get_field(jr.call(jr.get_field(this, "arguments"), "get_1", [l_name]), "gdObject"), "gdLayerName"))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.lt(jr.get_field(this, "selected"), jr.call(jr.get_field(this, "selection"), "size_0", []))) { True -> jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(jr.call(jr.get_field(this, "selection"), "get_1", [jr.get_field(this, "selected")]), "gdObject"), "name")]) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.get_field(jr.get_field(jr.call(jr.get_field(this, "selection"), "get_1", [jr.get_field(this, "selected")]), "gdObject"), "gdLayerName"))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.call(this, "collect_2", [l_name, jr.get_field(this, "other")])
                        jr.ret(case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) { True -> jr.JStr("") False -> jr.get_field(jr.get_field(jr.call(jr.get_field(this, "other"), "get_1", [jr.JInt(0)]), "gdObject"), "gdLayerName") })
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.call_static("GDInstructionOperands", "stringValue_1", [jr.call(this, "number_1", [l_expression])]))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(jr.get_field(this, "state"), "eventNumbers"), "containsKey_1", [l_expression])) {
            True -> {
            jr.ret(jr.call_static("GDInstructionOperands", "stringValue_1", [jr.call(jr.get_field(jr.get_field(this, "state"), "eventNumbers"), "get_1", [l_expression])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "arguments"), "containsKey_1", [l_expression])) {
            True -> {
            jr.ret(jr.call_static("GDInstructionOperands", "stringValue_1", [jr.call(jr.get_field(this, "arguments"), "get_1", [l_expression])]))
            Nil
        }
            False -> Nil
        }
            let l_name = jr.call_static("GDInstructionOperands", "path_1", [l_expression])
            let l_separator = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(46)]))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(l_separator, jr.JInt(0))) { True -> jr.not(jr.call(l_expression, "startsWith_1", [jr.JStr("this.")])) False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_expression, "startsWith_1", [jr.JStr("globals.")])) False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_expression, "startsWith_1", [jr.JStr("gameGlobals.")])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "collect_2", [jr.call(l_expression, "substring_2", [jr.JInt(0), l_separator]), jr.get_field(this, "other")])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "other"), "isEmpty_0", []))) {
                True -> {
                let l_data = jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject")
                let l_property = jr.call(l_expression, "substring_1", [jr.add(l_separator, jr.JInt(1))])
                let l_array_start = jr.as_i(jr.call(l_property, "indexOf_1", [jr.JChar(91)]))
                case jr.truth(case jr.truth(case jr.truth(jr.gt(l_array_start, jr.JInt(0))) { True -> jr.call(l_property, "endsWith_1", [jr.JStr("]")]) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "variables"), "has_2", [l_data, jr.call(l_property, "substring_2", [jr.JInt(0), l_array_start])]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.call(this, "variableText_2", [l_data, l_property]))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.get_field(this, "variables"), "has_2", [l_data, l_property])) {
                    True -> {
                    jr.ret(jr.call(this, "variableText_2", [l_data, l_property]))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_bracket = jr.as_i(jr.call(l_name, "indexOf_1", [jr.JChar(91)]))
            case jr.truth(case jr.truth(case jr.truth(jr.gt(l_bracket, jr.JInt(0))) { True -> jr.call(l_name, "endsWith_1", [jr.JStr("]")]) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "variables"), "has_2", [jr.call(this, "owner_1", [l_name]), jr.call(l_name, "substring_2", [jr.JInt(0), l_bracket])]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(this, "variableText_2", [jr.call(this, "owner_1", [l_name]), l_name]))
            Nil
        }
            False -> Nil
        }
            let l_close = jr.as_i(jr.call(l_name, "indexOf_2", [jr.JStr("]."), jr.add(l_bracket, jr.JInt(1))]))
            case jr.truth(case jr.truth(jr.gt(l_bracket, jr.JInt(0))) { True -> jr.gt(l_close, l_bracket) False -> jr.JBool(False) }) {
            True -> {
            let l_index = jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_name, "substring_2", [jr.add(l_bracket, jr.JInt(1)), l_close])])))
            let l_field = jr.concat(jr.concat(jr.call(l_name, "substring_2", [jr.JInt(0), jr.add(l_bracket, jr.JInt(1))]), l_index), jr.call(l_name, "substring_1", [l_close]))
            case jr.truth(jr.call(jr.get_field(jr.get_field(this, "state"), "structureStrings"), "containsKey_1", [l_field])) {
                True -> {
                jr.ret(jr.call(jr.get_field(jr.get_field(this, "state"), "structureStrings"), "get_1", [l_field]))
                Nil
            }
                False -> Nil
            }
            let l_child_path = jr.call(this, "structurePath_1", [l_field])
            let l_child_owner = jr.call(this, "scope_1", [l_expression])
            case jr.truth(jr.call(jr.get_field(this, "variables"), "has_2", [l_child_owner, l_child_path])) {
                True -> {
                jr.ret(jr.call(this, "variableText_2", [l_child_owner, l_child_path]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_scope = jr.call(this, "scope_1", [l_expression])
            case jr.truth(jr.call(jr.get_field(this, "variables"), "has_2", [l_scope, l_name])) {
            True -> {
            jr.ret(jr.call(this, "variableText_2", [l_scope, l_name]))
            Nil
        }
            False -> Nil
        }
            let l_field = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(46)]))
            case jr.truth(case jr.truth(jr.gt(l_field, jr.JInt(0))) { True -> jr.call_static("Character", "isJavaIdentifierStart_1", [jr.call(l_expression, "charAt_1", [jr.JInt(0)])]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(this, "objectText_2", [jr.call(l_expression, "substring_2", [jr.JInt(0), l_field]), jr.call(l_expression, "substring_1", [jr.add(l_field, jr.JInt(1))])]))
            Nil
        }
            False -> Nil
        }
            jr.ret(l_expression)
        jr.JNull
    })
}

fn c1_m63__numericvariable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scope, l_path] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(l_scope, jr.get_field(this, "scene"))) { True -> jr.call(jr.get_field(jr.get_field(this, "state"), "sliderNumbers"), "containsKey_1", [l_path]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "sliderNumbers"), "get_1", [l_path])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "variables"), "has_2", [l_scope, l_path]))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_value = jr.call(jr.get_field(this, "variables"), "get_2", [l_scope, l_path])
            case jr.truth(jr.instance_of(l_value, "Number")) {
            True -> {
            jr.ret(jr.as_d(jr.call(l_value, "doubleValue_0", [])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_value, "Boolean")) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.call(jr.JBool(True), "equals_1", [l_value])) { True -> jr.JInt(1) False -> jr.JInt(0) })))
            Nil
        }
            False -> Nil
        }
            let l_literal = jr.call(jr.call(l_value, "toString_0", []), "trim_0", [])
            case jr.truth(jr.call(l_literal, "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call_static("Double", "parseDouble_1", [l_literal])))
        jr.JNull
    })
}

fn c1_m64__behaviorvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_function, l_argument] = jargs
    jr.method(fn() {
            let l_method = jr.call(l_function, "replace_2", [jr.JStr("::this.gdUtil."), jr.JStr("::")])
            case jr.truth(jr.call(l_method, "contains_1", [jr.JStr(".PlayingCard::")])) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("GDInstructionOperands", "cardNumber_2", [jr.call(this, "cardId_2", [l_layer, jr.JStr("PlayingCard")]), jr.call(l_method, "substring_1", [jr.add(jr.call(l_method, "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_method, "endsWith_1", [jr.JStr("::AimingAngle")])) {
            True -> {
            jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(l_layer, "gdObject"), "turret_1", [jr.call(l_method, "substring_2", [jr.add(jr.call(l_method, "indexOf_1", [jr.JChar(46)]), jr.JInt(1)), jr.call(l_method, "indexOf_1", [jr.JStr("::")])])]), "angle_0", [])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_method, "endsWith_1", [jr.JStr(".PathPainter::IntersectionX")])) { True -> jr.JBool(True) False -> jr.call(l_method, "endsWith_1", [jr.JStr(".PathPainter::IntersectionY")]) }) {
            True -> {
            case jr.truth(jr.call(jr.get_field(jr.get_field(this, "state"), "fieldPaths"), "containsKey_1", [l_layer])) {
                True -> {
                let l_path = jr.call(jr.get_field(jr.get_field(this, "state"), "fieldPaths"), "get_1", [l_layer])
                jr.ret(jr.as_d(case jr.truth(jr.call(l_method, "endsWith_1", [jr.JStr("IntersectionX")])) { True -> jr.get_field(l_path, "hitX") False -> jr.get_field(l_path, "hitY") }))
                Nil
            }
                False -> Nil
            }
            let l_field = jr.concat(jr.JStr("__behavior.PathPainter.MarchingSquare"), jr.call(l_method, "substring_1", [jr.add(jr.call(l_method, "indexOf_1", [jr.JStr("::")]), jr.JInt(2))]))
            case jr.truth(jr.call(jr.get_field(this, "variables"), "has_2", [jr.get_field(l_layer, "gdObject"), l_field])) {
                True -> {
                jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(l_layer, "gdObject"), l_field])))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unknown behavior expression "), l_function)]))
        jr.JNull
    })
}

fn c1_m65__groupcenter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group, l_horizontal] = jargs
        let l_layers = jr.new("ArrayList", [])
        jr.call(this, "collect_2", [jr.call(l_group, "trim_0", []), l_layers])
        let l_min = jr.cell(jr.as_d(jr.get_static("Double", "POSITIVE_INFINITY")))
        let l_max = jr.cell(jr.as_d(jr.get_static("Double", "NEGATIVE_INFINITY")))
        jr.for_each("", l_layers, fn(l_layer) { {
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.set(l_min, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_min), jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(l_layer, "gdObject"), case jr.truth(l_horizontal) { True -> jr.JStr("BoundingBoxLeft") False -> jr.JStr("BoundingBoxTop") }])])))
            jr.set(l_max, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_max), jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(l_layer, "gdObject"), case jr.truth(l_horizontal) { True -> jr.JStr("BoundingBoxRight") False -> jr.JStr("BoundingBoxBottom") }])])))
            Nil
        } })
    jr.as_d(case jr.truth(jr.le(jr.get(l_min), jr.get(l_max))) { True -> jr.mul(jr.add(jr.get(l_min), jr.get(l_max)), jr.JDouble(0.5)) False -> jr.JInt(0) })
}

fn c1_m66__betweenpositions(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_coordinates, l_distance] = jargs
    jr.method(fn() {
            let l_third = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_coordinates, jr.JStr(",")]))
            let l_second = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_coordinates, "substring_2", [jr.JInt(0), l_third]), jr.JStr(",")]))
            let l_first = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_coordinates, "substring_2", [jr.JInt(0), l_second]), jr.JStr(",")]))
            let l_x1 = jr.as_d(jr.call(this, "number_1", [jr.call(l_coordinates, "substring_2", [jr.JInt(0), l_first])]))
            let l_y1 = jr.as_d(jr.call(this, "number_1", [jr.call(l_coordinates, "substring_2", [jr.add(l_first, jr.JInt(1)), l_second])]))
            let l_x2 = jr.as_d(jr.call(this, "number_1", [jr.call(l_coordinates, "substring_2", [jr.add(l_second, jr.JInt(1)), l_third])]))
            let l_y2 = jr.as_d(jr.call(this, "number_1", [jr.call(l_coordinates, "substring_1", [jr.add(l_third, jr.JInt(1))])]))
            case jr.truth(l_distance) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(l_x2, l_x1), jr.sub(l_y2, l_y1)])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.sub(l_y2, l_y1), jr.sub(l_x2, l_x1)])])))
        jr.JNull
    })
}

fn c1_m67__number(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            let l_expression = jr.call_static("GDInstructionOperands", "term_1", [l_value])
            case jr.truth(jr.call(l_expression, "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_expression, "equals_1", [jr.JStr("gameTickTimeDelayHelper.startTime")])) { True -> jr.JBool(True) False -> jr.call(l_expression, "equals_1", [jr.JStr("this.gameTickTimeDelayHelper.startTime")]) }) {
            True -> {
            jr.ret(jr.as_d(jr.get_field(jr.get_field(jr.get_field(this, "util"), "globalsGameTickTimeDelayHelper"), "startTime")))
            Nil
        }
            False -> Nil
        }
            jr.try_catch(fn() {
            jr.ret(jr.as_d(jr.call_static("Double", "parseDouble_1", [l_expression])))
            Nil
        }, [#(["NumberFormatException"], fn(l_not_literal) { {
            Nil
        } })], fn() { Nil })
            let l_split = jr.cell(jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_expression, jr.JStr("+-")])))
            case jr.truth(jr.lt(jr.get(l_split), jr.JInt(0))) {
            True -> {
            jr.set(l_split, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_expression, jr.JStr("*/")])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.gt(jr.get(l_split), jr.JInt(0))) {
            True -> {
            let l_left = jr.as_d(jr.call(this, "number_1", [jr.call(l_expression, "substring_2", [jr.JInt(0), jr.get(l_split)])]))
            let l_right = jr.as_d(jr.call(this, "number_1", [jr.call(l_expression, "substring_1", [jr.add(jr.get(l_split), jr.JInt(1))])]))
            {
            jr.switch(jr.call(l_expression, "charAt_1", [jr.get(l_split)]), [
            #(False, [jr.JChar(43)], fn() {
                    jr.ret(jr.as_d(jr.add(l_left, l_right)))
                Nil
            }),
            #(False, [jr.JChar(45)], fn() {
                    jr.ret(jr.as_d(jr.sub(l_left, l_right)))
                Nil
            }),
            #(False, [jr.JChar(42)], fn() {
                    jr.ret(jr.as_d(jr.mul(l_left, l_right)))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.div(l_left, l_right)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("-")])) {
            True -> {
            jr.ret(jr.as_d(jr.neg(jr.call(this, "number_1", [jr.call(l_expression, "substring_1", [jr.JInt(1)])]))))
            Nil
        }
            False -> Nil
        }
            let l_open = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(40)]))
            case jr.truth(case jr.truth(jr.ge(l_open, jr.JInt(0))) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr(")")]) False -> jr.JBool(False) }) {
            True -> {
            let l_function = jr.call(l_expression, "substring_2", [jr.JInt(0), l_open])
            let l_arg = jr.call(l_expression, "substring_2", [jr.add(l_open, jr.JInt(1)), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(1))])
            case jr.truth(jr.call(l_function, "contains_1", [jr.JStr(".Swipe::")])) {
                True -> {
                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "objectSwipe"), "measure_1", [l_function])))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(l_function, "startsWith_1", [jr.JStr("SwipeGesture::")])) {
                True -> {
                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "swipe"), "value_2", [l_function, jr.call(jr.get_field(this, "state"), "sceneTime_0", [])])))
                Nil
            }
                False -> Nil
            }
            {
                    let l_axes = jr.cell(jr.JInt(0))
                    let l_center_x = jr.cell(jr.JDouble(0.0))
                    let l_mouse_layer_x = jr.cell(jr.JNull)
                    let l_center_y = jr.cell(jr.JDouble(0.0))
                    let l_mouse_layer_y = jr.cell(jr.JNull)
                    let l_divider = jr.cell(jr.JInt(0))
                    let l_lhs = jr.cell(jr.JDouble(0.0))
                    let l_rhs = jr.cell(jr.JDouble(0.0))
                    let l_weight = jr.cell(jr.JInt(0))
                    let l_boundary = jr.cell(jr.JInt(0))
                    let l_from = jr.cell(jr.JDouble(0.0))
                    let l_last = jr.cell(jr.JInt(0))
                    let l_first = jr.cell(jr.JInt(0))
                    let l_id_expression = jr.cell(jr.JNull)
                    let l_touch_separator = jr.cell(jr.JInt(0))
                    let l_touch_id = jr.cell(jr.JInt(0))
                    let l_modulo_comma = jr.cell(jr.JInt(0))
                    let l_divisor = jr.cell(jr.JDouble(0.0))
                    let l_power_comma = jr.cell(jr.JInt(0))
                    let l_pixel_comma = jr.cell(jr.JInt(0))
                    let l_px = jr.cell(jr.JInt(0))
                    let l_py = jr.cell(jr.JInt(0))
                    let l_round_separator = jr.cell(jr.JInt(0))
                    let l_precision = jr.cell(jr.JDouble(0.0))
                    let l_step_separator = jr.cell(jr.JInt(0))
                    let l_limit_separator = jr.cell(jr.JInt(0))
                    let l_float_comma = jr.cell(jr.JInt(0))
                    let l_comma = jr.cell(jr.JInt(0))
                    let l_angle_separator = jr.cell(jr.JInt(0))
                    let l_axis = jr.cell(jr.JNull)
                    let l_music = jr.cell(jr.JNull)
                    let l_split_at = jr.cell(jr.JInt(0))
                    let l_source_name = jr.cell(jr.JNull)
                    let l_items = jr.cell(jr.JNull)
                    let l_sought = jr.cell(jr.JDouble(0.0))
                    let l_separator = jr.cell(jr.JInt(0))
                    let l_inventory_name = jr.cell(jr.JNull)
                    let l_item_name = jr.cell(jr.JNull)
                    let l_dot = jr.cell(jr.JInt(0))
            jr.switch(l_function, [
            #(False, [jr.JStr("Gamepads::GamepadCount")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Gamepads::this.gdUtil.GamepadCount")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "gamepadCount_0", []))))
                Nil
            }),
            #(False, [jr.JStr("SpriteMultitouchJoystick::StickAngle")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SpriteMultitouchJoystick::this.gdUtil.StickAngle")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SpriteMultitouchJoystick::StickForce")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SpriteMultitouchJoystick::this.gdUtil.StickForce")], fn() {
                    {
                        let l_separator = jr.cell(jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                        case jr.truth(jr.lt(jr.get(l_separator), jr.JInt(0))) {
                            True -> {
                            jr.ret(jr.as_d(jr.JDouble(0.0)))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "touchStick_3", [jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_separator)])])), jr.call(this, "text_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_separator), jr.JInt(1))])]), jr.call(l_function, "endsWith_1", [jr.JStr("StickAngle")])])))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("Gamepads::StickAngle")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Gamepads::this.gdUtil.StickAngle")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Gamepads::StickForce")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Gamepads::this.gdUtil.StickForce")], fn() {
                    {
                        let l_stick_comma = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                        jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "stick_3", [jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_stick_comma])])), jr.call(this, "text_1", [jr.call(l_arg, "substring_1", [jr.add(l_stick_comma, jr.JInt(1))])]), jr.call(l_function, "endsWith_1", [jr.JStr("StickAngle")])])))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("Gamepads::LastButtonID")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Gamepads::this.gdUtil.LastButtonID")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "lastButtonId_1", [jr.to_i(jr.call(this, "number_1", [l_arg]))]))))
                Nil
            }),
            #(False, [jr.JStr("Gamepads::AxisValue")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Gamepads::this.gdUtil.AxisValue")], fn() {
                    {
                        let l_last_comma = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                        let l_first_comma = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_last_comma]), jr.JStr(",")]))
                        jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "axisValue_3", [jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_first_comma])])), jr.call(this, "text_1", [jr.call(l_arg, "substring_2", [jr.add(l_first_comma, jr.JInt(1)), l_last_comma])]), jr.call(this, "text_1", [jr.call(l_arg, "substring_1", [jr.add(l_last_comma, jr.JInt(1))])])]))))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("SettingsDialog::NumberValue")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SettingsDialog::this.gdUtil.NumberValue")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "dialogs"), "number_1", [jr.call(this, "text_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("StrFind")], fn() {
                    {
                        let l_separator = jr.cell(jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                        case jr.truth(jr.lt(jr.get(l_separator), jr.JInt(0))) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.JInt(-1))))
                            Nil
                        }
                            False -> Nil
                        }
                        let l_searched = jr.call(this, "text_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_separator)])])
                        jr.ret(jr.as_d(jr.call(l_searched, "indexOf_1", [jr.call(this, "text_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_separator), jr.JInt(1))])])])))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("StrLength")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.call(this, "text_1", [l_arg]), "length_0", []))))
                Nil
            }),
            #(False, [jr.JStr("DistanceBetweenPositions")], fn() {
                    jr.ret(jr.as_d(jr.call(this, "betweenPositions_2", [l_arg, jr.JBool(True)])))
                Nil
            }),
            #(False, [jr.JStr("DeviceSensors::OrientationAlpha")], fn() {
                Nil
            }),
            #(False, [jr.JStr("DeviceSensors::this.gdUtil.OrientationAlpha")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "orientationAlpha_0", [])))
                Nil
            }),
            #(False, [jr.JStr("DeviceSensors::OrientationBeta")], fn() {
                Nil
            }),
            #(False, [jr.JStr("DeviceSensors::this.gdUtil.OrientationBeta")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "orientationBeta_0", [])))
                Nil
            }),
            #(False, [jr.JStr("DeviceSensors::OrientationGamma")], fn() {
                Nil
            }),
            #(False, [jr.JStr("DeviceSensors::this.gdUtil.OrientationGamma")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "orientationGamma_0", [])))
                Nil
            }),
            #(False, [jr.JStr("SaveState::TimeSinceLastSave")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SaveState::this.gdUtil.TimeSinceLastSave")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "saves"), "elapsed_2", [jr.JBool(True), jr.call(jr.get_field(this, "state"), "sceneTime_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("SaveState::TimeSinceLastLoad")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SaveState::this.gdUtil.TimeSinceLastLoad")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "saves"), "elapsed_2", [jr.JBool(False), jr.call(jr.get_field(this, "state"), "sceneTime_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("ToRad")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("ToDeg")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("cos")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "cos_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("sign")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "signum_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("sin")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "sin_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("atan2")], fn() {
                    jr.set(l_axes, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.ret(jr.as_d(jr.call_static("Math", "atan2_2", [jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_axes)])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_axes), jr.JInt(1))])])])))
                Nil
            }),
            #(False, [jr.JStr("AngleBetweenPositions")], fn() {
                    jr.ret(jr.as_d(jr.call(this, "betweenPositions_2", [l_arg, jr.JBool(False)])))
                Nil
            }),
            #(False, [jr.JStr("FindCenterOfObjects::CenterOfObjectsX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FindCenterOfObjects::this.gdUtil.CenterOfObjectsX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FindCenterOfObjects::CenterOfObjectsY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")], fn() {
                    {
                        jr.call(this, "collect_2", [jr.call_static("GDInstructionOperands", "path_1", [l_arg]), jr.get_field(this, "other")])
                        let l_horizontal = jr.call(l_function, "endsWith_1", [jr.JStr("X")])
                        let l_min = jr.cell(jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
                        let l_max = jr.cell(jr.as_i(jr.get_static("Integer", "MIN_VALUE")))
                        jr.for_each_simple(jr.get_field(this, "other"), fn(l_item) { {
                            case jr.truth(jr.not(jr.call(l_item, "isDestroyed_0", []))) {
                                True -> {
                                jr.set(l_min, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_min), case jr.truth(l_horizontal) { True -> jr.call(l_item, "getXP_0", []) False -> jr.call(l_item, "getYP_0", []) }])))
                                jr.set(l_max, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_max), case jr.truth(l_horizontal) { True -> jr.call(l_item, "getX2_0", []) False -> jr.call(l_item, "getY2_0", []) }])))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        } })
                        case jr.truth(jr.lt(jr.get(l_max), jr.get(l_min))) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(case jr.truth(l_horizontal) { True -> jr.add(jr.call(jr.get_field(this, "state"), "cameraLeft_1", [jr.JStr("")]), jr.div(jr.call(jr.get_field(this, "util"), "SceneWindowWidth_0", []), jr.JInt(2))) False -> jr.add(jr.call(jr.get_field(this, "state"), "cameraTop_1", [jr.JStr("")]), jr.div(jr.call(jr.get_field(this, "util"), "SceneWindowHeight_0", []), jr.JInt(2))) })))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.ret(jr.as_d(jr.div(jr.add(jr.to_d(jr.get(l_max)), jr.to_d(jr.get(l_min))), jr.JDouble(2.0))))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("DungeonGenerator::RoomID")], fn() {
                Nil
            }),
            #(False, [jr.JStr("DungeonGenerator::this.gdUtil.RoomID")], fn() {
                Nil
            }),
            #(False, [jr.JStr("DungeonGenerator::NeighborCount")], fn() {
                Nil
            }),
            #(False, [jr.JStr("DungeonGenerator::this.gdUtil.NeighborCount")], fn() {
                    jr.call(this, "collect_2", [jr.call_static("GDInstructionOperands", "path_1", [l_arg]), jr.get_field(this, "other")])
                    jr.ret(jr.as_d(case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) { True -> jr.JInt(0) False -> jr.call(this, "numericVariable_2", [jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject"), case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("RoomID")])) { True -> jr.JStr("__DungeonGenerator.RoomID") False -> jr.JStr("__DungeonGenerator.Neighbors") }]) }))
                Nil
            }),
            #(False, [jr.JStr("MinesweeperFunctions::NeighborCount")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MinesweeperFunctions::this.gdUtil.NeighborCount")], fn() {
                    jr.call(this, "collect_2", [jr.call_static("GDInstructionOperands", "path_1", [l_arg]), jr.get_field(this, "other")])
                    jr.ret(jr.as_d(case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) { True -> jr.JInt(0) False -> jr.call(this, "numericVariable_2", [jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject"), jr.get_static("GDInstructionOperands", "GRID_NEIGHBORS")]) }))
                Nil
            }),
            #(False, [jr.JStr("Count")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(this, "countInstances_2", [jr.call_static("GDInstructionOperands", "path_1", [l_arg]), jr.JBool(True)]))))
                Nil
            }),
            #(False, [jr.JStr("")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Variable")], fn() {
                Nil
            }),
            #(False, [jr.JStr("VariableNumber")], fn() {
                    case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_arg, "contains_1", [jr.JStr("][")])) { True -> jr.JBool(True) False -> jr.call(l_arg, "contains_1", [jr.JStr("].")]) }) { True -> jr.JBool(True) False -> jr.call(l_arg, "contains_1", [jr.JStr(".VariableString(")]) }) { True -> jr.JBool(True) False -> jr.call(l_arg, "contains_1", [jr.JStr("[\"")]) }) {
                        True -> {
                        jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.call(this, "scope_1", [l_arg]), jr.call(this, "structurePath_1", [l_arg])])))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.as_d(jr.call(this, "number_1", [l_arg])))
                Nil
            }),
            #(False, [jr.JStr("GlobalVariable")], fn() {
                    jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(this, "game"), jr.call_static("GDInstructionOperands", "path_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("GetArgumentAsNumber")], fn() {
                    {
                        let l_argument = jr.call(jr.call(jr.call(jr.get_field(this, "arguments"), "getOrDefault_2", [jr.call_static("GDInstructionOperands", "unquote_1", [l_arg]), jr.JInt(0)]), "toString_0", []), "trim_0", [])
                        jr.ret(jr.as_d(case jr.truth(jr.call(l_argument, "isEmpty_0", [])) { True -> jr.JDouble(0.0) False -> jr.call_static("Double", "parseDouble_1", [l_argument]) }))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("SceneWindowWidth")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CameraWidth")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "util"), "SceneWindowWidth_0", []))))
                Nil
            }),
            #(False, [jr.JStr("ScreenHeight")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SceneWindowHeight")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CameraHeight")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "util"), "SceneWindowHeight_0", []))))
                Nil
            }),
            #(False, [jr.JStr("MouseX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CursorX")], fn() {
                    jr.set(l_center_x, jr.as_d(jr.div(jr.to_d(jr.call(jr.get_field(this, "util"), "SceneWindowWidth_0", [])), jr.JDouble(2.0))))
                    jr.set(l_mouse_layer_x, jr.call(this, "cameraLayer_1", [l_arg]))
                    jr.ret(jr.as_d(jr.add(jr.add(jr.to_d(jr.call(jr.get_field(this, "state"), "projectedOrigin_2", [jr.get(l_mouse_layer_x), jr.JBool(True)])), jr.get(l_center_x)), jr.div(jr.sub(jr.to_d(jr.call(jr.get_field(this, "util"), "MouseX_0", [])), jr.get(l_center_x)), jr.call(jr.get_field(this, "state"), "cameraZoom_1", [jr.get(l_mouse_layer_x)])))))
                Nil
            }),
            #(False, [jr.JStr("MouseY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CursorY")], fn() {
                    jr.set(l_center_y, jr.as_d(jr.div(jr.to_d(jr.call(jr.get_field(this, "util"), "SceneWindowHeight_0", [])), jr.JDouble(2.0))))
                    jr.set(l_mouse_layer_y, jr.call(this, "cameraLayer_1", [l_arg]))
                    jr.ret(jr.as_d(jr.add(jr.add(jr.to_d(jr.call(jr.get_field(this, "state"), "projectedOrigin_2", [jr.get(l_mouse_layer_y), jr.JBool(False)])), jr.get(l_center_y)), jr.div(jr.sub(jr.to_d(jr.call(jr.get_field(this, "util"), "MouseY_0", [])), jr.get(l_center_y)), jr.call(jr.get_field(this, "state"), "cameraZoom_1", [jr.get(l_mouse_layer_y)])))))
                Nil
            }),
            #(False, [jr.JStr("min")], fn() {
                Nil
            }),
            #(False, [jr.JStr("max")], fn() {
                    jr.set(l_divider, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_lhs, jr.as_d(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_divider)])])))
                    jr.set(l_rhs, jr.as_d(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_divider), jr.JInt(1))])])))
                    jr.ret(jr.as_d(case jr.truth(jr.call(jr.JStr("min"), "equals_1", [l_function])) { True -> jr.call_static("Math", "min_2", [jr.get(l_lhs), jr.get(l_rhs)]) False -> jr.call_static("Math", "max_2", [jr.get(l_lhs), jr.get(l_rhs)]) }))
                Nil
            }),
            #(False, [jr.JStr("lerp")], fn() {
                    jr.set(l_weight, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_boundary, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_weight)]), jr.JStr(",")])))
                    jr.set(l_from, jr.as_d(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_boundary)])])))
                    jr.ret(jr.as_d(jr.add(jr.get(l_from), jr.mul(jr.sub(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.add(jr.get(l_boundary), jr.JInt(1)), jr.get(l_weight)])]), jr.get(l_from)), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_weight), jr.JInt(1))])])))))
                Nil
            }),
            #(False, [jr.JStr("clamp")], fn() {
                    jr.set(l_last, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_first, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_last)]), jr.JStr(",")])))
                    jr.ret(jr.as_d(jr.call_static("Math", "max_2", [jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.add(jr.get(l_first), jr.JInt(1)), jr.get(l_last)])]), jr.call_static("Math", "min_2", [jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_last), jr.JInt(1))])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_first)])])])])))
                Nil
            }),
            #(False, [jr.JStr("PinchGesture::CurrentCenterX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PinchGesture::this.gdUtil.CurrentCenterX")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "pinchCenter_2", [jr.JBool(True), jr.call(this, "text_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("PinchGesture::CurrentCenterY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PinchGesture::this.gdUtil.CurrentCenterY")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "pinchCenter_2", [jr.JBool(False), jr.call(this, "text_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("StartedTouchOrMouseCount")], fn() {
                Nil
            }),
            #(False, [jr.JStr("StartedTouchCount")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "startedTouches_0", []))))
                Nil
            }),
            #(False, [jr.JStr("StartedTouchOrMouseId")], fn() {
                Nil
            }),
            #(False, [jr.JStr("StartedTouchId")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "startedId_1", [jr.to_i(jr.call(this, "number_1", [l_arg]))]))))
                Nil
            }),
            #(False, [jr.JStr("TouchX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("TouchY")], fn() {
                    jr.set(l_id_expression, l_arg)
                    jr.set(l_touch_separator, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.get(l_id_expression), jr.JStr(",")])))
                    jr.while_simple(fn() { jr.ge(jr.get(l_touch_separator), jr.JInt(0)) }, fn() {
                        jr.set(l_id_expression, jr.call(jr.get(l_id_expression), "substring_2", [jr.JInt(0), jr.get(l_touch_separator)]))
                        jr.set(l_touch_separator, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.get(l_id_expression), jr.JStr(",")])))
                        Nil
                    })
                    jr.set(l_touch_id, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.get(l_id_expression)]))))
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "touchCoordinate_2", [jr.get(l_touch_id), jr.call(jr.JStr("TouchX"), "equals_1", [l_function])]))))
                Nil
            }),
            #(False, [jr.JStr("ToNumber")], fn() {
                    jr.try_catch(fn() {
                        jr.ret(jr.as_d(jr.call_static("Double", "parseDouble_1", [jr.call(this, "text_1", [l_arg])])))
                        Nil
                    }, [#(["NumberFormatException"], fn(l_invalid) { {
                        jr.ret(jr.as_d(jr.JDouble(0.0)))
                        Nil
                    } })], fn() { Nil })
                Nil
            }),
            #(False, [jr.JStr("sqrt")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "sqrt_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("mod")], fn() {
                    jr.set(l_modulo_comma, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_divisor, jr.as_d(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_modulo_comma), jr.JInt(1))])])))
                    jr.ret(jr.as_d(case jr.truth(jr.eq(jr.get(l_divisor), jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.rem(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_modulo_comma)])]), jr.get(l_divisor)) }))
                Nil
            }),
            #(False, [jr.JStr("pow")], fn() {
                    jr.set(l_power_comma, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.ret(jr.as_d(jr.call_static("Math", "pow_2", [jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_power_comma)])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_power_comma), jr.JInt(1))])])])))
                Nil
            }),
            #(False, [jr.JStr("floor")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "floor_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("ReadPixels::this.gdUtil.ReadPixelRed")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ReadPixels::this.gdUtil.ReadPixelGreen")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ReadPixels::this.gdUtil.ReadPixelBlue")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ReadPixels::this.gdUtil.ReadPixelAlpha")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ReadPixels::ReadPixelRed")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ReadPixels::ReadPixelGreen")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ReadPixels::ReadPixelBlue")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ReadPixels::ReadPixelAlpha")], fn() {
                    jr.set(l_pixel_comma, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_px, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_pixel_comma)])]))))
                    jr.set(l_py, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_pixel_comma), jr.JInt(1))])]))))
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "channel_3", [l_function, jr.get(l_px), jr.get(l_py)])))
                Nil
            }),
            #(False, [jr.JStr("roundTo")], fn() {
                    jr.set(l_round_separator, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_precision, jr.as_d(jr.call_static("Math", "pow_2", [jr.JInt(10), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_round_separator), jr.JInt(1))])])])))
                    jr.ret(jr.as_d(jr.div(jr.call_static("Math", "floor_1", [jr.add(jr.mul(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_round_separator)])]), jr.get(l_precision)), jr.JDouble(0.5))]), jr.get(l_precision))))
                Nil
            }),
            #(False, [jr.JStr("round")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "floor_1", [jr.add(jr.call(this, "number_1", [l_arg]), jr.JDouble(0.5))])))
                Nil
            }),
            #(False, [jr.JStr("ceil")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "ceil_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")], fn() {
                    jr.ret(jr.as_d(jr.call(this, "groupCenter_2", [l_arg, jr.call(l_function, "endsWith_1", [jr.JStr("X")])])))
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::Value")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::this.gdUtil.Value")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::SuiteId")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::this.gdUtil.SuiteId")], fn() {
                    jr.ret(jr.as_d(jr.call_static("GDInstructionOperands", "cardNumber_2", [jr.call(this, "number_1", [l_arg]), jr.call(jr.call(l_function, "substring_1", [jr.add(jr.call(l_function, "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))]), "replace_2", [jr.JStr("this.gdUtil."), jr.JStr("")])])))
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::Count")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::this.gdUtil.Count")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.mul(jr.get_static("GDInstructionOperands", "RANKS_PER_SUIT"), jr.get_static("GDInstructionOperands", "SUITS")))))
                Nil
            }),
            #(False, [jr.JStr("RectangleMovement::DistanceToClosestEdge")], fn() {
                Nil
            }),
            #(False, [jr.JStr("RectangleMovement::this.gdUtil.DistanceToClosestEdge")], fn() {
                    {
                        let l_edge_separator = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                        case jr.truth(jr.lt(l_edge_separator, jr.JInt(0))) {
                            True -> {
                            jr.ret(jr.as_d(jr.JDouble(0.0)))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.call(this, "rectangleObjects_1", [jr.call(jr.call(l_arg, "substring_2", [jr.JInt(0), l_edge_separator]), "trim_0", [])])
                        case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                            True -> {
                            jr.ret(jr.as_d(jr.JDouble(0.0)))
                            Nil
                        }
                            False -> Nil
                        }
                        let l_center = jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")])
                        jr.call(this, "rectangleObjects_1", [jr.call(jr.call(l_arg, "substring_1", [jr.add(l_edge_separator, jr.JInt(1))]), "trim_0", [])])
                        case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                            True -> {
                            jr.ret(jr.as_d(jr.JDouble(0.0)))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.ret(jr.as_d(jr.call_static("GDInstructionOperands", "distanceToClosestEdge_2", [l_center, jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")])])))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::MaxValue")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PlayingCard::this.gdUtil.MaxValue")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.sub(jr.get_static("GDInstructionOperands", "RANKS_PER_SUIT"), jr.JInt(1)))))
                Nil
            }),
            #(False, [jr.JStr("CurvedMovement::PathEndX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CurvedMovement::PathEndY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CurvedMovement::this.gdUtil.PathEndX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CurvedMovement::this.gdUtil.PathEndY")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "curves"), "endpoint_2", [jr.call(this, "text_1", [l_arg]), jr.call(l_function, "endsWith_1", [jr.JStr("X")])])))
                Nil
            }),
            #(False, [jr.JStr("XFromAngleAndDistance")], fn() {
                Nil
            }),
            #(False, [jr.JStr("YFromAngleAndDistance")], fn() {
                    {
                        let l_split_at = jr.cell(jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                        case jr.truth(jr.lt(jr.get(l_split_at), jr.JInt(0))) {
                            True -> {
                            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Expected angle and distance")]))
                            Nil
                        }
                            False -> Nil
                        }
                        let l_radians = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_split_at)])])]))
                        let l_distance = jr.as_d(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_split_at), jr.JInt(1))])]))
                        jr.ret(jr.as_d(jr.mul(l_distance, case jr.truth(jr.call(l_function, "startsWith_1", [jr.JStr("X")])) { True -> jr.call_static("Math", "cos_1", [l_radians]) False -> jr.call_static("Math", "sin_1", [l_radians]) })))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("Choose::RandomNumber")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Choose::this.gdUtil.RandomNumber")], fn() {
                    jr.ret(jr.as_d(jr.call_static("GDInstructionOperands", "parseChoice_1", [jr.call(this, "choose_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("RandomWithStep")], fn() {
                    jr.set(l_step_separator, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.set(l_limit_separator, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_step_separator)]), jr.JStr(",")])))
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "util"), "RandomWithStep_3", [jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_limit_separator)])])), jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.add(jr.get(l_limit_separator), jr.JInt(1)), jr.get(l_step_separator)])])), jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_step_separator), jr.JInt(1))])]))])))
                Nil
            }),
            #(False, [jr.JStr("Noise::Seed")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Noise::this.gdUtil.Seed")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get_field(this, "state"), "noise"), "seed_0", []))))
                Nil
            }),
            #(False, [jr.JStr("Noise::Simplex2")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Noise::this.gdUtil.Simplex2")], fn() {
                    {
                        let l_noise_separator = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                        jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "noise2d_3", [jr.JStr(""), jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_noise_separator])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(l_noise_separator, jr.JInt(1))])])])))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("Noise::Noise2d")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Noise::this.gdUtil.Noise2d")], fn() {
                    {
                        let l_noise_second_comma = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                        let l_noise_first_comma = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_noise_second_comma]), jr.JStr(",")]))
                        let l_generator = jr.call(this, "text_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_noise_first_comma])])
                        jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "noise2d_3", [l_generator, jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.add(l_noise_first_comma, jr.JInt(1)), l_noise_second_comma])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(l_noise_second_comma, jr.JInt(1))])])])))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("ExtendedMath::Map")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ExtendedMath::this.gdUtil.Map")], fn() {
                    {
                        let l_numbers = jr.new_array("D", 1, [jr.JInt(5)])
                        let l_end = jr.cell(jr.as_i(jr.call(l_arg, "length_0", [])))
                        {
                            let l_index = jr.cell(jr.as_i(jr.JInt(4)))
                            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                            let l_start = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_end)]), jr.JStr(",")]))
                            jr.aset(l_numbers, jr.get(l_index), jr.as_d(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.add(l_start, jr.JInt(1)), jr.get(l_end)])])))
                            jr.set(l_end, jr.as_i(l_start))
                            Nil
                        })
                            Nil
                        }
                        case jr.truth(jr.eq(jr.aget(l_numbers, jr.JInt(2)), jr.aget(l_numbers, jr.JInt(1)))) {
                            True -> {
                            jr.ret(jr.as_d(jr.aget(l_numbers, jr.JInt(3))))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.ret(jr.as_d(jr.add(jr.aget(l_numbers, jr.JInt(3)), jr.div(jr.mul(jr.sub(jr.aget(l_numbers, jr.JInt(0)), jr.aget(l_numbers, jr.JInt(1))), jr.sub(jr.aget(l_numbers, jr.JInt(4)), jr.aget(l_numbers, jr.JInt(3)))), jr.sub(jr.aget(l_numbers, jr.JInt(2)), jr.aget(l_numbers, jr.JInt(1)))))))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("RandomFloat")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "util"), "RandomFloat_1", [jr.call(this, "number_1", [l_arg])]))))
                Nil
            }),
            #(False, [jr.JStr("RandomFloatInRange")], fn() {
                    jr.set(l_float_comma, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "util"), "RandomFloatInRange_2", [jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_float_comma)])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_float_comma), jr.JInt(1))])])]))))
                Nil
            }),
            #(False, [jr.JStr("RandomInRange")], fn() {
                    jr.set(l_comma, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "util"), "RandomInRange_2", [jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_comma)])])), jr.to_i(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_comma), jr.JInt(1))])]))]))))
                Nil
            }),
            #(False, [jr.JStr("Random")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "util"), "Random_1", [jr.to_i(jr.call(this, "number_1", [l_arg]))])))
                Nil
            }),
            #(False, [jr.JStr("DialogueTree::OptionsCount")], fn() {
                Nil
            }),
            #(False, [jr.JStr("DialogueTree::this.gdUtil.OptionsCount")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get_field(this, "state"), "dialogue"), "optionCount_0", []))))
                Nil
            }),
            #(False, [jr.JStr("AngleDifference")], fn() {
                    jr.set(l_angle_separator, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    jr.ret(jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_angle_separator)])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_angle_separator), jr.JInt(1))])])), jr.JDouble(360.0)])))
                Nil
            }),
            #(False, [jr.JStr("exp")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "exp_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("abs")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "abs_1", [jr.call(this, "number_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::MovementX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::this.gdUtil.MovementX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::MovementY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::this.gdUtil.MovementY")], fn() {
                    jr.call(jr.get_field(jr.get_field(this, "state"), "relativePointer"), "hover_2", [jr.call(jr.get_field(this, "util"), "MouseX_0", []), jr.call(jr.get_field(this, "util"), "MouseY_0", [])])
                    jr.ret(jr.as_d(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("MovementX")])) { True -> jr.get_field(jr.get_field(jr.get_field(this, "state"), "relativePointer"), "dx") False -> jr.get_field(jr.get_field(jr.get_field(this, "state"), "relativePointer"), "dy") }))
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::TouchSpeedFactor")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::this.gdUtil.TouchSpeedFactor")], fn() {
                    jr.ret(jr.as_d(jr.get_field(jr.get_field(jr.get_field(this, "state"), "relativePointer"), "touchSpeed")))
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::TouchX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::this.gdUtil.TouchX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::TouchY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MousePointerLock::this.gdUtil.TouchY")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "touchCoordinate_2", [jr.to_i(jr.call(this, "number_1", [l_arg])), jr.call(l_function, "endsWith_1", [jr.JStr("TouchX")])]))))
                Nil
            }),
            #(False, [jr.JStr("WithThreeJS::this.gdUtil.CameraAngle")], fn() {
                    jr.set(l_axis, jr.call(this, "text_1", [l_arg]))
                    case jr.truth(jr.call(jr.JStr("X"), "equals_1", [jr.get(l_axis)])) {
                        True -> {
                        jr.ret(jr.as_d(jr.neg(jr.call_static("Math", "IEEEremainder_2", [jr.get_field(jr.get_field(this, "state"), "cameraPitch"), jr.JInt(360)]))))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(jr.JStr("Y"), "equals_1", [jr.get(l_axis)])) {
                        True -> {
                        jr.ret(jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.get_field(jr.get_field(this, "state"), "cameraYaw"), jr.JInt(360)])))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.throw(jr.new("UnsupportedOperationException", [jr.concat(jr.JStr("Camera axis "), jr.get(l_axis))]))
                Nil
            }),
            #(False, [jr.JStr("TimerElapsedTime")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "timerSeconds_1", [jr.call(this, "text_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("Raycaster3D::IntersectionX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Raycaster3D::this.gdUtil.IntersectionX")], fn() {
                    jr.ret(jr.as_d(jr.get_field(jr.get_field(this, "state"), "intersectionX")))
                Nil
            }),
            #(False, [jr.JStr("Raycaster3D::IntersectionY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Raycaster3D::this.gdUtil.IntersectionY")], fn() {
                    jr.ret(jr.as_d(jr.get_field(jr.get_field(this, "state"), "intersectionY")))
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::Hue")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::this.gdUtil.Hue")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.new("GDRecolorizer$Hsl", [jr.call_static("GDInstruction", "tintColor_1", [jr.call(this, "text_1", [l_arg])])]), "hue"), jr.JDouble(360.0))))
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::Saturation")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::this.gdUtil.Saturation")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.new("GDRecolorizer$Hsl", [jr.call_static("GDInstruction", "tintColor_1", [jr.call(this, "text_1", [l_arg])])]), "saturation"), jr.JDouble(100.0))))
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::Lightness")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ColorConversion::this.gdUtil.Lightness")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.new("GDRecolorizer$Hsl", [jr.call_static("GDInstruction", "tintColor_1", [jr.call(this, "text_1", [l_arg])])]), "lightness"), jr.JDouble(100.0))))
                Nil
            }),
            #(False, [jr.JStr("LinkTools::CostSum")], fn() {
                Nil
            }),
            #(False, [jr.JStr("LinkTools::this.gdUtil.CostSum")], fn() {
                    jr.call(this, "collect_2", [jr.call(l_arg, "trim_0", []), jr.get_field(this, "other")])
                    case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                        True -> {
                        jr.ret(jr.as_d(jr.JDouble(0.0)))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject"), jr.get_static("GDLinkedGrid", "DISTANCE")])))
                Nil
            }),
            #(False, [jr.JStr("FPS::FPS")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FPS::PreciseFPS")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "frameRate_0", [])))
                Nil
            }),
            #(False, [jr.JStr("TimeDelta")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "util"), "TimeDelta_0", [])))
                Nil
            }),
            #(False, [jr.JStr("SoundChannelVolume")], fn() {
                Nil
            }),
            #(False, [jr.JStr("MusicChannelVolume")], fn() {
                    {
                        let l_volume_channel = jr.call(case jr.truth(jr.call(jr.JStr("SoundChannelVolume"), "equals_1", [l_function])) { True -> jr.get_field(jr.get_field(this, "game"), "soundChannels") False -> jr.get_field(jr.get_field(this, "game"), "musicChannels") }, "get_1", [jr.to_i(jr.call(this, "number_1", [l_arg]))])
                        jr.ret(jr.as_d(case jr.truth(jr.eq(l_volume_channel, jr.JNull)) { True -> jr.JInt(0) False -> jr.add(jr.to_d(jr.get_field(l_volume_channel, "volume")), jr.get_field(l_volume_channel, "volumeFraction")) }))
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("MusicChannelPlayingOffset")], fn() {
                    jr.set(l_music, jr.call(jr.get_field(jr.get_field(this, "game"), "musicChannels"), "get_1", [jr.to_i(jr.call(this, "number_1", [l_arg]))]))
                    jr.ret(jr.as_d(case jr.truth(jr.eq(jr.get(l_music), jr.JNull)) { True -> jr.JInt(0) False -> jr.div(jr.call(jr.get_field(jr.get(l_music), "player"), "getMediaTime_0", []), jr.JDouble(1000000.0)) }))
                Nil
            }),
            #(False, [jr.JStr("TimeFromStart")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.to_d(jr.call(jr.get_field(this, "state"), "sceneTime_0", [])), jr.JDouble(0.001))))
                Nil
            }),
            #(False, [jr.JStr("TimeScale")], fn() {
                    jr.ret(jr.as_d(jr.get_field(jr.get_field(this, "state"), "timeScale")))
                Nil
            }),
            #(False, [jr.JStr("LayerTimeScale")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "layerTimeScale"), "getOrDefault_2", [jr.call(this, "text_1", [l_arg]), jr.JDouble(1.0)])))
                Nil
            }),
            #(False, [jr.JStr("Time")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "util"), "Time_1", [jr.call(this, "text_1", [l_arg])]))))
                Nil
            }),
            #(False, [jr.JStr("CameraZoom")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "cameraZoom_1", [jr.call(this, "cameraLayer_1", [l_arg])])))
                Nil
            }),
            #(False, [jr.JStr("CameraX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CameraCenterX")], fn() {
                    jr.ret(jr.as_d(jr.add(jr.to_d(jr.call(jr.get_field(this, "state"), "cameraLeft_1", [jr.call(this, "cameraLayer_1", [l_arg])])), jr.div(jr.to_d(jr.call(jr.get_field(this, "util"), "SceneWindowWidth_0", [])), jr.JDouble(2.0)))))
                Nil
            }),
            #(False, [jr.JStr("CameraY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CameraCenterY")], fn() {
                    jr.ret(jr.as_d(jr.add(jr.to_d(jr.call(jr.get_field(this, "state"), "cameraTop_1", [jr.call(this, "cameraLayer_1", [l_arg])])), jr.div(jr.to_d(jr.call(jr.get_field(this, "util"), "SceneWindowHeight_0", [])), jr.JDouble(2.0)))))
                Nil
            }),
            #(False, [jr.JStr("CameraRotation")], fn() {
                Nil
            }),
            #(False, [jr.JStr("VueRotation")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CameraAngle")], fn() {
                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "cameraAngles"), "getOrDefault_2", [jr.call(this, "cameraLayer_1", [l_arg]), jr.JDouble(0.0)])))
                Nil
            }),
            #(False, [jr.JStr("CameraBorderLeft")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "cameraLeft_1", [jr.call(this, "cameraLayer_1", [l_arg])]))))
                Nil
            }),
            #(False, [jr.JStr("CameraBorderTop")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "cameraTop_1", [jr.call(this, "cameraLayer_1", [l_arg])]))))
                Nil
            }),
            #(False, [jr.JStr("CameraBorderRight")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.add(jr.call(jr.get_field(this, "state"), "cameraLeft_1", [jr.call(this, "cameraLayer_1", [l_arg])]), jr.call(jr.get_field(this, "util"), "SceneWindowWidth_0", [])))))
                Nil
            }),
            #(False, [jr.JStr("CameraBorderBottom")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.add(jr.call(jr.get_field(this, "state"), "cameraTop_1", [jr.call(this, "cameraLayer_1", [l_arg])]), jr.call(jr.get_field(this, "util"), "SceneWindowHeight_0", [])))))
                Nil
            }),
            #(False, [jr.JStr("ArrayTools::IndexOf")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ArrayTools::this.gdUtil.IndexOf")], fn() {
                    jr.set(l_split_at, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    case jr.truth(jr.lt(jr.get(l_split_at), jr.JInt(0))) {
                        True -> {
                        jr.ret(jr.as_d(jr.to_d(jr.JInt(-1))))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_source_name, jr.call_static("GDInstructionOperands", "path_1", [jr.call(jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_split_at)]), "trim_0", [])]))
                    jr.set(l_items, jr.call(jr.get_field(this, "variables"), "get_2", [jr.call(this, "scope_1", [jr.get(l_source_name)]), jr.get(l_source_name)]))
                    case jr.truth(jr.not(jr.call(jr.call(jr.get(l_items), "getClass_0", []), "isArray_0", []))) {
                        True -> {
                        jr.ret(jr.as_d(jr.to_d(jr.JInt(-1))))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_sought, jr.as_d(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_split_at), jr.JInt(1))])])))
                    {
                        let l_at = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_at), jr.call_static("Array", "getLength_1", [jr.get(l_items)])) }, fn() { jr.incr(fn() { jr.get(l_at) }, fn(jv) { jr.set(l_at, jv) }, 1, True) Nil }, fn() {
                        let l_item = jr.call_static("Array", "get_2", [jr.get(l_items), jr.get(l_at)])
                        case jr.truth(case jr.truth(jr.instance_of(l_item, "Number")) { True -> jr.eq(jr.call(l_item, "doubleValue_0", []), jr.get(l_sought)) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.get(l_at))))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    })
                        Nil
                    }
                    jr.ret(jr.as_d(jr.to_d(jr.JInt(-1))))
                Nil
            }),
            #(False, [jr.JStr("Inventory::Count")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Inventories::ItemCount")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Inventories::this.gdUtil.ItemCount")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Inventories::ItemCapacity")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Inventories::this.gdUtil.ItemCapacity")], fn() {
                    jr.set(l_separator, jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")])))
                    case jr.truth(jr.lt(jr.get(l_separator), jr.JInt(0))) {
                        True -> {
                        jr.ret(jr.as_d(jr.JDouble(0.0)))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_inventory_name, jr.call(this, "text_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), jr.get(l_separator)])]))
                    jr.set(l_item_name, jr.call(this, "text_1", [jr.call(l_arg, "substring_1", [jr.add(jr.get(l_separator), jr.JInt(1))])]))
                    case jr.truth(jr.call(jr.get(l_item_name), "isEmpty_0", [])) {
                        True -> {
                        jr.ret(jr.as_d(jr.JDouble(0.0)))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(this, "scene"), jr.concat(jr.concat(jr.concat(jr.concat(jr.JStr("Inventories."), jr.get(l_inventory_name)), jr.JStr(".")), jr.get(l_item_name)), case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("ItemCapacity")])) { True -> jr.JStr(".Capacity") False -> jr.JStr(".Count") })])))
                Nil
            }),
            #(False, [jr.JStr("SceneInstancesCount")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(this, "countInstances_2", [jr.call_static("GDInstructionOperands", "path_1", [l_arg]), jr.JBool(False)]))))
                Nil
            }),
            #(False, [jr.JStr("PickedInstancesCount")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(this, "countInstances_2", [jr.call_static("GDInstructionOperands", "path_1", [l_arg]), jr.JBool(True)]))))
                Nil
            }),
            #(False, [jr.JStr("VariableChildCount")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "variables"), "count_2", [jr.call(this, "scope_1", [l_arg]), case jr.truth(jr.call(l_arg, "contains_1", [jr.JStr("][")])) { True -> jr.call(this, "structurePath_1", [l_arg]) False -> jr.call_static("GDInstructionOperands", "path_1", [l_arg]) }]))))
                Nil
            }),
            #(False, [jr.JStr("GlobalVariableChildCount")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "variables"), "count_2", [jr.get_field(this, "game"), jr.call_static("GDInstructionOperands", "path_1", [l_arg])]))))
                Nil
            }),
            #(True, [], fn() {
                    jr.set(l_dot, jr.as_i(jr.call(l_function, "indexOf_1", [jr.JChar(46)])))
                    case jr.truth(jr.gt(jr.get(l_dot), jr.JInt(0))) {
                        True -> {
                        let l_name = jr.call(l_function, "substring_2", [jr.JInt(0), jr.get(l_dot)])
                        let l_method = jr.call(l_function, "substring_1", [jr.add(jr.get(l_dot), jr.JInt(1))])
                        let l_layer = jr.cell(jr.JNull)
                        case jr.truth(case jr.truth(jr.lt(jr.get_field(this, "selected"), jr.call(jr.get_field(this, "selection"), "size_0", []))) { True -> jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(jr.call(jr.get_field(this, "selection"), "get_1", [jr.get_field(this, "selected")]), "gdObject"), "name")]) False -> jr.JBool(False) }) {
                            True -> {
                            jr.set(l_layer, jr.call(jr.get_field(this, "selection"), "get_1", [jr.get_field(this, "selected")]))
                            Nil
                        }
                            False -> {
                            jr.call(this, "collect_2", [l_name, jr.get_field(this, "other")])
                            case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                                True -> {
                                jr.ret(jr.as_d(jr.JDouble(0.0)))
                                Nil
                            }
                                False -> Nil
                            }
                            jr.set(l_layer, jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]))
                            Nil
                        }
                        }
                        let l_behavior_separator = jr.as_i(jr.call(l_method, "indexOf_1", [jr.JStr("::")]))
                        case jr.truth(jr.ne(jr.get_field(jr.get(l_layer), "dialogueBox"), jr.get_static("GDDialogueBox", "EMPTY"))) {
                            True -> {
                            case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("LineCount")])) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "dialogueBox"), "lineCount_0", []))))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("CurrentLineIndex")])) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "dialogueBox"), "lineIndex_0", []))))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.ne(jr.get_field(jr.get(l_layer), "weaponHud"), jr.get_static("GDWeaponHud", "EMPTY"))) { True -> jr.call(l_method, "equals_1", [jr.JStr("ActiveSlot")]) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get(l_layer), "weaponHud"), "selected_0", [])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("FireBullet::")])) {
                            True -> {
                            let l_stat = jr.call_static("GDInstructionOperands", "term_1", [jr.call(l_method, "substring_1", [jr.call(jr.JStr("FireBullet::"), "length_0", [])])])
                            case jr.truth(jr.call(l_stat, "equals_1", [jr.JStr("ReloadTimeLeft")])) {
                                True -> {
                                jr.ret(jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.call(this, "numericVariable_2", [jr.get_field(jr.get(l_layer), "gdObject"), jr.JStr("__behavior.FireBullet.ReloadDuration")]), jr.call(jr.get_field(this, "state"), "readObjectTimer_2", [jr.get(l_layer), jr.JStr("__FireBullet.ReloadingTimer")]))])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_stat, "equals_1", [jr.JStr("ShotsPerReload")])) { True -> jr.JBool(True) False -> jr.call(l_stat, "equals_1", [jr.JStr("ShotsBeforeNextReload")]) }) { True -> jr.JBool(True) False -> jr.call(l_stat, "equals_1", [jr.JStr("AmmoQuantity")]) }) { True -> jr.JBool(True) False -> jr.call(l_stat, "equals_1", [jr.JStr("ReloadDuration")]) }) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(jr.get(l_layer), "gdObject"), jr.concat(jr.JStr("__behavior.FireBullet."), l_stat)])))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.ne(jr.get_field(jr.get(l_layer), "upgradePicker"), jr.get_static("GDUpgradePicker", "EMPTY"))) {
                            True -> {
                            case jr.truth(case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("RerollCount")])) { True -> jr.JBool(True) False -> jr.call(l_method, "equals_1", [jr.JStr("this.gdUtil.RerollCount")]) }) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.get_field(jr.get_field(jr.get(l_layer), "upgradePicker"), "rerolls"))))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("CardCount")])) { True -> jr.JBool(True) False -> jr.call(l_method, "equals_1", [jr.JStr("this.gdUtil.CardCount")]) }) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "upgradePicker"), "count_0", []))))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("PlayingCard::")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(this, "behaviorValue_3", [jr.get(l_layer), l_function, l_arg])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(case jr.truth(jr.gt(l_behavior_separator, jr.JInt(0))) { True -> jr.call(l_method, "endsWith_1", [jr.JStr("Id")]) False -> jr.JBool(False) }) { True -> jr.call(l_arg, "isEmpty_0", []) False -> jr.JBool(False) }) {
                            True -> {
                            let l_behavior = jr.call(l_method, "substring_2", [jr.JInt(0), jr.add(l_behavior_separator, jr.JInt(2))])
                            let l_property = jr.call_static("GDInstructionOperands", "term_1", [jr.call(l_method, "substring_1", [jr.add(l_behavior_separator, jr.JInt(2))])])
                            jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(jr.get(l_layer), "gdObject"), jr.concat(l_behavior, l_property)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("TweenBehavior::Progress")])) { True -> jr.JBool(True) False -> jr.call(l_method, "equals_1", [jr.JStr("TweenBehavior::this.gdUtil.Progress")]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "tweens"), "progress_3", [jr.get(l_layer), jr.call(this, "text_1", [l_arg]), jr.call(jr.get_field(this, "state"), "sceneTime_0", [])])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("JoystickAngle"), "equals_1", [l_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("JoystickForce"), "equals_1", [l_method]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("StickAngle"), "equals_1", [l_method]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "joystick_2", [jr.get(l_layer), jr.not(jr.call(jr.JStr("JoystickForce"), "equals_1", [l_method]))])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(jr.JStr("StickForce"), "equals_1", [l_method])) { True -> jr.instance_of(jr.get_field(jr.get(l_layer), "gdObject"), "SoftJoystickInterface") False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "joystick_2", [jr.get(l_layer), jr.JBool(False)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("PlatformerObject::MaxSpeed")])) { True -> jr.JBool(True) False -> jr.call(l_method, "equals_1", [jr.JStr("PlatformerObject::this.gdUtil.MaxSpeed")]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "maximumSpeed_1", [jr.get(l_layer)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("PlatformerObject::")])) {
                            True -> {
                            let l_setting = jr.call(jr.call(l_method, "substring_1", [jr.add(l_behavior_separator, jr.JInt(2))]), "replace_2", [jr.JStr("this.gdUtil."), jr.JStr("")])
                            {
                            jr.switch(l_setting, [
                            #(False, [jr.JStr("Gravity")], fn() {
                                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "gravity_1", [jr.get(l_layer)])))
                                Nil
                            }),
                            #(False, [jr.JStr("MaxFallingSpeed")], fn() {
                                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "maxFall_1", [jr.get(l_layer)])))
                                Nil
                            }),
                            #(False, [jr.JStr("JumpSustainTime")], fn() {
                                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "sustain_1", [jr.get(l_layer)])))
                                Nil
                            }),
                            #(False, [jr.JStr("JumpSpeed")], fn() {
                                    jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "jumpSpeed_1", [jr.get(l_layer)])))
                                Nil
                            })])
                            Nil
                            }
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("PlatformerEvaluator::")])) {
                            True -> {
                            let l_measurement = jr.call(jr.call(l_method, "substring_1", [jr.add(l_behavior_separator, jr.JInt(2))]), "replace_2", [jr.JStr("this.gdUtil."), jr.JStr("")])
                            let l_jump_separator = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                            case jr.truth(case jr.truth(jr.call(l_measurement, "equals_1", [jr.JStr("JumpPeakY")])) { True -> jr.JBool(True) False -> jr.call(l_measurement, "equals_1", [jr.JStr("JumpPeakTime")]) }) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "evaluateJump_4", [jr.get(l_layer), l_measurement, jr.JInt(0), jr.call(this, "number_1", [l_arg])])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(case jr.truth(jr.ge(l_jump_separator, jr.JInt(0))) { True -> case jr.truth(case jr.truth(jr.call(l_measurement, "equals_1", [jr.JStr("JumpY")])) { True -> jr.JBool(True) False -> jr.call(l_measurement, "equals_1", [jr.JStr("JumpUpTime")]) }) { True -> jr.JBool(True) False -> jr.call(l_measurement, "equals_1", [jr.JStr("JumpDownTime")]) } False -> jr.JBool(False) }) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "evaluateJump_4", [jr.get(l_layer), l_measurement, jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_jump_separator])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(l_jump_separator, jr.JInt(1))])])])))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "endsWith_1", [jr.JStr("::CurrentSpeed")])) { True -> jr.JBool(True) False -> jr.call(l_method, "endsWith_1", [jr.JStr("::this.gdUtil.CurrentSpeed")]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "horizontalSpeed_1", [jr.get(l_layer)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("Physics2::")])) { True -> jr.JBool(True) False -> jr.call(l_method, "startsWith_1", [jr.JStr("Physics2Behavior::")]) }) {
                            True -> {
                            let l_property = jr.call(jr.call(l_method, "substring_1", [jr.add(jr.call(l_method, "indexOf_1", [jr.JStr("::")]), jr.JInt(2))]), "replace_2", [jr.JStr("this.gdUtil."), jr.JStr("")])
                            case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("TimeScale")])) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "timeScale_0", [])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(case jr.truth(jr.call(l_property, "contains_1", [jr.JStr("Joint")])) { True -> jr.not(jr.call(l_property, "equals_1", [jr.JStr("JointReactionForce")])) False -> jr.JBool(False) }) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "jointValue_2", [l_property, jr.to_i(jr.call(this, "number_1", [l_arg]))])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("Mass")])) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "mass_1", [jr.get(l_layer)])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MassCenterX")])) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "massCenter_2", [jr.get(l_layer), jr.JBool(True)])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MassCenterY")])) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "massCenter_2", [jr.get(l_layer), jr.JBool(False)])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("LinearVelocityAngle")])) {
                                True -> {
                                case jr.truth(jr.not(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "ready_0", []))) {
                                    True -> {
                                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                                    Nil
                                }
                                    False -> Nil
                                }
                                jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "velocity_2", [jr.get(l_layer), jr.JBool(False)]), jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "velocity_2", [jr.get(l_layer), jr.JBool(True)])])])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("LinearVelocity")])) { True -> jr.JBool(True) False -> jr.call(l_property, "equals_1", [jr.JStr("LinearVelocityLength")]) }) {
                                True -> {
                                case jr.truth(jr.not(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "ready_0", []))) {
                                    True -> {
                                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                                    Nil
                                }
                                    False -> Nil
                                }
                                jr.ret(jr.as_d(jr.call_static("Math", "hypot_2", [jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "velocity_2", [jr.get(l_layer), jr.JBool(True)]), jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "velocity_2", [jr.get(l_layer), jr.JBool(False)])])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("LinearVelocityX")])) { True -> jr.JBool(True) False -> jr.call(l_property, "equals_1", [jr.JStr("LinearVelocityY")]) }) {
                                True -> {
                                case jr.truth(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "ready_0", [])) {
                                    True -> {
                                    jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "velocity_2", [jr.get(l_layer), jr.call(l_property, "endsWith_1", [jr.JStr("X")])])))
                                    Nil
                                }
                                    False -> Nil
                                }
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "endsWith_1", [jr.JStr("::JointReactionForce")])) { True -> jr.JBool(True) False -> jr.call(l_method, "endsWith_1", [jr.JStr("::this.gdUtil.JointReactionForce")]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "reactionForce_1", [jr.to_i(jr.call(this, "number_1", [l_arg]))])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("RectangleMovement::")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get(l_layer), "rectanglePath"), "value_1", [jr.call(jr.call(l_method, "substring_1", [jr.add(jr.call(l_method, "lastIndexOf_1", [jr.JChar(58)]), jr.JInt(1))]), "replace_2", [jr.JStr("this.gdUtil."), jr.JStr("")])])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("SpeedPathMovement::")])) { True -> jr.call(l_method, "endsWith_1", [jr.JStr("MovementAngle")]) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "curves"), "angle_1", [jr.get(l_layer)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("SpeedPathMovement::")])) { True -> jr.call(l_method, "endsWith_1", [jr.JStr("Speed")]) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "curves"), "speed_1", [jr.get(l_layer)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(jr.JStr("TopDownMovement::Angle"), "equals_1", [l_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("TopDownMovement::this.gdUtil.Angle"), "equals_1", [l_method]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "topDown"), "angle_1", [jr.get(l_layer)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("Territory::Completion")])) { True -> jr.JBool(True) False -> jr.call(l_method, "equals_1", [jr.JStr("Territory::this.gdUtil.Completion")]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "completion_0", []))))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "startsWith_1", [jr.JStr("MarchingSquaresBehavior::")])) {
                            True -> {
                            let l_field_method = jr.call_static("GDInstructionOperands", "term_1", [jr.call(l_method, "substring_1", [jr.add(jr.call(l_method, "indexOf_1", [jr.JStr("::")]), jr.JInt(2))])])
                            case jr.truth(jr.call(jr.JStr("CellWidth"), "equals_1", [l_field_method])) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "cellWidth_0", [])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(jr.JStr("CellHeight"), "equals_1", [l_field_method])) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "cellHeight_0", [])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(jr.JStr("ContourThreshold"), "equals_1", [l_field_method])) {
                                True -> {
                                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "threshold_0", [])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(jr.JStr("DimensionX"), "equals_1", [l_field_method])) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "columns_0", []))))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(jr.JStr("DimensionY"), "equals_1", [l_field_method])) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "rows_0", []))))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(case jr.truth(jr.call(jr.JStr("AreaLeft"), "equals_1", [l_field_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("AreaTop"), "equals_1", [l_field_method]) }) {
                                True -> {
                                jr.ret(jr.as_d(jr.JDouble(0.0)))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(jr.JStr("AreaRight"), "equals_1", [l_field_method])) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "width_0", []))))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(jr.JStr("AreaBottom"), "equals_1", [l_field_method])) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "height_0", []))))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("NormalX"), "equals_1", [l_field_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("NormalY"), "equals_1", [l_field_method]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("NormalZ"), "equals_1", [l_field_method]) }) {
                                True -> {
                                let l_normal_separator = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "normal_3", [jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_normal_separator])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(l_normal_separator, jr.JInt(1))])]), jr.sub(jr.call(l_field_method, "charAt_1", [jr.JInt(6)]), jr.JChar(88))])))
                                Nil
                            }
                                False -> Nil
                            }
                            case jr.truth(jr.call(jr.JStr("FieldValue"), "equals_1", [l_field_method])) {
                                True -> {
                                let l_point_comma = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                                jr.ret(jr.as_d(jr.call(jr.get_field(jr.get(l_layer), "field"), "valueAt_2", [jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_point_comma])]), jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(l_point_comma, jr.JInt(1))])])])))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(case jr.truth(jr.call(l_method, "contains_1", [jr.JStr("::")])) { True -> jr.not(jr.call(l_method, "startsWith_1", [jr.JStr("DraggableSliderControl::")])) False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_method, "startsWith_1", [jr.JStr("Physics2::this.gdUtil.LinearVelocity")])) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(this, "behaviorValue_3", [jr.get(l_layer), l_function, l_arg])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("Charges")])) { True -> jr.JBool(True) False -> jr.call(l_method, "equals_1", [jr.JStr("this.gdUtil.Charges")]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "abilities"), "charges_1", [jr.call(this, "text_1", [l_arg])]))))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("ForceLength")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "eventForces"), "speed_1", [jr.get(l_layer)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("ForceX")])) { True -> jr.JBool(True) False -> jr.call(l_method, "equals_1", [jr.JStr("ForceY")]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "eventForces"), "component_3", [jr.get(l_layer), jr.call(l_method, "equals_1", [jr.JStr("ForceX")]), jr.call(jr.get_field(this, "state"), "frameIndex_0", [])])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("ForceAngle")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "eventForces"), "angle_1", [jr.get(l_layer)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("ObjectTimerElapsedTime")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(this, "state"), "readObjectTimer_2", [jr.get(l_layer), jr.call(this, "text_1", [l_arg])])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("AngleToObject")])) {
                            True -> {
                            jr.call(this, "collect_2", [jr.call(l_arg, "trim_0", []), jr.get_field(this, "other")])
                            case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                                True -> {
                                jr.ret(jr.as_d(jr.JDouble(0.0)))
                                Nil
                            }
                                False -> Nil
                            }
                            let l_center = jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject")
                            jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.sub(jr.call(l_center, "CenterY_0", []), jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "CenterY_0", [])), jr.sub(jr.call(l_center, "CenterX_0", []), jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "CenterX_0", []))])])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("AngleToPosition")])) {
                            True -> {
                            let l_angle_separator_for_point = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                            jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.sub(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(l_angle_separator_for_point, jr.JInt(1))])]), jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "CenterY_0", []))), jr.sub(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_angle_separator_for_point])]), jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "CenterX_0", [])))])])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("VariableChildCount")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "variables"), "count_2", [jr.get_field(jr.get(l_layer), "gdObject"), jr.call_static("GDInstructionOperands", "path_1", [l_arg])]))))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("Sprite")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.call(jr.get(l_layer), "getIndexedAnimationInterface_0", []), "getFrame_0", [])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("XOffset")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.get_field(jr.get(l_layer), "textureOffsetX")))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("YOffset")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.get_field(jr.get(l_layer), "textureOffsetY")))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("ClaimedReward")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(jr.get(l_layer), "gdObject"), jr.JStr("ClaimedAmount")])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("ActiveSlot")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(jr.get(l_layer), "gdObject"), jr.JStr("ActiveSlotNum")])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(l_method, "equals_1", [jr.JStr("Variable")])) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.get_field(jr.get(l_layer), "gdObject"), l_arg])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(jr.JStr("Physics2::this.gdUtil.LinearVelocityX"), "equals_1", [l_method])) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.call(jr.get(l_layer), "isMovingX_0", []))))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(jr.JStr("Physics2::this.gdUtil.LinearVelocityY"), "equals_1", [l_method])) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.call(jr.get(l_layer), "isMovingY_0", []))))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(jr.JStr("DistanceToPosition"), "equals_1", [l_method])) {
                            True -> {
                            let l_distance_comma = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_arg, jr.JStr(",")]))
                            jr.ret(jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(jr.call(this, "number_1", [jr.call(l_arg, "substring_2", [jr.JInt(0), l_distance_comma])]), jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "CenterX_0", []))), jr.sub(jr.call(this, "number_1", [jr.call(l_arg, "substring_1", [jr.add(l_distance_comma, jr.JInt(1))])]), jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "CenterY_0", [])))])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(jr.JStr("Distance"), "equals_1", [l_method])) {
                            True -> {
                            jr.call(this, "collect_2", [l_arg, jr.get_field(this, "other")])
                            case jr.truth(jr.call(jr.get_field(this, "other"), "isEmpty_0", [])) {
                                True -> {
                                jr.ret(jr.as_d(jr.JDouble(0.0)))
                                Nil
                            }
                                False -> Nil
                            }
                            let l_target = jr.get_field(jr.call(jr.get_field(this, "other"), "get_1", [jr.JInt(0)]), "gdObject")
                            jr.ret(jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(jr.call(l_target, "CenterX_0", []), jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "CenterX_0", [])), jr.sub(jr.call(l_target, "CenterY_0", []), jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "CenterY_0", []))])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(jr.JStr("ChosenLevel"), "equals_1", [l_method])) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.get_field(jr.get_field(jr.get(l_layer), "selector"), "chosen"))))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(jr.JStr("ItemLevel"), "equals_1", [l_method])) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "shop"), "level_1", [jr.call(this, "text_1", [l_arg])]))))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(jr.JStr("Money"), "equals_1", [l_method])) {
                            True -> {
                            jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_layer), "shop"), "money_1", [jr.call(this, "text_1", [l_arg])]))))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(jr.JStr("Scale::Value"), "equals_1", [l_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("Scale::this.gdUtil.Value"), "equals_1", [l_method]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.get_field(jr.get_field(jr.get(l_layer), "gdObject"), "scaleX")))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(jr.JStr("Value"), "equals_1", [l_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("this.gdUtil.Value"), "equals_1", [l_method]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "panelControls"), "get_1", [jr.get(l_layer)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(jr.JStr("DraggableSliderControl::this.gdUtil.Value"), "equals_1", [l_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("DraggableSliderControl::Value"), "equals_1", [l_method]) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "sliderValues"), "getOrDefault_2", [jr.get(l_layer), jr.JDouble(0.0)])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("PointX"), "equals_1", [l_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("PointY"), "equals_1", [l_method]) }) { True -> jr.call(jr.get_field(this, "state"), "hasPhysics_0", []) False -> jr.JBool(False) }) { True -> jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "hasAnchor_2", [jr.get(l_layer), jr.call_static("GDInstructionOperands", "path_1", [jr.call_static("GDInstructionOperands", "unquote_1", [l_arg])])]) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.as_d(jr.call(jr.call(jr.get_field(this, "state"), "physics_0", []), "anchorValue_3", [jr.get(l_layer), jr.call_static("GDInstructionOperands", "path_1", [jr.call_static("GDInstructionOperands", "unquote_1", [l_arg])]), jr.call(jr.JStr("PointX"), "equals_1", [l_method])])))
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(jr.call(jr.JStr("PointX"), "equals_1", [l_method])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("PointY"), "equals_1", [l_method]) }) {
                            True -> {
                            let l_horizontal = jr.call(jr.JStr("PointX"), "equals_1", [l_method])
                            let l_point = jr.call_static("GDInstructionOperands", "path_1", [jr.call_static("GDInstructionOperands", "unquote_1", [l_arg])])
                            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "state"), "hasOffsetOrigin_2", [jr.get_field(jr.get(l_layer), "gdObject"), l_point])) { True -> jr.not(jr.call(jr.get_field(jr.get_field(this, "state"), "platforms"), "usesLayerBounds_1", [jr.get(l_layer)])) False -> jr.JBool(False) }) {
                                True -> {
                                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(this, "state"), "spriteWorldPoint_3", [jr.get_field(jr.get(l_layer), "gdObject"), l_point, l_horizontal]))))
                                Nil
                            }
                                False -> Nil
                            }
                            let l_coordinate = jr.as_i(jr.call(jr.get_field(this, "state"), "pointOffset_4", [jr.get(l_layer), l_point, case jr.truth(l_horizontal) { True -> jr.JInt(0) False -> jr.JInt(1) }, case jr.truth(l_horizontal) { True -> jr.get_field(this, "pointOffsetX") False -> jr.get_field(this, "pointOffsetY") }]))
                            let l_scale = jr.as_f(case jr.truth(l_horizontal) { True -> jr.get_field(jr.get_field(jr.get(l_layer), "gdObject"), "scaleX") False -> jr.get_field(jr.get_field(jr.get(l_layer), "gdObject"), "scaleY") })
                            let l_offset = jr.as_i(jr.call_static("Math", "round_1", [jr.mul(jr.call_static("Math", "abs_1", [l_scale]), l_coordinate)]))
                            let l_dimension = jr.as_i(case jr.truth(l_horizontal) { True -> jr.get_field(jr.get_field(jr.get(l_layer), "gdObject"), "width") False -> jr.get_field(jr.get_field(jr.get(l_layer), "gdObject"), "height") })
                            jr.ret(jr.as_d(jr.add(case jr.truth(l_horizontal) { True -> jr.call(jr.get(l_layer), "getXP_0", []) False -> jr.call(jr.get(l_layer), "getYP_0", []) }, case jr.truth(jr.lt(l_scale, jr.JFloat(0.0))) { True -> jr.sub(l_dimension, l_offset) False -> l_offset })))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.ret(jr.as_d(jr.call(this, "expressionProperty_2", [jr.get_field(jr.get(l_layer), "gdObject"), l_method])))
                        Nil
                    }
                        False -> Nil
                    }
                Nil
            })])
            Nil
            }
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unsupported numeric expression "), l_expression)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "arguments"), "containsKey_1", [l_expression])) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("Double", "parseDouble_1", [jr.call(jr.call(jr.get_field(this, "arguments"), "get_1", [l_expression]), "toString_0", [])])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(jr.get_field(this, "state"), "eventNumbers"), "containsKey_1", [l_expression])) {
            True -> {
            jr.ret(jr.as_d(jr.call(jr.get_field(jr.get_field(this, "state"), "eventNumbers"), "get_1", [l_expression])))
            Nil
        }
            False -> Nil
        }
            let l_array_start = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(91)]))
            let l_array_end = jr.as_i(jr.call(l_expression, "indexOf_2", [jr.JStr("]."), jr.add(l_array_start, jr.JInt(1))]))
            case jr.truth(case jr.truth(case jr.truth(jr.gt(l_array_start, jr.JInt(0))) { True -> jr.gt(l_array_end, l_array_start) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.get_field(jr.get_field(this, "state"), "structureStrings"), "isEmpty_0", [])) False -> jr.JBool(False) }) {
            True -> {
            let l_array_name = jr.call_static("GDInstructionOperands", "path_1", [jr.call(l_expression, "substring_2", [jr.JInt(0), l_array_start])])
            let l_item = jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_expression, "substring_2", [jr.add(l_array_start, jr.JInt(1)), l_array_end])])))
            let l_key = jr.concat(jr.concat(jr.concat(l_array_name, jr.JChar(91)), l_item), jr.call(l_expression, "substring_1", [l_array_end]))
            case jr.truth(jr.call(jr.get_field(jr.get_field(this, "state"), "structureStrings"), "containsKey_1", [l_key])) {
                True -> {
                let l_value_text = jr.call(jr.get_field(jr.get_field(this, "state"), "structureStrings"), "get_1", [l_key])
                jr.ret(jr.as_d(case jr.truth(jr.call(l_value_text, "isEmpty_0", [])) { True -> jr.JInt(0) False -> jr.call_static("Double", "parseDouble_1", [l_value_text]) }))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_dot = jr.cell(jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(46)])))
            case jr.truth(case jr.truth(jr.gt(jr.get(l_dot), jr.JInt(0))) { True -> jr.not(jr.call(l_expression, "startsWith_1", [jr.JStr("this.")])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "collect_2", [jr.call(l_expression, "substring_2", [jr.JInt(0), jr.get(l_dot)]), jr.get_field(this, "other")])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "other"), "isEmpty_0", []))) {
                True -> {
                let l_owner = jr.get_field(jr.call(this, "sourceLayer_1", [jr.get_field(this, "other")]), "gdObject")
                let l_path = jr.call(l_expression, "substring_1", [jr.add(jr.get(l_dot), jr.JInt(1))])
                let l_bracket = jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(91)]))
                case jr.truth(case jr.truth(jr.gt(l_bracket, jr.JInt(0))) { True -> jr.call(l_path, "endsWith_1", [jr.JStr("]")]) False -> jr.JBool(False) }) {
                    True -> {
                    let l_field_name = jr.call(l_path, "substring_2", [jr.JInt(0), l_bracket])
                    case jr.truth(jr.not(jr.call(jr.get_field(this, "variables"), "has_2", [l_owner, l_field_name]))) {
                        True -> {
                        jr.ret(jr.as_d(jr.JDouble(0.0)))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_array = jr.call(jr.get_field(this, "variables"), "get_2", [l_owner, l_field_name])
                    let l_index = jr.cell(jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_path, "substring_2", [jr.add(l_bracket, jr.JInt(1)), jr.sub(jr.call(l_path, "length_0", []), jr.JInt(1))])]))))
                    case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(jr.call(l_array, "getClass_0", []), "isArray_0", []))) { True -> jr.JBool(True) False -> jr.lt(jr.get(l_index), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(jr.get(l_index), jr.call_static("Array", "getLength_1", [l_array])) }) {
                        True -> {
                        jr.ret(jr.as_d(jr.JDouble(0.0)))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.as_d(jr.call_static("Double", "parseDouble_1", [jr.call(jr.call_static("Array", "get_2", [l_array, jr.get(l_index)]), "toString_0", [])])))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [l_owner, l_path])))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_bracket_start = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(91)]))
            case jr.truth(case jr.truth(jr.gt(l_bracket_start, jr.JInt(0))) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr("]")]) False -> jr.JBool(False) }) {
            True -> {
            let l_container = jr.call(l_expression, "substring_2", [jr.JInt(0), l_bracket_start])
            let l_parent = jr.call(this, "scope_1", [l_container])
            let l_field = jr.call_static("GDInstructionOperands", "path_1", [l_container])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "variables"), "has_2", [l_parent, l_field]))) {
                True -> {
                jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            }
                False -> Nil
            }
            let l_values = jr.call(jr.get_field(this, "variables"), "get_2", [l_parent, l_field])
            case jr.truth(case jr.truth(jr.not(jr.call(jr.call(l_values, "getClass_0", []), "isArray_0", []))) { True -> jr.call(jr.call(l_expression, "substring_1", [l_bracket_start]), "contains_1", [jr.JStr(".")]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [l_parent, jr.call(this, "structurePath_1", [l_expression])])))
                Nil
            }
                False -> Nil
            }
            let l_nested = jr.as_i(jr.call(l_expression, "indexOf_2", [jr.JStr("]["), jr.add(l_bracket_start, jr.JInt(1))]))
            case jr.truth(case jr.truth(jr.gt(l_nested, jr.JInt(0))) { True -> jr.instance_of(l_values, "StringArrArr") False -> jr.JBool(False) }) {
                True -> {
                let l_row = jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_expression, "substring_2", [jr.add(l_bracket_start, jr.JInt(1)), l_nested])])))
                let l_col = jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_expression, "substring_2", [jr.add(l_nested, jr.JInt(2)), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(1))])])))
                let l_rows = l_values
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_row, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(l_row, jr.alen(l_rows)) }) { True -> jr.JBool(True) False -> jr.lt(l_col, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_col, jr.alen(jr.aget(l_rows, l_row))) }) {
                    True -> {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.as_d(jr.call_static("Double", "parseDouble_1", [jr.aget(jr.aget(l_rows, l_row), l_col)])))
                Nil
            }
                False -> Nil
            }
            let l_index = jr.cell(jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.call(l_expression, "substring_2", [jr.add(l_bracket_start, jr.JInt(1)), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(1))])]))))
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(jr.call(l_values, "getClass_0", []), "isArray_0", []))) { True -> jr.JBool(True) False -> jr.lt(jr.get(l_index), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(jr.get(l_index), jr.call_static("Array", "getLength_1", [l_values])) }) {
                True -> {
                jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            }
                False -> Nil
            }
            let l_entry = jr.call_static("Array", "get_2", [l_values, jr.get(l_index)])
            case jr.truth(jr.eq(l_entry, jr.JNull)) {
                True -> {
                jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.instance_of(l_entry, "Number")) {
                True -> {
                jr.ret(jr.as_d(jr.call(l_entry, "doubleValue_0", [])))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.as_d(jr.call_static("Double", "parseDouble_1", [jr.call(l_entry, "toString_0", [])])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call(this, "numericVariable_2", [jr.call(this, "scope_1", [l_expression]), jr.call_static("GDInstructionOperands", "path_1", [l_expression])])))
        jr.JNull
    })
}

fn c1_jinit31(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "scene", l_scene)
        jr.set_field(this, "game", l_game)
        jr.set_field(this, "state", jr.get_field(l_scene, "instructions"))
        jr.set_field(this, "variables", jr.get_field(jr.get_field(this, "state"), "variables"))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDInstructionOperands",
        "org.allbinary.game.canvas.GDInstructionOperands",
        "Object",
        [],
        False,
        [#("scene", jr.JNull), #("game", jr.JNull), #("state", jr.JNull), #("variables", jr.JNull), #("util", jr.JNull), #("arguments", jr.JNull), #("selection", jr.JNull), #("other", jr.JNull), #("context", jr.JNull), #("selected", jr.JInt(0)), #("nearestNode", jr.JInt(0)), #("instanceFilters", jr.JNull), #("pointerSource", jr.JBool(False)), #("pointerSelection", jr.JNull), #("countLayers", jr.JNull), #("positionFilters", jr.JNull), #("pointOffsetX", jr.JInt(0)), #("pointOffsetY", jr.JInt(0))],
        [#("RANKS_PER_SUIT", jr.as_i(jr.JInt(13))), #("SUITS", jr.as_i(jr.JInt(4))), #("GRID_NEIGHBORS", jr.JStr("__Minesweeper.Neighbors")), #("NO_FILTERS", jr.JNull)],
        [
            jr.Method("cardColor_1", ["double"], True, c1_m3__cardcolor), 
            jr.Method("cardId_2", ["GDGameLayer", "String"], False, c1_m4__cardid), 
            jr.Method("setCardId_3", ["GDGameLayer", "String", "double"], False, c1_m5__setcardid), 
            jr.Method("cardNumber_2", ["double", "String"], True, c1_m6__cardnumber), 
            jr.Method("checkCard_4", ["GDGameLayer", "String", "String", "String"], False, c1_m7__checkcard), 
            jr.Method("sourceLayer_1", ["ArrayList"], False, c1_m24__sourcelayer), 
            jr.Method("addPositionFilter_5", ["String", "boolean", "String", "String", "boolean"], False, c1_m28__addpositionfilter), 
            jr.Method("pickedCount_2", ["String", "ArrayList"], False, c1_m29__pickedcount), 
            jr.Method("countInstances_2", ["String", "boolean"], False, c1_m30__countinstances), 
            jr.Method("collect_2", ["String", "ArrayList"], False, c1_m32__collect), 
            jr.Method("copyGridFields_3", ["GDGameLayer", "GDGameLayer", "StringArrArr"], False, c1_m33__copygridfields), 
            jr.Method("collectScene_2", ["String", "ArrayList"], False, c1_m34__collectscene), 
            jr.Method("owner_1", ["String"], False, c1_m35__owner), 
            jr.Method("unquote_1", ["String"], True, c1_m36__unquote), 
            jr.Method("compare_3", ["double", "String", "double"], True, c1_m37__compare), 
            jr.Method("expressionProperty_2", ["GDObject", "String"], False, c1_m40__expressionproperty), 
            jr.Method("halfExtent_2", ["GDObject", "boolean"], True, c1_m41__halfextent), 
            jr.Method("edgeCoordinate_2", ["GDGameLayer", "String"], True, c1_m42__edgecoordinate), 
            jr.Method("movingCenter_2", ["GDGameLayer", "boolean"], True, c1_m43__movingcenter), 
            jr.Method("distanceToClosestEdge_2", ["GDGameLayer", "GDGameLayer"], True, c1_m44__distancetoclosestedge), 
            jr.Method("rectangleObjects_1", ["String"], False, c1_m45__rectangleobjects), 
            jr.Method("property_2", ["GDObject", "String"], True, c1_m46__property), 
            jr.Method("operator_2", ["String", "String"], True, c1_m47__operator), 
            jr.Method("term_1", ["String"], True, c1_m48__term), 
            jr.Method("path_1", ["String"], True, c1_m49__path), 
            jr.Method("scope_1", ["String"], False, c1_m50__scope), 
            jr.Method("stringValue_1", ["Object"], True, c1_m51__stringvalue), 
            jr.Method("variableText_2", ["Object", "String"], False, c1_m52__variabletext), 
            jr.Method("channel_4", ["double", "double", "double", "int"], True, c1_m53__channel), 
            jr.Method("rgbMean_1", ["String"], False, c1_m54__rgbmean), 
            jr.Method("hslToRgb_1", ["String"], False, c1_m55__hsltorgb), 
            jr.Method("cameraLayer_1", ["String"], False, c1_m56__cameralayer), 
            jr.Method("structurePath_1", ["String"], False, c1_m57__structurepath), 
            jr.Method("objectText_2", ["String", "String"], False, c1_m58__objecttext), 
            jr.Method("choose_1", ["String"], False, c1_m59__choose), 
            jr.Method("parseChoice_1", ["String"], True, c1_m60__parsechoice), 
            jr.Method("digits_2", ["long", "int"], False, c1_m61__digits), 
            jr.Method("text_1", ["String"], False, c1_m62__text), 
            jr.Method("numericVariable_2", ["Object", "String"], False, c1_m63__numericvariable), 
            jr.Method("behaviorValue_3", ["GDGameLayer", "String", "String"], False, c1_m64__behaviorvalue), 
            jr.Method("groupCenter_2", ["String", "boolean"], False, c1_m65__groupcenter), 
            jr.Method("betweenPositions_2", ["String", "boolean"], False, c1_m66__betweenpositions), 
            jr.Method("number_1", ["String"], False, c1_m67__number), 
            jr.Method("jinit_2", ["GDSceneGlobals", "GDGlobals"], False, c1_jinit31)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDInstructionOperands$PositionFilter

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_target, l_horizontal, l_op, l_threshold, l_inverted] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "target", l_target)
            jr.set_field(this, "horizontal", l_horizontal)
            jr.set_field(this, "op", l_op)
            jr.set_field(this, "threshold", l_threshold)
            jr.set_field(this, "inverted", l_inverted)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDInstructionOperands$PositionFilter",
        "org.allbinary.game.canvas.GDInstructionOperands$PositionFilter",
        "Object",
        [],
        False,
        [#("target", jr.JNull), #("horizontal", jr.JBool(False)), #("op", jr.JNull), #("threshold", jr.JNull), #("inverted", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_5", ["String", "boolean", "String", "String", "boolean"], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

