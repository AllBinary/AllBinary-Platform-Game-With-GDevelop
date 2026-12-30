// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDGameInputProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "gameInputStrings", jr.call_static("GameInputStrings", "getInstance_0", []))
    jr.set_field(this, "heldLetters", jr.new_array("Z", 1, [jr.JInt(26)]))
    jr.set_field(this, "currentLetters", jr.get_static("GDGameInputProcessor", "NO_LETTERS"))
    jr.set_field(this, "digitEvents", jr.call(this, "createDigitEvents_0", []))
    jr.set_field(this, "physicalSpace", jr.call_static("GameKeyEvent", "createEvent_3", [this, jr.JInt(0), jr.get_field(jr.get_static("GDGameInputProcessor", "SPACE"), "code")]))
    jr.set_field(this, "physicalControl", jr.call_static("GameKeyEvent", "createEvent_3", [this, jr.JInt(0), jr.get_field(jr.get_static("GDGameInputProcessor", "CONTROL"), "code")]))
    jr.set_field(this, "gameKeyEventList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "removalGameKeyEventList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "keyEventList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "removalKeyEventList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "playerGameInput", jr.new("PlayerInput", [jr.get_field(this, "keyEventList"), jr.get_field(this, "removalKeyEventList"), jr.get_field(this, "gameKeyEventList"), jr.get_field(this, "removalGameKeyEventList"), jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameInputProcessor", "LETTER_SCENES", jr.new("WeakHashMap", []))
    jr.set_static("GDGameInputProcessor", "NO_LETTERS", jr.new("ConcurrentLinkedQueue", []))
    jr.set_static("GDGameInputProcessor", "activeLetters", jr.get_static("GDGameInputProcessor", "NO_LETTERS"))
    jr.set_static("GDGameInputProcessor", "SPACE", jr.new("GDGameInputProcessor$PhysicalKey", [jr.JInt(32)]))
    jr.set_static("GDGameInputProcessor", "CONTROL", jr.new("GDGameInputProcessor$PhysicalKey", [jr.JInt(17)]))
    jr.set_static("GDGameInputProcessor", "RETURN", jr.new("GDGameInputProcessor$PhysicalKey", [jr.get_static("MidpCanvas", "KEY_NUM0")]))
    jr.set_static("GDGameInputProcessor", "DIGITS", jr.call_static("GDGameInputProcessor", "createDigitKeys_0", []))
    jr.JNull
}

fn c1_m7__enqueueboundletter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_letter, l_down] = jargs
    let l_letter = jr.as_i(l_letter)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.lt(l_letter, jr.JChar(65))) { True -> jr.JBool(True) False -> jr.gt(l_letter, jr.JChar(90)) }) { True -> jr.JBool(True) False -> jr.eq(jr.band(jr.get_static("GDGameInputProcessor", "boundLetters"), jr.shl(jr.JInt(1), jr.sub(l_letter, jr.JChar(65)))), jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call_static("GDGameInputProcessor", "enqueueLetter_2", [l_letter, l_down]))
        jr.JNull
    })
}

fn c1_m8__registerletterinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene] = jargs
        {
            case jr.truth(jr.not(jr.call(jr.get_static("GDGameInputProcessor", "LETTER_SCENES"), "containsKey_1", [l_scene]))) {
                True -> {
                jr.call(jr.get_static("GDGameInputProcessor", "LETTER_SCENES"), "put_2", [l_scene, jr.new("ConcurrentLinkedQueue", [])])
                Nil
            }
                False -> Nil
            }
            Nil
        }
    jr.JNull
}

