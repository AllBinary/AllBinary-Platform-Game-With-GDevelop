// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PlayerInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__ondownkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
        case jr.truth(jr.gt(jr.call(l_key_integer, "intValue_0", []), jr.JInt(0))) {
            True -> {
            jr.call(this, "addKey_1", [l_key_integer])
            Nil
        }
            False -> {
            Nil
        }
        }
    jr.JNull
}

fn c1_m5__onupkeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
        case jr.truth(jr.gt(jr.call(l_key_integer, "intValue_0", []), jr.JInt(0))) {
            True -> {
            jr.call(this, "addKeyForRemoval_1", [l_key_integer])
            Nil
        }
            False -> {
            Nil
        }
        }
    jr.JNull
}

fn c1_m6__addkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.get_inherited(this, "PlayerInput", "isRemoveDuplicateKeyPresses")) { True -> jr.call(jr.get_field(this, "keyEventList"), "contains_1", [l_key_integer]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(l_key_integer, jr.JNull)) {
            True -> {
            jr.call(jr.get_field(this, "keyEventList"), "add_1", [l_key_integer])
            Nil
        }
            False -> {
            jr.call(jr.get_inherited(this, "PlayerInput", "logUtil"), "putF_3", [jr.JStr("Danger Passed Null KeyEvent"), this, jr.get_field(jr.get_inherited(this, "PlayerInput", "commonStrings"), "ADD")])
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m7__addkeyforremoval(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
        jr.call(jr.get_field(this, "removalKeyEventList"), "add_1", [l_key_integer])
    jr.JNull
}

fn c1_m8__iskeyforremoval(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
    jr.call(jr.get_field(this, "removalKeyEventList"), "contains_1", [l_key_integer])
}

fn c1_m9__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("PlayerGameInput", this, "clear_0", [])
        jr.call(jr.get_field(this, "keyEventList"), "clear_0", [])
    jr.JNull
}

fn c1_m10__removenonaiinputgamekeyevents(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("PlayerGameInput", this, "removeNonAIInputGameKeyEvents_0", [])
        let l_list = jr.get_field(this, "keyEventList")
        {
            let l_index = jr.cell(jr.as_i(jr.call(l_list, "size_0", [])))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.call(l_list, "removeAt_1", [jr.get(l_index)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m11__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("PlayerGameInput", this, "update_0", [])
        let l_remove_list = jr.get_field(this, "removalKeyEventList")
        let l_list = jr.get_field(this, "keyEventList")
        let l_size = jr.as_i(jr.call(l_remove_list, "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_any_type = jr.aget(jr.get_field(l_remove_list, "objectArray"), jr.get(l_index))
            {
                let l_index2 = jr.cell(jr.as_i(jr.call(l_list, "size_0", [])))
                jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(l_list, "objectArray"), jr.get(l_index2)), l_any_type)) {
                    True -> {
                    jr.call(l_list, "removeAt_1", [jr.get(l_index2)])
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
        jr.call(l_remove_list, "clear_0", [])
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_event_list, l_removal_key_event_list, l_game_key_event_list, l_removal_game_key_event_list, l_player_input_id] = jargs
    let l_player_input_id = jr.as_i(l_player_input_id)
        jr.super_init("PlayerGameInput", this, [l_game_key_event_list, l_removal_game_key_event_list, l_player_input_id])
        c1_jfields(this)
        jr.set_field(this, "keyEventList", l_key_event_list)
        jr.set_field(this, "removalKeyEventList", l_removal_key_event_list)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PlayerInput",
        "org.allbinary.game.input.PlayerInput",
        "PlayerGameInput",
        ["DownKeyEventListenerInterface", "UpKeyEventListenerInterface"],
        False,
        [#("keyEventList", jr.JNull), #("removalKeyEventList", jr.JNull)],
        [],
        [
            jr.Method("onDownKey_1", ["Integer"], False, c1_m4__ondownkey), 
            jr.Method("onUpKeyEvent_1", ["Integer"], False, c1_m5__onupkeyevent), 
            jr.Method("addKey_1", ["Integer"], False, c1_m6__addkey), 
            jr.Method("addKeyForRemoval_1", ["Integer"], False, c1_m7__addkeyforremoval), 
            jr.Method("isKeyForRemoval_1", ["Integer"], False, c1_m8__iskeyforremoval), 
            jr.Method("clear_0", [], False, c1_m9__clear), 
            jr.Method("removeNonAIInputGameKeyEvents_0", [], False, c1_m10__removenonaiinputgamekeyevents), 
            jr.Method("update_0", [], False, c1_m11__update), 
            jr.Method("jinit_5", ["BasicArrayList", "BasicArrayList", "BasicArrayList", "BasicArrayList", "int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

