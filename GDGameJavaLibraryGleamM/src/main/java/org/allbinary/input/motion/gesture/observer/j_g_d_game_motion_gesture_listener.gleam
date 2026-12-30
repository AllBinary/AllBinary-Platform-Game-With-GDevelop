// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameMotionGestureListener

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "gameLayerDraggedList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.get_field(jr.get_field(this, "commonStrings"), "NOT_IMPLEMENTED"), this])
    jr.JNull
}

fn c1_m7__onupmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.call(this, "onMotionGestureEvent_1", [l_ev])
    jr.JNull
}

fn c1_m8__ondownmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.call(this, "onMotionGestureEvent_1", [l_ev])
    jr.JNull
}

fn c1_m9__onleftmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.call(this, "onMotionGestureEvent_1", [l_ev])
    jr.JNull
}

fn c1_m10__onrightmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.call(this, "onMotionGestureEvent_1", [l_ev])
    jr.JNull
}

fn c1_m11__ondiagonaldownrightmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.call(this, "onMotionGestureEvent_1", [l_ev])
    jr.JNull
}

fn c1_m12__ondiagonaldownleftmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.call(this, "onMotionGestureEvent_1", [l_ev])
    jr.JNull
}

fn c1_m13__ondiagonaluprightmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.call(this, "onMotionGestureEvent_1", [l_ev])
    jr.JNull
}

fn c1_m14__ondiagonalupleftmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.call(this, "onMotionGestureEvent_1", [l_ev])
    jr.JNull
}

fn c1_m15__onscrolledmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_m16__onpressedmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
        let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
        let l_point = jr.call(l_ev, "getCurrentPoint_0", [])
        let l_size = jr.as_i(jr.call(l_all_binary_game_layer_manager, "getSize_0", []))
        let l_draggable_game_layer = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.not(jr.instance_of(jr.call(l_all_binary_game_layer_manager, "getLayerAt_1", [jr.get(l_index)]), "CollidableDestroyableDamageableLayer"))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.set(l_draggable_game_layer, jr.call(l_all_binary_game_layer_manager, "getLayerAt_1", [jr.get(l_index)]))
            case jr.truth(jr.eq(jr.call(jr.get_field(this, "gameLayerDraggedList"), "size_0", []), jr.JInt(0))) {
                True -> {
                case jr.truth(jr.get_field(jr.get(l_draggable_game_layer), "isDraggable")) {
                    True -> {
                    case jr.truth(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isInside_6", [jr.call(jr.get(l_draggable_game_layer), "getXP_0", []), jr.call(jr.get(l_draggable_game_layer), "getYP_0", []), jr.call(jr.get(l_draggable_game_layer), "getX2_0", []), jr.call(jr.get(l_draggable_game_layer), "getY2_0", []), jr.call(l_point, "getX_0", []), jr.call(l_point, "getY_0", [])])) {
                        True -> {
                        jr.set_field(jr.get(l_draggable_game_layer), "isDropped", jr.JBool(False))
                        jr.set_field(jr.get(l_draggable_game_layer), "isDragged", jr.JBool(True))
                        jr.call(jr.get_field(this, "gameLayerDraggedList"), "add_1", [jr.get(l_draggable_game_layer)])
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
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m17__released(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.try_catch(fn() {
            let l_size = jr.as_i(jr.call(jr.get_field(this, "gameLayerDraggedList"), "size_0", []))
            let l_draggable_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_draggable_game_layer, jr.call(jr.get_field(this, "gameLayerDraggedList"), "get_1", [jr.get(l_index)]))
                jr.set_field(jr.get(l_draggable_game_layer), "isDragged", jr.JBool(False))
                jr.set_field(jr.get(l_draggable_game_layer), "isDropped", jr.JBool(True))
                Nil
            })
                Nil
            }
            jr.call(jr.get_field(this, "gameLayerDraggedList"), "clear_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION_LABEL")])
            jr.call(l_string_buffer, "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [jr.call(l_ev, "getMotionGesture_0", [])])])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("release"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m18__onmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ev] = jargs
        jr.try_catch(fn() {
            let l_motion_gesture_input = jr.call(l_ev, "getMotionGesture_0", [])
            case jr.truth(jr.eq(l_motion_gesture_input, jr.get_field(jr.call_static("TouchMotionGestureFactory", "getInstance_0", []), "PRESSED"))) {
                True -> {
                jr.call(this, "onPressedMotionGestureEvent_1", [l_ev])
                Nil
            }
                False -> case jr.truth(jr.eq(l_motion_gesture_input, jr.get_field(jr.call_static("TouchMotionGestureFactory", "getInstance_0", []), "RELEASED"))) {
                True -> {
                jr.call(this, "released_1", [l_ev])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION_LABEL")])
            jr.call(l_string_buffer, "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [jr.call(l_ev, "getMotionGesture_0", [])])])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("onMotionGestureEvent"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameMotionGestureListener",
        "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener",
        "Object",
        ["MotionGestureEventListener"],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("gameLayerDraggedList", jr.JNull)],
        [],
        [
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m6__onevent), 
            jr.Method("onUpMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m7__onupmotiongestureevent), 
            jr.Method("onDownMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m8__ondownmotiongestureevent), 
            jr.Method("onLeftMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m9__onleftmotiongestureevent), 
            jr.Method("onRightMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m10__onrightmotiongestureevent), 
            jr.Method("onDiagonalDownRightMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m11__ondiagonaldownrightmotiongestureevent), 
            jr.Method("onDiagonalDownLeftMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m12__ondiagonaldownleftmotiongestureevent), 
            jr.Method("onDiagonalUpRightMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m13__ondiagonaluprightmotiongestureevent), 
            jr.Method("onDiagonalUpLeftMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m14__ondiagonalupleftmotiongestureevent), 
            jr.Method("onScrolledMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m15__onscrolledmotiongestureevent), 
            jr.Method("onPressedMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m16__onpressedmotiongestureevent), 
            jr.Method("released_1", ["MotionGestureEvent"], False, c1_m17__released), 
            jr.Method("onMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m18__onmotiongestureevent), 
            jr.Method("jinit_0", [], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