fn c1_m9__enqueueletter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_letter, l_down] = jargs
    let l_letter = jr.as_i(l_letter)
    jr.method(fn() {
            let l_events = jr.get_static("GDGameInputProcessor", "activeLetters")
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_events, jr.get_static("GDGameInputProcessor", "NO_LETTERS"))) { True -> jr.JBool(True) False -> jr.lt(l_letter, jr.JChar(65)) }) { True -> jr.JBool(True) False -> jr.gt(l_letter, jr.JChar(90)) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call(l_events, "offer_1", [case jr.truth(l_down) { True -> l_letter False -> jr.neg(l_letter) }])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m12__processletters(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_globals, l_manager] = jargs
    jr.method(fn() {
            let l_events = jr.cell(jr.JNull)
            let l_polled = jr.as_i(jr.call(jr.get_field(l_globals, "instructions"), "polledLetterMask_0", []))
            {
            case jr.truth(case jr.truth(jr.ne(l_polled, jr.JInt(0))) { True -> jr.not(jr.call(jr.get_static("GDGameInputProcessor", "LETTER_SCENES"), "containsKey_1", [l_globals])) False -> jr.JBool(False) }) {
                True -> {
                jr.call_static("GDGameInputProcessor", "registerLetterInput_1", [l_globals])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.call(jr.get_static("GDGameInputProcessor", "LETTER_SCENES"), "containsKey_1", [l_globals]))) {
                True -> {
                {
                    let l_key = jr.cell(jr.as_i(jr.to_i(jr.JChar(97))))
                    jr.for_loop("", fn() { case jr.truth(jr.le(jr.get(l_key), jr.JChar(122))) { True -> jr.lt(jr.get(l_key), jr.alen(jr.get_field(l_globals, "inputProcessorArray"))) False -> jr.JBool(False) } }, fn() { jr.incr(fn() { jr.get(l_key) }, fn(jv) { jr.set(l_key, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(jr.instance_of(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), jr.get(l_key)), "GDRGameInputProcessor")) {
                        True -> {
                        jr.call_static("GDGameInputProcessor", "registerLetterInput_1", [l_globals])
                        jr.brk("")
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
            jr.set(l_events, jr.call(jr.get_static("GDGameInputProcessor", "LETTER_SCENES"), "getOrDefault_2", [l_globals, jr.get_static("GDGameInputProcessor", "NO_LETTERS")]))
            Nil
        }
            case jr.truth(jr.ne(jr.get_field(this, "currentLetters"), jr.get(l_events))) {
            True -> {
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "heldLetters"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.get_field(this, "heldLetters"), jr.get(l_i), jr.JBool(False))
                Nil
            })
                Nil
            }
            jr.set_field(this, "currentLetters", jr.get(l_events))
            Nil
        }
            False -> Nil
        }
            jr.set_static("GDGameInputProcessor", "activeLetters", jr.get(l_events))
            case jr.truth(jr.eq(jr.get(l_events), jr.get_static("GDGameInputProcessor", "NO_LETTERS"))) {
            True -> {
            jr.set_static("GDGameInputProcessor", "boundLetters", jr.as_i(jr.JInt(0)))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_edge = jr.call(jr.get(l_events), "poll_0", [])
            case jr.truth(jr.ne(l_edge, jr.JNull)) {
            True -> {
            let l_letter = jr.as_i(jr.call_static("Math", "abs_1", [l_edge]))
            jr.call(jr.get_field(l_globals, "instructions"), "key_2", [l_letter, jr.gt(l_edge, jr.JInt(0))])
            jr.aset(jr.get_field(this, "heldLetters"), jr.sub(l_letter, jr.JChar(65)), jr.gt(l_edge, jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_bindings = jr.cell(jr.as_i(l_polled))
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "heldLetters"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_code = jr.as_i(jr.add(jr.JChar(97), jr.get(l_i)))
            case jr.truth(case jr.truth(jr.ge(l_code, jr.alen(jr.get_field(l_globals, "inputProcessorArray")))) { True -> jr.JBool(True) False -> jr.not(jr.instance_of(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), l_code), "GDRGameInputProcessor")) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.compound(fn() { jr.get(l_bindings) }, fn(jv) { jr.bor(jv, jr.shl(jr.JInt(1), jr.get(l_i))) }, fn(jv) { jr.set(l_bindings, jv) })
            let l_released = case jr.truth(jr.ne(l_edge, jr.JNull)) { True -> jr.eq(l_edge, jr.neg(jr.add(jr.JChar(65), jr.get(l_i)))) False -> jr.JBool(False) }
            case jr.truth(case jr.truth(jr.not(jr.aget(jr.get_field(this, "heldLetters"), jr.get(l_i)))) { True -> jr.not(l_released) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_key = jr.cell(jr.call_static("GameKeyEvent", "createEvent_3", [this, jr.JInt(0), l_code]))
            case jr.truth(l_released) {
                True -> {
                jr.call(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), l_code), "processReleasedEvent_2", [l_manager, jr.get(l_key)])
                Nil
            }
                False -> {
                jr.call(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), l_code), "processEvent_2", [l_manager, jr.get(l_key)])
                Nil
            }
            }
            Nil
        })
            Nil
        }
            jr.set_static("GDGameInputProcessor", "boundLetters", jr.as_i(jr.get(l_bindings)))
        jr.JNull
    })
}

fn c1_m19__createdigitkeys(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_keys = jr.new_array("L", 1, [jr.JInt(10)])
        jr.aset(l_keys, jr.JInt(0), jr.get_static("GDGameInputProcessor", "RETURN"))
        {
            let l_digit = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_simple(fn() { jr.lt(jr.get(l_digit), jr.alen(l_keys)) }, fn() { jr.incr(fn() { jr.get(l_digit) }, fn(jv) { jr.set(l_digit, jv) }, 1, True) Nil }, fn() {
            jr.aset(l_keys, jr.get(l_digit), jr.new("GDGameInputProcessor$PhysicalKey", [jr.add(jr.get_static("MidpCanvas", "KEY_NUM0"), jr.get(l_digit))]))
            Nil
        })
            Nil
        }
    l_keys
}

fn c1_m20__createdigitevents(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_events = jr.new_array("L", 1, [jr.alen(jr.get_static("GDGameInputProcessor", "DIGITS"))])
        {
            let l_digit = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_digit), jr.alen(l_events)) }, fn() { jr.incr(fn() { jr.get(l_digit) }, fn(jv) { jr.set(l_digit, jv) }, 1, True) Nil }, fn() {
            jr.aset(l_events, jr.get(l_digit), jr.call_static("GameKeyEvent", "createEvent_3", [this, jr.JInt(0), jr.get_field(jr.aget(jr.get_static("GDGameInputProcessor", "DIGITS"), jr.get(l_digit)), "code")]))
            Nil
        })
            Nil
        }
    l_events
}

fn c1_m21__enqueuedigit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_digit, l_down] = jargs
    let l_digit = jr.as_i(l_digit)
    jr.call(jr.aget(jr.get_static("GDGameInputProcessor", "DIGITS"), l_digit), "enqueue_1", [l_down])
}

