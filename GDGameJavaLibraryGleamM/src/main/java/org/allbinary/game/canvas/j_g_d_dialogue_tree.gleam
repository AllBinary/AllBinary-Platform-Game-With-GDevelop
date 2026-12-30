// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDDialogueTree

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "branches", jr.new("HashMap", []))
    jr.set_field(this, "visited", jr.new("HashSet", []))
    jr.set_field(this, "flags", jr.new("HashMap", []))
    jr.set_field(this, "lines", jr.new("ArrayList", []))
    jr.set_field(this, "choices", jr.new("ArrayList", []))
    jr.set_field(this, "destinations", jr.new("ArrayList", []))
    jr.set_field(this, "enabled", jr.new("ArrayList", []))
    jr.set_field(this, "offsets", jr.new("ArrayList", []))
    jr.set_field(this, "directives", jr.new("ArrayList", []))
    jr.set_field(this, "commands", jr.new("HashMap", []))
    jr.set_field(this, "kind", jr.JStr(""))
    jr.set_field(this, "line", jr.JStr(""))
    jr.set_field(this, "command", jr.JStr(""))
    jr.set_field(this, "parameters", jr.JStr(""))
    jr.set_field(this, "changed", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "called", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDDialogueTree", "RESOURCES", jr.new("HashMap", []))
    jr.JNull
}

fn c1_m3__register(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_chunks] = jargs
        let l_count = jr.cell(jr.as_i(jr.JInt(0)))
        jr.for_each_simple(l_chunks, fn(l_chunk) { {
            case jr.truth(jr.ne(jr.band(jr.call(l_chunk, "length_0", []), jr.JInt(1)), jr.JInt(0))) {
                True -> {
                jr.throw(jr.new("IOException", [jr.JStr("Incomplete dialogue data")]))
                Nil
            }
                False -> Nil
            }
            jr.compound(fn() { jr.get(l_count) }, fn(jv) { jr.add(jv, jr.div(jr.call(l_chunk, "length_0", []), jr.JInt(2))) }, fn(jv) { jr.set(l_count, jv) })
            Nil
        } })
        let l_bytes = jr.new_array("B", 1, [jr.get(l_count)])
        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
        jr.for_each_simple(l_chunks, fn(l_chunk) { {
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_chunk, "length_0", [])) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
                let l_high = jr.as_i(jr.call(jr.get_static("GDDialogueTree", "HEX"), "indexOf_1", [jr.call(l_chunk, "charAt_1", [jr.get(l_i)])]))
                let l_low = jr.as_i(jr.call(jr.get_static("GDDialogueTree", "HEX"), "indexOf_1", [jr.call(l_chunk, "charAt_1", [jr.add(jr.get(l_i), jr.JInt(1))])]))
                case jr.truth(case jr.truth(jr.lt(l_high, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_low, jr.JInt(0)) }) {
                    True -> {
                    jr.throw(jr.new("IOException", [jr.JStr("Invalid dialogue data")]))
                    Nil
                }
                    False -> Nil
                }
                jr.aset(l_bytes, jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True), jr.as_b(jr.to_b(jr.bor(jr.shl(l_high, jr.JInt(4)), l_low))))
                Nil
            })
                Nil
            }
            Nil
        } })
        jr.call(jr.get_static("GDDialogueTree", "RESOURCES"), "put_2", [l_name, jr.new("String", [l_bytes, jr.JStr("UTF-8")])])
    jr.JNull
}

fn c1_m25__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_file] = jargs
        case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_file, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(l_file, "contains_1", [jr.JStr("..")]) }) { True -> jr.JBool(True) False -> jr.call(l_file, "contains_1", [jr.JStr(":")]) }) { True -> jr.JBool(True) False -> jr.call(l_file, "contains_1", [jr.JStr("/")]) }) { True -> jr.JBool(True) False -> jr.call(l_file, "contains_1", [jr.JStr("\\")]) }) {
            True -> {
            jr.throw(jr.new("IOException", [jr.JStr("Expected a local dialogue resource")]))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.not(jr.call(jr.get_static("GDDialogueTree", "RESOURCES"), "containsKey_1", [l_file]))) {
            True -> {
            jr.throw(jr.new("IOException", [jr.concat(jr.JStr("Missing dialogue file "), l_file)]))
            Nil
        }
            False -> Nil
        }
        jr.call(this, "read_1", [jr.call(jr.get_static("GDDialogueTree", "RESOURCES"), "get_1", [l_file])])
    jr.JNull
}