fn c1_m24__enqueuecontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_down] = jargs
    jr.call(jr.get_static("GDGameInputProcessor", "CONTROL"), "enqueue_1", [l_down])
}

fn c1_m25__enqueuespace(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_down] = jargs
    jr.call(jr.get_static("GDGameInputProcessor", "SPACE"), "enqueue_1", [l_down])
}

fn c1_m26__enqueuereturn(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_down] = jargs
    jr.call(jr.get_static("GDGameInputProcessor", "RETURN"), "enqueue_1", [l_down])
}

fn c1_m32__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer_manager, l_special_animation] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_special_animation, jr.call_static("SpecialAnimation", "getInstance_0", []))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_globals = jr.call(l_special_animation, "getGlobals_0", [])
            jr.call(this, "processLetters_2", [l_globals, l_allbinary_layer_manager])
            jr.call(jr.get_static("GDGameInputProcessor", "SPACE"), "process_3", [l_globals, l_allbinary_layer_manager, jr.get_field(this, "physicalSpace")])
            jr.call(jr.get_static("GDGameInputProcessor", "CONTROL"), "process_3", [l_globals, l_allbinary_layer_manager, jr.get_field(this, "physicalControl")])
            {
            let l_digit = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_digit), jr.alen(jr.get_static("GDGameInputProcessor", "DIGITS"))) }, fn() { jr.incr(fn() { jr.get(l_digit) }, fn(jv) { jr.set(l_digit, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_static("GDGameInputProcessor", "DIGITS"), jr.get(l_digit)), "process_3", [l_globals, l_allbinary_layer_manager, jr.aget(jr.get_field(this, "digitEvents"), jr.get(l_digit))])
            Nil
        })
            Nil
        }
            let l_game_key_event = jr.cell(jr.JNull)
            let l_size = jr.as_i(jr.call(jr.get_field(this, "gameKeyEventList"), "size_0", []))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_game_key_event, jr.call(jr.get_field(this, "gameKeyEventList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.get_field(l_globals, "instructions"), "key_2", [jr.call(jr.get(l_game_key_event), "getKey_0", []), jr.JBool(True)])
            jr.call(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), jr.call(jr.get(l_game_key_event), "getKey_0", [])), "processEvent_2", [l_allbinary_layer_manager, jr.get(l_game_key_event)])
            Nil
        })
            Nil
        }
            let l_size2 = jr.as_i(jr.call(jr.get_field(this, "removalGameKeyEventList"), "size_0", []))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_game_key_event, jr.call(jr.get_field(this, "removalGameKeyEventList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.get_field(l_globals, "instructions"), "key_2", [jr.call(jr.get(l_game_key_event), "getKey_0", []), jr.JBool(False)])
            jr.call(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), jr.call(jr.get(l_game_key_event), "getKey_0", [])), "processReleasedEvent_2", [l_allbinary_layer_manager, jr.get(l_game_key_event)])
            Nil
        })
            Nil
        }
            let l_key_as_integer = jr.cell(jr.JNull)
            let l_size3 = jr.as_i(jr.call(jr.get_field(this, "keyEventList"), "size_0", []))
            case jr.truth(jr.gt(l_size3, jr.JInt(0))) {
            True -> {
            jr.set(l_key_as_integer, jr.call(jr.get_field(this, "keyEventList"), "get_1", [jr.JInt(0)]))
            jr.call(jr.aget(jr.get_field(l_globals, "anyKeyProcessorArray"), jr.JInt(0)), "process_2", [l_allbinary_layer_manager, jr.get(l_key_as_integer)])
            Nil
        }
            False -> Nil
        }
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size3) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_key_as_integer, jr.call(jr.get_field(this, "keyEventList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.aget(jr.get_field(l_globals, "unmappedInputProcessorArray"), jr.call(jr.get(l_key_as_integer), "intValue_0", [])), "process_2", [l_allbinary_layer_manager, jr.get(l_key_as_integer)])
            Nil
        })
            Nil
        }
            let l_size4 = jr.as_i(jr.call(jr.get_field(this, "removalKeyEventList"), "size_0", []))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size4) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_key_as_integer, jr.call(jr.get_field(this, "removalKeyEventList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.aget(jr.get_field(l_globals, "unmappedInputProcessorArray"), jr.call(jr.get(l_key_as_integer), "intValue_0", [])), "processReleased_2", [l_allbinary_layer_manager, jr.get(l_key_as_integer)])
            Nil
        })
            Nil
        }
            jr.call(this, "processInput_1", [l_allbinary_layer_manager])
        jr.JNull
    })
}

fn c1_m33__processinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer_manager] = jargs
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "playerGameInput"), "update_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(jr.get_field(this, "gameInputStrings"), "PROCESS_INPUT")])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m34__getplayergameinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "playerGameInput")
}

fn c1_m35__getgamekeyeventlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "gameKeyEventList")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameInputProcessor",
        "org.allbinary.game.canvas.GDGameInputProcessor",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("gameInputStrings", jr.JNull), #("heldLetters", jr.JNull), #("currentLetters", jr.JNull), #("digitEvents", jr.JNull), #("physicalSpace", jr.JNull), #("physicalControl", jr.JNull), #("gameKeyEventList", jr.JNull), #("removalGameKeyEventList", jr.JNull), #("keyEventList", jr.JNull), #("removalKeyEventList", jr.JNull), #("playerGameInput", jr.JNull)],
        [#("LETTER_SCENES", jr.JNull), #("NO_LETTERS", jr.JNull), #("activeLetters", jr.JNull), #("boundLetters", jr.JInt(0)), #("SPACE", jr.JNull), #("CONTROL", jr.JNull), #("RETURN", jr.JNull), #("DIGITS", jr.JNull)],
        [
            jr.Method("enqueueBoundLetter_2", ["int", "boolean"], True, c1_m7__enqueueboundletter), 
            jr.Method("registerLetterInput_1", ["GDSceneGlobals"], True, c1_m8__registerletterinput), 
            jr.Method("enqueueLetter_2", ["int", "boolean"], True, c1_m9__enqueueletter), 
            jr.Method("processLetters_2", ["GDSceneGlobals", "AllBinaryLayerManager"], False, c1_m12__processletters), 
            jr.Method("createDigitKeys_0", [], True, c1_m19__createdigitkeys), 
            jr.Method("createDigitEvents_0", [], False, c1_m20__createdigitevents), 
            jr.Method("enqueueDigit_2", ["int", "boolean"], True, c1_m21__enqueuedigit), 
            jr.Method("enqueueControl_1", ["boolean"], True, c1_m24__enqueuecontrol), 
            jr.Method("enqueueSpace_1", ["boolean"], True, c1_m25__enqueuespace), 
            jr.Method("enqueueReturn_1", ["boolean"], True, c1_m26__enqueuereturn), 
            jr.Method("process_2", ["AllBinaryLayerManager", "Animation"], False, c1_m32__process), 
            jr.Method("processInput_1", ["AllBinaryLayerManager"], False, c1_m33__processinput), 
            jr.Method("getPlayerGameInput_0", [], False, c1_m34__getplayergameinput), 
            jr.Method("getGameKeyEventList_0", [], False, c1_m35__getgamekeyeventlist), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGameInputProcessor$PhysicalKey

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "edges", jr.new("ConcurrentLinkedQueue", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m6__enqueue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_down] = jargs
    jr.method(fn() {
                case jr.truth(jr.not(jr.get_field(this, "bound"))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                jr.call(jr.get_field(this, "edges"), "offer_1", [l_down])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c2_m7__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_globals, l_manager, l_key] = jargs
    jr.method(fn() {
                let l_has_handler = jr.instance_of(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), jr.get_field(this, "code")), "GDRGameInputProcessor")
                case jr.truth(case jr.truth(jr.not(l_has_handler)) { True -> jr.not(jr.call(jr.get_field(l_globals, "instructions"), "pollsPhysicalKey_1", [jr.get_field(this, "code")])) False -> jr.JBool(False) }) {
                True -> {
                case jr.truth(jr.get_field(this, "bound")) {
                    True -> {
                    jr.set_field(this, "bound", jr.JBool(False))
                    jr.call(jr.get_field(this, "edges"), "clear_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(this, "held", jr.JBool(False))
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                jr.set_field(this, "bound", jr.JBool(True))
                let l_edge = jr.call(jr.get_field(this, "edges"), "poll_0", [])
                case jr.truth(jr.ne(l_edge, jr.JNull)) {
                True -> {
                jr.set_field(this, "held", l_edge)
                jr.call(jr.get_field(l_globals, "instructions"), "key_2", [jr.get_field(this, "code"), jr.get_field(this, "held")])
                case jr.truth(case jr.truth(jr.not(jr.get_field(this, "held"))) { True -> l_has_handler False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), jr.get_field(this, "code")), "processReleasedEvent_2", [l_manager, l_key])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.get_field(this, "held")) { True -> l_has_handler False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.aget(jr.get_field(l_globals, "inputProcessorArray"), jr.get_field(this, "code")), "processEvent_2", [l_manager, l_key])
                Nil
            }
                False -> Nil
            }
        jr.JNull
    })
}

fn c2_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_code] = jargs
    let l_code = jr.as_i(l_code)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "code", jr.as_i(l_code))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDGameInputProcessor$PhysicalKey",
        "org.allbinary.game.canvas.GDGameInputProcessor$PhysicalKey",
        "Object",
        [],
        False,
        [#("code", jr.JInt(0)), #("edges", jr.JNull), #("bound", jr.JBool(False)), #("held", jr.JBool(False))],
        [],
        [
            jr.Method("enqueue_1", ["boolean"], False, c2_m6__enqueue), 
            jr.Method("process_3", ["GDSceneGlobals", "AllBinaryLayerManager", "GameKeyEvent"], False, c2_m7__process), 
            jr.Method("jinit_1", ["int"], False, c2_jinit5)],
        c2_jfields,
        c2_jclinit,
    )
}