fn c1_m26__read(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data] = jargs
        let l_tree = jr.new("JSONArray", [l_data])
        jr.call(jr.get_field(this, "branches"), "clear_0", [])
        jr.set_field(this, "kind", jr.JStr(""))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_tree, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_node = jr.call(l_tree, "getJSONObject_1", [jr.get(l_i)])
            jr.call(jr.get_field(this, "branches"), "put_2", [jr.call(jr.call(l_node, "getString_1", [jr.JStr("title")]), "trim_0", []), jr.call(l_node, "getString_1", [jr.JStr("body")])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m27__condition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_text] = jargs
    jr.method(fn() {
            let l_and = jr.as_i(jr.call(l_text, "indexOf_1", [jr.JStr(" and ")]))
            case jr.truth(jr.ge(l_and, jr.JInt(0))) {
            True -> {
            jr.ret(case jr.truth(jr.call(this, "condition_1", [jr.call(l_text, "substring_2", [jr.JInt(0), l_and])])) { True -> jr.call(this, "condition_1", [jr.call(l_text, "substring_1", [jr.add(l_and, jr.JInt(5))])]) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            let l_eq = jr.as_i(jr.call(l_text, "indexOf_1", [jr.JStr("==")]))
            let l_key = jr.call(jr.call(case jr.truth(jr.lt(l_eq, jr.JInt(0))) { True -> l_text False -> jr.call(l_text, "substring_2", [jr.JInt(0), l_eq]) }, "replace_2", [jr.JStr("$"), jr.JStr("")]), "trim_0", [])
            let l_expected = case jr.truth(jr.lt(l_eq, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(jr.call(l_text, "substring_1", [jr.add(l_eq, jr.JInt(2))]), "trim_0", [])]) }
            jr.ret(jr.eq(jr.call(jr.get_field(this, "flags"), "getOrDefault_2", [l_key, jr.JBool(False)]), l_expected))
        jr.JNull
    })
}

fn c1_m28__active(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.call(jr.get_field(this, "enabled"), "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "enabled"), "get_1", [jr.sub(jr.call(jr.get_field(this, "enabled"), "size_0", []), jr.JInt(1))]) }
}

fn c1_m29__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.method(fn() {
            jr.set_field(this, "kind", jr.JStr(""))
            case jr.truth(jr.not(jr.call(jr.get_field(this, "branches"), "containsKey_1", [l_title]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "visited"), "add_1", [l_title])
            jr.call(jr.get_field(this, "lines"), "clear_0", [])
            jr.call(jr.get_field(this, "enabled"), "clear_0", [])
            jr.call(jr.get_field(this, "choices"), "clear_0", [])
            jr.call(jr.get_field(this, "destinations"), "clear_0", [])
            jr.set_field(this, "cursor", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "waitUntil", jr.as_j(jr.JLong(0)))
            jr.set_field(this, "line", jr.JStr(""))
            jr.set_field(this, "visible", jr.as_i(jr.JInt(0)))
            let l_body = jr.call(jr.get_field(this, "branches"), "get_1", [l_title])
            {
            let l_at = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_at), jr.call(l_body, "length_0", [])) }, fn() { Nil }, fn() {
            let l_end = jr.as_i(jr.call(l_body, "indexOf_2", [jr.JChar(10), jr.get(l_at)]))
            let l_line = jr.call(jr.call(l_body, "substring_2", [jr.get(l_at), case jr.truth(jr.lt(l_end, jr.JInt(0))) { True -> jr.call(l_body, "length_0", []) False -> l_end }]), "trim_0", [])
            case jr.truth(jr.not(jr.call(l_line, "isEmpty_0", []))) {
                True -> {
                jr.call(jr.get_field(this, "lines"), "add_1", [l_line])
                Nil
            }
                False -> Nil
            }
            jr.set(l_at, jr.as_i(case jr.truth(jr.lt(l_end, jr.JInt(0))) { True -> jr.call(l_body, "length_0", []) False -> jr.add(l_end, jr.JInt(1)) }))
            Nil
        })
            Nil
        }
            jr.call(this, "next_1", [l_frame])
        jr.JNull
    })
}

fn c1_m30__command(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_token, l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
        let l_space = jr.as_i(jr.call(l_token, "indexOf_1", [jr.JChar(32)]))
        let l_name = case jr.truth(jr.lt(l_space, jr.JInt(0))) { True -> l_token False -> jr.call(l_token, "substring_2", [jr.JInt(0), l_space]) }
        let l_arguments = case jr.truth(jr.lt(l_space, jr.JInt(0))) { True -> jr.JStr("") False -> jr.call(jr.call(l_token, "substring_1", [jr.add(l_space, jr.JInt(1))]), "trim_0", []) }
        case jr.truth(jr.call(jr.JStr("if"), "equals_1", [l_name])) {
            True -> {
            jr.call(jr.get_field(this, "enabled"), "add_1", [case jr.truth(jr.call(this, "active_0", [])) { True -> jr.call(this, "condition_1", [l_arguments]) False -> jr.JBool(False) }])
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.call(jr.JStr("else"), "equals_1", [l_name])) { True -> jr.not(jr.call(jr.get_field(this, "enabled"), "isEmpty_0", [])) False -> jr.JBool(False) }) {
            True -> {
            let l_prior = jr.call(jr.get_field(this, "enabled"), "remove_1", [jr.sub(jr.call(jr.get_field(this, "enabled"), "size_0", []), jr.JInt(1))])
            jr.call(jr.get_field(this, "enabled"), "add_1", [case jr.truth(jr.call(this, "active_0", [])) { True -> jr.not(l_prior) False -> jr.JBool(False) }])
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.call(jr.JStr("endif"), "equals_1", [l_name])) { True -> jr.not(jr.call(jr.get_field(this, "enabled"), "isEmpty_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_field(this, "enabled"), "remove_1", [jr.sub(jr.call(jr.get_field(this, "enabled"), "size_0", []), jr.JInt(1))])
            Nil
        }
            False -> case jr.truth(jr.call(this, "active_0", [])) {
            True -> {
            let l_separator = jr.as_i(jr.call(l_arguments, "indexOf_1", [jr.JStr(" to ")]))
            case jr.truth(case jr.truth(jr.call(jr.JStr("set"), "equals_1", [l_name])) { True -> jr.gt(l_separator, jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "flags"), "put_2", [jr.call(jr.call(jr.call(l_arguments, "substring_2", [jr.JInt(0), l_separator]), "replace_2", [jr.JStr("$"), jr.JStr("")]), "trim_0", []), jr.call_static("Boolean", "valueOf_1", [jr.call(jr.call(l_arguments, "substring_1", [jr.add(l_separator, jr.JInt(4))]), "trim_0", [])])])
                Nil
            }
                False -> case jr.truth(jr.call(jr.JStr("wait"), "equals_1", [l_name])) {
                True -> {
                jr.set_field(this, "waitUntil", jr.as_j(jr.add(jr.call_static("System", "currentTimeMillis_0", []), jr.call_static("Integer", "parseInt_1", [l_arguments]))))
                Nil
            }
                False -> {
                case jr.truth(jr.ne(jr.get_field(this, "called"), l_frame)) {
                    True -> {
                    jr.call(jr.get_field(this, "commands"), "clear_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_field(this, "commands"), "put_2", [l_name, l_arguments])
                jr.set_field(this, "command", l_name)
                jr.set_field(this, "parameters", l_arguments)
                jr.set_field(this, "called", jr.as_j(l_frame))
                Nil
            }
            }
            }
            Nil
        }
            False -> Nil
        }
        }
        }
        }
    jr.JNull
}

fn c1_m31__next(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.method(fn() {
            jr.set_field(this, "kind", jr.JStr(""))
            jr.call(jr.get_field(this, "choices"), "clear_0", [])
            jr.call(jr.get_field(this, "destinations"), "clear_0", [])
            jr.while_loop("", fn() { jr.lt(jr.get_field(this, "cursor"), jr.call(jr.get_field(this, "lines"), "size_0", [])) }, fn() {
            let l_value = jr.cell(jr.call(jr.get_field(this, "lines"), "get_1", [jr.incr(fn() { jr.get_field(this, "cursor") }, fn(jv) { jr.set_field(this, "cursor", jv) }, 1, True)]))
            jr.while_simple(fn() { case jr.truth(jr.call(jr.get(l_value), "startsWith_1", [jr.JStr("<<")])) { True -> jr.call(jr.get(l_value), "contains_1", [jr.JStr(">>")]) False -> jr.JBool(False) } }, fn() {
                let l_end = jr.as_i(jr.call(jr.get(l_value), "indexOf_1", [jr.JStr(">>")]))
                jr.call(this, "command_2", [jr.call(jr.call(jr.get(l_value), "substring_2", [jr.JInt(2), l_end]), "trim_0", []), l_frame])
                jr.set(l_value, jr.call(jr.call(jr.get(l_value), "substring_1", [jr.add(l_end, jr.JInt(2))]), "trim_0", []))
                Nil
            })
            case jr.truth(case jr.truth(jr.not(jr.call(this, "active_0", []))) { True -> jr.JBool(True) False -> jr.call(jr.get(l_value), "isEmpty_0", []) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_option = jr.as_i(jr.call(jr.get(l_value), "indexOf_1", [jr.JStr("[[")]))
            case jr.truth(jr.gt(l_option, jr.JInt(0))) {
                True -> {
                jr.call(jr.get_field(this, "lines"), "add_2", [jr.get_field(this, "cursor"), jr.call(jr.get(l_value), "substring_1", [l_option])])
                jr.set(l_value, jr.call(jr.call(jr.get(l_value), "substring_2", [jr.JInt(0), l_option]), "trim_0", []))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.call(jr.get(l_value), "startsWith_1", [jr.JStr("[[")])) { True -> jr.call(jr.get(l_value), "contains_1", [jr.JStr("]]")]) False -> jr.JBool(False) }) {
                True -> {
                jr.while_simple(fn() { case jr.truth(jr.call(jr.get(l_value), "startsWith_1", [jr.JStr("[[")])) { True -> jr.call(jr.get(l_value), "contains_1", [jr.JStr("]]")]) False -> jr.JBool(False) } }, fn() {
                    let l_close = jr.as_i(jr.call(jr.get(l_value), "indexOf_1", [jr.JStr("]]")]))
                    let l_item = jr.call(jr.call(jr.get(l_value), "substring_2", [jr.JInt(2), l_close]), "trim_0", [])
                    let l_bar = jr.as_i(jr.call(l_item, "indexOf_1", [jr.JChar(124)]))
                    jr.call(jr.get_field(this, "choices"), "add_1", [case jr.truth(jr.lt(l_bar, jr.JInt(0))) { True -> l_item False -> jr.call(jr.call(l_item, "substring_2", [jr.JInt(0), l_bar]), "trim_0", []) }])
                    jr.call(jr.get_field(this, "destinations"), "add_1", [jr.call(jr.call(l_item, "substring_1", [jr.add(l_bar, jr.JInt(1))]), "trim_0", [])])
                    jr.set(l_value, jr.call(jr.call(jr.get(l_value), "substring_1", [jr.add(l_close, jr.JInt(2))]), "trim_0", []))
                    Nil
                })
                case jr.truth(case jr.truth(jr.lt(jr.get_field(this, "cursor"), jr.call(jr.get_field(this, "lines"), "size_0", []))) { True -> jr.call(jr.call(jr.get_field(this, "lines"), "get_1", [jr.get_field(this, "cursor")]), "startsWith_1", [jr.JStr("[[")]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(this, "kind", jr.JStr("options"))
                jr.set_field(this, "selected", jr.as_i(jr.JInt(0)))
                jr.set_field(this, "changed", jr.as_j(l_frame))
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.set_field(this, "kind", jr.JStr("text"))
            jr.call(jr.get_field(this, "offsets"), "clear_0", [])
            jr.call(jr.get_field(this, "directives"), "clear_0", [])
            jr.set_field(this, "nextDirective", jr.as_i(jr.JInt(0)))
            let l_content = jr.new("StringBuilder", [])
            let l_start = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_loop("", fn() { jr.lt(jr.get(l_start), jr.call(jr.get(l_value), "length_0", [])) }, fn() {
                let l_open = jr.as_i(jr.call(jr.get(l_value), "indexOf_2", [jr.JStr("<<"), jr.get(l_start)]))
                let l_close = jr.as_i(case jr.truth(jr.lt(l_open, jr.JInt(0))) { True -> jr.JInt(-1) False -> jr.call(jr.get(l_value), "indexOf_2", [jr.JStr(">>"), jr.add(l_open, jr.JInt(2))]) })
                case jr.truth(jr.lt(l_close, jr.JInt(0))) {
                    True -> {
                    jr.call(l_content, "append_1", [jr.call(jr.get(l_value), "substring_1", [jr.get(l_start)])])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_content, "append_1", [jr.call(jr.get(l_value), "substring_2", [jr.get(l_start), l_open])])
                jr.call(jr.get_field(this, "offsets"), "add_1", [jr.call(l_content, "length_0", [])])
                jr.call(jr.get_field(this, "directives"), "add_1", [jr.call(jr.call(jr.get(l_value), "substring_2", [jr.add(l_open, jr.JInt(2)), l_close]), "trim_0", [])])
                jr.set(l_start, jr.as_i(jr.add(l_close, jr.JInt(2))))
                Nil
            })
            jr.set_field(this, "line", jr.call(l_content, "toString_0", []))
            jr.set_field(this, "visible", jr.as_i(jr.JInt(0)))
            jr.ret(jr.JNull)
            Nil
        })
        jr.JNull
    })
}

fn c1_m32__optioncount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "choices"), "size_0", []))
}

fn c1_m33__option(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.lt(l_index, jr.call(jr.get_field(this, "choices"), "size_0", [])) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "choices"), "get_1", [l_index]) False -> jr.JStr("") }
}

fn c1_m34__expression(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_function, l_argument] = jargs
    jr.method(fn() {
            {
                let l_parts = jr.cell(jr.JNull)
                let l_index = jr.cell(jr.JInt(0))
                let l_text = jr.cell(jr.JNull)
        jr.switch(l_function, [
        #(False, [jr.JStr("LineText")], fn() {
                jr.ret(jr.get_field(this, "line"))
            Nil
        }),
        #(False, [jr.JStr("ClippedLineText")], fn() {
                jr.ret(jr.call(jr.get_field(this, "line"), "substring_2", [jr.JInt(0), jr.get_field(this, "visible")]))
            Nil
        }),
        #(False, [jr.JStr("CommandParameter")], fn() {
                case jr.truth(jr.call(jr.JStr("-1"), "equals_1", [l_argument])) {
                    True -> {
                    jr.ret(jr.get_field(this, "command"))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_parts, jr.call(jr.get_field(this, "parameters"), "split_1", [jr.JStr(" ")]))
                jr.set(l_index, jr.as_i(jr.call_static("Integer", "parseInt_1", [l_argument])))
                jr.ret(case jr.truth(case jr.truth(jr.ge(jr.get(l_index), jr.JInt(0))) { True -> jr.lt(jr.get(l_index), jr.alen(jr.get(l_parts))) False -> jr.JBool(False) }) { True -> jr.aget(jr.get(l_parts), jr.get(l_index)) False -> jr.JStr("") })
            Nil
        }),
        #(False, [jr.JStr("VerticalOptionsList")], fn() {
                jr.set(l_text, jr.new("StringBuilder", []))
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "choices"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(jr.gt(jr.get(l_i), jr.JInt(0))) {
                        True -> {
                        jr.call(jr.get(l_text), "append_1", [jr.JChar(10)])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(jr.call(jr.get(l_text), "append_1", [case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "selected"))) { True -> l_argument False -> jr.JStr(" ") }]), "append_1", [jr.call(jr.get_field(this, "choices"), "get_1", [jr.get(l_i)])])
                    Nil
                })
                    Nil
                }
                jr.ret(jr.call(jr.get(l_text), "toString_0", []))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.JStr(""))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m35__select(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_frame] = jargs
    let l_index = jr.as_i(l_index)
    let l_frame = jr.as_j(l_frame)
    jr.method(fn() {
            let l_count = jr.as_i(jr.call(jr.get_field(this, "choices"), "size_0", []))
            case jr.truth(jr.eq(l_count, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_next = jr.as_i(jr.rem(jr.add(jr.rem(l_index, l_count), l_count), l_count))
            case jr.truth(jr.ne(jr.get_field(this, "selected"), l_next)) {
            True -> {
            jr.set_field(this, "selected", jr.as_i(l_next))
            jr.set_field(this, "changed", jr.as_j(l_frame))
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m36__rundirectives(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
        jr.while_simple(fn() { case jr.truth(jr.lt(jr.get_field(this, "nextDirective"), jr.call(jr.get_field(this, "offsets"), "size_0", []))) { True -> jr.le(jr.call(jr.get_field(this, "offsets"), "get_1", [jr.get_field(this, "nextDirective")]), jr.to_d(jr.get_field(this, "visible"))) False -> jr.JBool(False) } }, fn() {
            jr.call(this, "command_2", [jr.call(jr.get_field(this, "directives"), "get_1", [jr.incr(fn() { jr.get_field(this, "nextDirective") }, fn(jv) { jr.set_field(this, "nextDirective", jv) }, 1, True)]), l_frame])
            Nil
        })
    jr.JNull
}

fn c1_m37__savestate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_data = jr.new("JSONObject", [])
        let l_variables = jr.new("JSONObject", [])
        let l_seen = jr.new("JSONObject", [])
        jr.for_each_simple(jr.call(jr.get_field(this, "flags"), "keySet_0", []), fn(l_name) { {
            jr.call(l_variables, "put_2", [l_name, jr.call(jr.get_field(this, "flags"), "get_1", [l_name])])
            Nil
        } })
        jr.for_each_simple(jr.get_field(this, "visited"), fn(l_name) { {
            jr.call(l_seen, "put_2", [l_name, jr.JBool(True)])
            Nil
        } })
        jr.call(l_data, "put_2", [jr.JStr("variables"), l_variables])
        jr.call(l_data, "put_2", [jr.JStr("visited"), l_seen])
    jr.call(l_data, "toString_0", [])
}

fn c1_m38__loadstate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_value, "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_data = jr.new("JSONObject", [l_value])
            let l_variables = jr.call(l_data, "getJSONObject_1", [jr.JStr("variables")])
            let l_seen = jr.call(l_data, "getJSONObject_1", [jr.JStr("visited")])
            jr.call(jr.get_field(this, "flags"), "clear_0", [])
            jr.call(jr.get_field(this, "visited"), "clear_0", [])
            jr.for_each_simple(jr.call(l_variables, "keysAsArray_0", []), fn(l_key) { {
            jr.call(jr.get_field(this, "flags"), "put_2", [jr.call(l_key, "toString_0", []), jr.call_static("Boolean", "valueOf_1", [jr.call(jr.call(l_variables, "get_1", [jr.call(l_key, "toString_0", [])]), "toString_0", [])])])
            Nil
        } })
            jr.for_each_simple(jr.call(l_seen, "keysAsArray_0", []), fn(l_key) { {
            case jr.truth(jr.call_static("Boolean", "parseBoolean_1", [jr.call(jr.call(l_seen, "get_1", [jr.call(l_key, "toString_0", [])]), "toString_0", [])])) {
                True -> {
                jr.call(jr.get_field(this, "visited"), "add_1", [jr.call(l_key, "toString_0", [])])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        jr.JNull
    })
}

fn c1_m39__execute(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_instruction, l_type, l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.method(fn() {
            {
                let l_requested = jr.cell(jr.JNull)
                let l_path = jr.cell(jr.JNull)
                let l_owner = jr.cell(jr.JNull)
        jr.switch(l_type, [
        #(False, [jr.JStr("KeyPressed")], fn() {
                jr.ret(jr.call(jr.get_field(l_instruction, "state"), "held_1", [jr.call(l_instruction, "p_1", [jr.JInt(1)])]))
            Nil
        }),
        #(False, [jr.JStr("KeyReleased")], fn() {
                jr.ret(jr.call(jr.get_field(l_instruction, "state"), "justReleased_1", [jr.call(l_instruction, "p_1", [jr.JInt(1)])]))
            Nil
        }),
        #(False, [jr.JStr("LoadDialogueFromJsonFile")], fn() {
                jr.call(this, "load_1", [jr.call(l_instruction, "p_1", [jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("StartDialogueFromBranch")], fn() {
                jr.call(this, "start_2", [jr.call(l_instruction, "text_1", [jr.call(l_instruction, "p_1", [jr.JInt(0)])]), l_frame])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("IsDialogueRunning")], fn() {
                jr.ret(jr.not(jr.call(jr.get_field(this, "kind"), "isEmpty_0", [])))
            Nil
        }),
        #(False, [jr.JStr("IsDialogueLineType")], fn() {
                jr.ret(jr.call(jr.get_field(this, "kind"), "equals_1", [jr.call(l_instruction, "text_1", [jr.call(l_instruction, "p_1", [jr.JInt(0)])])]))
            Nil
        }),
        #(False, [jr.JStr("IsCommandCalled")], fn() {
                jr.set(l_requested, jr.call(l_instruction, "text_1", [jr.call(l_instruction, "p_1", [jr.JInt(0)])]))
                case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "called"), l_frame)) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "commands"), "containsKey_1", [jr.get(l_requested)])) }) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(this, "command", jr.get(l_requested))
                jr.set_field(this, "parameters", jr.call(jr.get_field(this, "commands"), "get_1", [jr.get(l_requested)]))
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("GoToNextLine")], fn() {
                jr.call(this, "next_1", [l_frame])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("HasClippedTextScrollingCompleted")], fn() {
                jr.ret(jr.ge(jr.get_field(this, "visible"), jr.call(jr.get_field(this, "line"), "length_0", [])))
            Nil
        }),
        #(False, [jr.JStr("CompleteClippedTextScrolling")], fn() {
                jr.set_field(this, "visible", jr.as_i(jr.call(jr.get_field(this, "line"), "length_0", [])))
                jr.call(this, "runDirectives_1", [l_frame])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ScrollClippedText")], fn() {
                case jr.truth(case jr.truth(jr.lt(jr.get_field(this, "visible"), jr.call(jr.get_field(this, "line"), "length_0", []))) { True -> jr.ge(jr.call_static("System", "currentTimeMillis_0", []), jr.get_field(this, "waitUntil")) False -> jr.JBool(False) }) {
                    True -> {
                    let l_first = jr.as_c(jr.call(jr.get_field(this, "line"), "charAt_1", [jr.incr(fn() { jr.get_field(this, "visible") }, fn(jv) { jr.set_field(this, "visible", jv) }, 1, True)]))
                    case jr.truth(case jr.truth(case jr.truth(jr.ge(l_first, jr.JInt(jr.wrap_i(0xd800)))) { True -> jr.le(l_first, jr.JInt(jr.wrap_i(0xdbff))) False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(this, "visible"), jr.call(jr.get_field(this, "line"), "length_0", [])) False -> jr.JBool(False) }) {
                        True -> {
                        jr.incr(fn() { jr.get_field(this, "visible") }, fn(jv) { jr.set_field(this, "visible", jv) }, 1, True)
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(this, "runDirectives_1", [l_frame])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SelectPreviousOption")], fn() {
                jr.call(this, "select_2", [jr.sub(jr.get_field(this, "selected"), jr.JInt(1)), l_frame])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SelectNextOption")], fn() {
                jr.call(this, "select_2", [jr.add(jr.get_field(this, "selected"), jr.JInt(1)), l_frame])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SelectOption")], fn() {
                jr.call(this, "select_2", [jr.to_i(jr.call(l_instruction, "n_1", [jr.JInt(0)])), l_frame])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ConfirmSelectOption")], fn() {
                case jr.truth(jr.not(jr.call(jr.get_field(this, "destinations"), "isEmpty_0", []))) {
                    True -> {
                    jr.call(this, "start_2", [jr.call(jr.get_field(this, "destinations"), "get_1", [jr.get_field(this, "selected")]), l_frame])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("HasSelectedOptionChanged")], fn() {
                jr.ret(jr.eq(l_frame, jr.get_field(this, "changed")))
            Nil
        }),
        #(False, [jr.JStr("WasBranchVisited")], fn() {
                jr.ret(jr.call(jr.get_field(this, "visited"), "contains_1", [jr.call(l_instruction, "text_1", [jr.call(l_instruction, "p_1", [jr.JInt(0)])])]))
            Nil
        }),
        #(False, [jr.JStr("SetBooleanVariable")], fn() {
                jr.call(jr.get_field(this, "flags"), "put_2", [jr.call(l_instruction, "text_1", [jr.call(l_instruction, "p_1", [jr.JInt(0)])]), jr.call_static("Boolean", "valueOf_1", [jr.call(l_instruction, "p_1", [jr.JInt(1)])])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CompareDialogueStateBooleanVariable")], fn() {
                jr.ret(jr.eq(jr.call(jr.get_field(this, "flags"), "getOrDefault_2", [jr.call(l_instruction, "text_1", [jr.call(l_instruction, "p_1", [jr.JInt(0)])]), jr.JBool(False)]), jr.call_static("Boolean", "parseBoolean_1", [jr.call(l_instruction, "p_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("SaveState")], fn() {
                jr.call(jr.get_field(l_instruction, "variables"), "set_3", [jr.call(l_instruction, "owner_1", [jr.call(l_instruction, "p_1", [jr.JInt(0)])]), jr.call(l_instruction, "p_1", [jr.JInt(0)]), jr.call(this, "saveState_0", [])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("LoadState")], fn() {
                jr.set(l_path, jr.call(l_instruction, "p_1", [jr.JInt(0)]))
                jr.set(l_owner, jr.call(l_instruction, "owner_1", [jr.get(l_path)]))
                case jr.truth(jr.call(jr.get_field(l_instruction, "variables"), "has_2", [jr.get(l_owner), jr.get(l_path)])) {
                    True -> {
                    jr.call(this, "loadState_1", [jr.call(jr.call(jr.get_field(l_instruction, "variables"), "get_2", [jr.get(l_owner), jr.get(l_path)]), "toString_0", [])])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ClearState")], fn() {
                jr.call(jr.get_field(this, "flags"), "clear_0", [])
                jr.call(jr.get_field(this, "visited"), "clear_0", [])
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.JBool(False))
            Nil
        })])
        Nil
        }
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
        "GDDialogueTree",
        "org.allbinary.game.canvas.GDDialogueTree",
        "Object",
        [],
        False,
        [#("branches", jr.JNull), #("visited", jr.JNull), #("flags", jr.JNull), #("lines", jr.JNull), #("choices", jr.JNull), #("destinations", jr.JNull), #("enabled", jr.JNull), #("offsets", jr.JNull), #("directives", jr.JNull), #("commands", jr.JNull), #("nextDirective", jr.JInt(0)), #("kind", jr.JNull), #("line", jr.JNull), #("command", jr.JNull), #("parameters", jr.JNull), #("cursor", jr.JInt(0)), #("visible", jr.JInt(0)), #("selected", jr.JInt(0)), #("changed", jr.JLong(0)), #("called", jr.JLong(0)), #("waitUntil", jr.JLong(0))],
        [#("RESOURCES", jr.JNull), #("HEX", jr.JStr("0123456789abcdef"))],
        [
            jr.Method("register_2", ["String", "StringArr"], True, c1_m3__register), 
            jr.Method("load_1", ["String"], False, c1_m25__load), 
            jr.Method("read_1", ["String"], False, c1_m26__read), 
            jr.Method("condition_1", ["String"], False, c1_m27__condition), 
            jr.Method("active_0", [], False, c1_m28__active), 
            jr.Method("start_2", ["String", "long"], False, c1_m29__start), 
            jr.Method("command_2", ["String", "long"], False, c1_m30__command), 
            jr.Method("next_1", ["long"], False, c1_m31__next), 
            jr.Method("optionCount_0", [], False, c1_m32__optioncount), 
            jr.Method("option_1", ["int"], False, c1_m33__option), 
            jr.Method("expression_2", ["String", "String"], False, c1_m34__expression), 
            jr.Method("select_2", ["int", "long"], False, c1_m35__select), 
            jr.Method("runDirectives_1", ["long"], False, c1_m36__rundirectives), 
            jr.Method("saveState_0", [], False, c1_m37__savestate), 
            jr.Method("loadState_1", ["String"], False, c1_m38__loadstate), 
            jr.Method("execute_3", ["GDInstruction", "String", "long"], False, c1_m39__execute), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

