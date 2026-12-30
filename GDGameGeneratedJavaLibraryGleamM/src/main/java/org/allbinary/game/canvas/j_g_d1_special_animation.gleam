// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "stringBuilder", jr.new("StringMaker", []))
    jr.set_field(this, "gdNodes", jr.call(jr.call_static("GDNodeUtil", "getInstance_0", []), "getOrCreateInstance_1", [jr.JInt(1)]))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "gdGlobalsSpecialAnimation", jr.call_static("GDGlobalsSpecialAnimation", "getInstance_0", []))
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "clear", jr.JBool(False))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1SpecialAnimation", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ab_canvas, l_all_binary_game_layer_manager] = jargs
        let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
        jr.set_field(l_ab_to_g_b_util, "abCanvas", l_ab_canvas)
        jr.set_field(l_ab_to_g_b_util, "allBinaryGameLayerManager", l_all_binary_game_layer_manager)
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimation", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1SpecialAnimation", "instance", jr.new("GD1SpecialAnimation", []))
            Nil
        }
            False -> {
            let l_my_instance = jr.get_static("GD1SpecialAnimation", "instance")
            jr.call(l_my_instance, "reinitInstances_0", [])
            Nil
        }
        }
    jr.get_static("GD1SpecialAnimation", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD1SpecialAnimation", "instance")
}

fn c1_m21__processmotionevents(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_motion_event_list = jr.aget(jr.get_field(jr.get_field(this, "globals"), "motionEventListOfList"), jr.get_field(jr.get_field(this, "globals"), "processingMotionEventListIndex"))
        let l_motion_event_size = jr.cell(jr.as_i(jr.call(l_motion_event_list, "size_0", [])))
        let l_motion_gesture_event = jr.cell(jr.JNull)
        let l_motion_gesture_input = jr.cell(jr.JNull)
        let l_pressed_already = jr.cell(jr.JBool(False))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.get(l_motion_event_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_motion_gesture_event, jr.call(l_motion_event_list, "get_1", [jr.get(l_index)]))
            jr.set(l_motion_gesture_input, jr.call(jr.get(l_motion_gesture_event), "getMotionGesture_0", []))
            case jr.truth(jr.eq(jr.get(l_motion_gesture_input), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                True -> {
                jr.set_field(jr.get_field(this, "globals"), "lastMotionGestureInput", jr.get(l_motion_gesture_input))
                jr.set(l_pressed_already, jr.JBool(True))
                Nil
            }
                False -> case jr.truth(jr.eq(jr.get(l_motion_gesture_input), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                True -> {
                case jr.truth(jr.get(l_pressed_already)) {
                    True -> {
                    jr.set(l_motion_event_size, jr.as_i(jr.get(l_index)))
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(jr.get_field(this, "globals"), "lastMotionGestureInput", jr.get(l_motion_gesture_input))
                Nil
            }
                False -> Nil
            }
            }
            jr.call(jr.get_field(jr.get_field(this, "globals"), "lastPointGDNode"), "processMotion_2", [jr.get(l_motion_gesture_event), jr.get_field(jr.get_field(this, "globals"), "lastMotionGestureInput")])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "mouseButtonGDNode_22392"), "processMotion_2", [jr.get(l_motion_gesture_event), jr.get_field(jr.get_field(this, "globals"), "lastMotionGestureInput")])
            case jr.truth(jr.eq(jr.get(l_motion_gesture_input), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                True -> {
                jr.call(jr.get_field(jr.get_field(this, "globals"), "mouseButtonGDNode_22392"), "processReleased_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_motion_event_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_motion_event_list, "removeAt_1", [jr.JInt(0)])
            Nil
        })
            Nil
        }
        let l_scrolling_motion_event_list = jr.aget(jr.get_field(jr.get_field(this, "globals"), "scrollingMotionEventListOfList"), jr.get_field(jr.get_field(this, "globals"), "processingMotionEventListIndex"))
        jr.set(l_motion_event_size, jr.as_i(jr.call(l_scrolling_motion_event_list, "size_0", [])))
        jr.set(l_pressed_already, jr.JBool(False))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.get(l_motion_event_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_motion_gesture_event, jr.call(l_scrolling_motion_event_list, "get_1", [jr.get(l_index)]))
            jr.set(l_motion_gesture_input, jr.call(jr.get(l_motion_gesture_event), "getMotionGesture_0", []))
            case jr.truth(jr.eq(jr.get(l_motion_gesture_input), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                True -> {
                jr.set_field(jr.get_field(this, "globals"), "lastMotionGestureInput", jr.get(l_motion_gesture_input))
                jr.set(l_pressed_already, jr.JBool(True))
                Nil
            }
                False -> case jr.truth(jr.eq(jr.get(l_motion_gesture_input), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                True -> {
                case jr.truth(jr.get(l_pressed_already)) {
                    True -> {
                    jr.set(l_motion_event_size, jr.as_i(jr.get(l_index)))
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(jr.get_field(this, "globals"), "lastScrollingMotionGestureInput", jr.get(l_motion_gesture_input))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
            Nil
        }
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_motion_event_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_scrolling_motion_event_list, "removeAt_1", [jr.JInt(0)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m22__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            jr.call(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "loop_0", [])
            case jr.truth(jr.eq(jr.get_field(jr.get_field(this, "globals"), "processingMotionEventListIndex"), jr.JInt(0))) {
                True -> {
                jr.set_field(jr.get_field(this, "globals"), "processingMotionEventListIndex", jr.as_i(jr.JInt(1)))
                jr.set_field(jr.get_field(this, "globals"), "inUseMotionEventListIndex", jr.as_i(jr.JInt(0)))
                Nil
            }
                False -> {
                jr.set_field(jr.get_field(this, "globals"), "processingMotionEventListIndex", jr.as_i(jr.JInt(0)))
                jr.set_field(jr.get_field(this, "globals"), "inUseMotionEventListIndex", jr.as_i(jr.JInt(1)))
                Nil
            }
            }
            case jr.truth(jr.eq(jr.get_field(jr.get_field(this, "globals"), "processingScrollingMotionEventListIndex"), jr.JInt(0))) {
                True -> {
                jr.set_field(jr.get_field(this, "globals"), "processingScrollingMotionEventListIndex", jr.as_i(jr.JInt(1)))
                jr.set_field(jr.get_field(this, "globals"), "inUseScrollingMotionEventListIndex", jr.as_i(jr.JInt(0)))
                Nil
            }
                False -> {
                jr.set_field(jr.get_field(this, "globals"), "processingScrollingMotionEventListIndex", jr.as_i(jr.JInt(0)))
                jr.set_field(jr.get_field(this, "globals"), "inUseScrollingMotionEventListIndex", jr.as_i(jr.JInt(1)))
                Nil
            }
            }
            jr.call(this, "processMotionEvents_0", [])
            jr.call(jr.get_field(this, "gdNodes"), "process_0", [])
            jr.call(jr.get_field(this, "gdGlobalsSpecialAnimation"), "process_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22250")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22387")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22424")), "process_0", [])
            let l_size = jr.cell(jr.as_i(jr.JInt(0)))
            case jr.truth(jr.ne(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                True -> {
                jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "size_0", [])))
                let l_game_layer = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "get_1", [jr.get(l_index)]))
                    jr.call(jr.get(l_game_layer), "process_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    jr.call(jr.get(l_game_layer), "animate_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                True -> {
                jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "size_0", [])))
                let l_game_layer = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "get_1", [jr.get(l_index)]))
                    jr.call(jr.get(l_game_layer), "process_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    jr.call(jr.get(l_game_layer), "animate_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                True -> {
                jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "size_0", [])))
                let l_game_layer = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "get_1", [jr.get(l_index)]))
                    jr.call(jr.get(l_game_layer), "process_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    jr.call(jr.get(l_game_layer), "animate_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                True -> {
                jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "size_0", [])))
                let l_game_layer = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "get_1", [jr.get(l_index)]))
                    jr.call(jr.get(l_game_layer), "process_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    jr.call(jr.get(l_game_layer), "animate_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                True -> {
                jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "size_0", [])))
                let l_game_layer = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "get_1", [jr.get(l_index)]))
                    jr.call(jr.get(l_game_layer), "process_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    jr.call(jr.get(l_game_layer), "animate_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.set_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "lastStartTime", jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime"))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimation", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimation", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimation", "commonStrings"), "PROCESS"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m23__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_basic_color_util = jr.call_static("BasicColorSetUtil", "getInstance_0", [])
        jr.call(l_basic_color_util, "setBasicColorP3_3", [l_graphics, jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), "intValue_0", [])])
        jr.call(this, "textObjectText1_2", [l_x, l_y])
        jr.call(this, "textObjectText2_2", [l_x, l_y])
        jr.call(this, "textObjectText4_2", [l_x, l_y])
        jr.call(this, "textObjectText5_2", [l_x, l_y])
    jr.JNull
}

fn c1_m24__textobjecttext1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l__title_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleRectangleList"), "size_0", []))
        case jr.truth(jr.ne(l__title_size, jr.JInt(0))) {
            True -> {
            let l__title_g_d_game_layer = jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "get_1", [jr.JInt(0)])
            let l__title_g_dobject = jr.get_field(l__title_g_d_game_layer, "gdObject")
            let l__title_x = jr.as_i(jr.add(l_x, jr.get_field(l__title_g_dobject, "xP")))
            let l__title_y = jr.as_i(jr.add(l_y, jr.get_field(l__title_g_dobject, "yP")))
            let l__title_rectangle = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [l__title_x, l__title_y]), jr.call(l__title_g_dobject, "Width_1", [jr.get_field(jr.get_field(this, "globals"), "graphics")]), jr.call(l__title_g_dobject, "Height_1", [jr.get_field(jr.get_field(this, "globals"), "graphics")])])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleRectangleList"), "add_1", [l__title_rectangle])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m25__textobjecttext2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l__instruction2_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2RectangleList"), "size_0", []))
        case jr.truth(jr.ne(l__instruction2_size, jr.JInt(0))) {
            True -> {
            let l__instruction2_g_d_game_layer = jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "get_1", [jr.JInt(0)])
            let l__instruction2_g_dobject = jr.get_field(l__instruction2_g_d_game_layer, "gdObject")
            let l__instruction2_x = jr.as_i(jr.add(l_x, jr.get_field(l__instruction2_g_dobject, "xP")))
            let l__instruction2_y = jr.as_i(jr.add(l_y, jr.get_field(l__instruction2_g_dobject, "yP")))
            let l__instruction2_rectangle = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [l__instruction2_x, l__instruction2_y]), jr.call(l__instruction2_g_dobject, "Width_1", [jr.get_field(jr.get_field(this, "globals"), "graphics")]), jr.call(l__instruction2_g_dobject, "Height_1", [jr.get_field(jr.get_field(this, "globals"), "graphics")])])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2RectangleList"), "add_1", [l__instruction2_rectangle])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m26__textobjecttext4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l__instruction1_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1RectangleList"), "size_0", []))
        case jr.truth(jr.ne(l__instruction1_size, jr.JInt(0))) {
            True -> {
            let l__instruction1_g_d_game_layer = jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "get_1", [jr.JInt(0)])
            let l__instruction1_g_dobject = jr.get_field(l__instruction1_g_d_game_layer, "gdObject")
            let l__instruction1_x = jr.as_i(jr.add(l_x, jr.get_field(l__instruction1_g_dobject, "xP")))
            let l__instruction1_y = jr.as_i(jr.add(l_y, jr.get_field(l__instruction1_g_dobject, "yP")))
            let l__instruction1_rectangle = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [l__instruction1_x, l__instruction1_y]), jr.call(l__instruction1_g_dobject, "Width_1", [jr.get_field(jr.get_field(this, "globals"), "graphics")]), jr.call(l__instruction1_g_dobject, "Height_1", [jr.get_field(jr.get_field(this, "globals"), "graphics")])])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1RectangleList"), "add_1", [l__instruction1_rectangle])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m27__textobjecttext5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l__instruction1b_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bRectangleList"), "size_0", []))
        case jr.truth(jr.ne(l__instruction1b_size, jr.JInt(0))) {
            True -> {
            let l__instruction1b_g_d_game_layer = jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "get_1", [jr.JInt(0)])
            let l__instruction1b_g_dobject = jr.get_field(l__instruction1b_g_d_game_layer, "gdObject")
            let l__instruction1b_x = jr.as_i(jr.add(l_x, jr.get_field(l__instruction1b_g_dobject, "xP")))
            let l__instruction1b_y = jr.as_i(jr.add(l_y, jr.get_field(l__instruction1b_g_dobject, "yP")))
            let l__instruction1b_rectangle = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [l__instruction1b_x, l__instruction1b_y]), jr.call(l__instruction1b_g_dobject, "Width_1", [jr.get_field(jr.get_field(this, "globals"), "graphics")]), jr.call(l__instruction1b_g_dobject, "Height_1", [jr.get_field(jr.get_field(this, "globals"), "graphics")])])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bRectangleList"), "add_1", [l__instruction1b_rectangle])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m28__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_static("BasicMotionGesturesHandler", "getInstance_0", []), "addListenerInterface_1", [jr.get_field(jr.get_field(this, "globals"), "eventListenerInterfaceLastPoint")])
        jr.call(jr.call_static("MovedMotionGesturesHandler", "getInstance_0", []), "addListenerInterface_1", [jr.get_field(jr.get_field(this, "globals"), "eventListenerInterfaceLastPoint")])
        jr.call(jr.call_static("ScrolledMotionGesturesHandler", "getInstance_0", []), "addListenerInterface_1", [jr.get_field(jr.get_field(this, "globals"), "eventListenerInterfaceLastPoint")])
        jr.call(jr.call_static("GDFormInputProcessor", "getInstance_0", []), "open_0", [])
    jr.JNull
}

fn c1_m29__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_static("GDFormInputProcessor", "getInstance_0", []), "close_0", [])
        jr.call(jr.call_static("MovedMotionGesturesHandler", "getInstance_0", []), "removeListener_1", [jr.get_field(jr.get_field(this, "globals"), "eventListenerInterfaceLastPoint")])
        jr.call(jr.call_static("BasicMotionGesturesHandler", "getInstance_0", []), "removeListener_1", [jr.get_field(jr.get_field(this, "globals"), "eventListenerInterfaceLastPoint")])
        jr.call(jr.call_static("ScrolledMotionGesturesHandler", "getInstance_0", []), "removeListener_1", [jr.get_field(jr.get_field(this, "globals"), "eventListenerInterfaceLastPoint")])
        let l_motion_event_list_of_list = jr.get_field(jr.get_field(this, "globals"), "motionEventListOfList")
        let l_size = jr.as_i(jr.alen(l_motion_event_list_of_list))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_motion_event_list = jr.aget(l_motion_event_list_of_list, jr.get(l_index))
            jr.call(l_motion_event_list, "clear_0", [])
            Nil
        })
            Nil
        }
        jr.set_field(jr.get_field(this, "globals"), "lastMotionGestureInput", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "NO_MOTION"))
    jr.JNull
}

fn c1_m30__reinitinstances(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.not(jr.get_field(this, "clear"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "globals"), "reset_0", [])
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            let l_size = jr.cell(jr.as_i(jr.JInt(0)))
            let l_game_layer = jr.cell(jr.JNull)
            jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDInstanceGDGameLayerList"), "size_0", [])))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDInstanceGDGameLayerList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.call(jr.call(jr.get(l_game_layer), "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "add_1", [jr.get(l_game_layer)])
            jr.call(jr.get_field(jr.get(l_game_layer), "gdObject"), "reset_0", [])
            jr.call(jr.get(l_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(l_all_binary_game_layer_manager, "insert_1", [jr.get(l_game_layer)])
            Nil
        })
            Nil
        }
            jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "addAllList_1", [jr.get_field(jr.get_field(this, "globals"), "BackgroundGDInstanceGDGameLayerList")])
            jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDInstanceGDGameLayerList"), "size_0", [])))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDInstanceGDGameLayerList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.call(jr.call(jr.get(l_game_layer), "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "add_1", [jr.get(l_game_layer)])
            jr.call(jr.get_field(jr.get(l_game_layer), "gdObject"), "reset_0", [])
            jr.call(jr.get(l_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(l_all_binary_game_layer_manager, "insert_1", [jr.get(l_game_layer)])
            Nil
        })
            Nil
        }
            jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "addAllList_1", [jr.get_field(jr.get_field(this, "globals"), "TitleGDInstanceGDGameLayerList")])
            jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDInstanceGDGameLayerList"), "size_0", [])))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDInstanceGDGameLayerList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.call(jr.call(jr.get(l_game_layer), "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "add_1", [jr.get(l_game_layer)])
            jr.call(jr.get_field(jr.get(l_game_layer), "gdObject"), "reset_0", [])
            jr.call(jr.get(l_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(l_all_binary_game_layer_manager, "insert_1", [jr.get(l_game_layer)])
            Nil
        })
            Nil
        }
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "addAllList_1", [jr.get_field(jr.get_field(this, "globals"), "Instruction1GDInstanceGDGameLayerList")])
            jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDInstanceGDGameLayerList"), "size_0", [])))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDInstanceGDGameLayerList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.call(jr.call(jr.get(l_game_layer), "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "add_1", [jr.get(l_game_layer)])
            jr.call(jr.get_field(jr.get(l_game_layer), "gdObject"), "reset_0", [])
            jr.call(jr.get(l_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(l_all_binary_game_layer_manager, "insert_1", [jr.get(l_game_layer)])
            Nil
        })
            Nil
        }
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "addAllList_1", [jr.get_field(jr.get_field(this, "globals"), "Instruction2GDInstanceGDGameLayerList")])
            jr.set(l_size, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDInstanceGDGameLayerList"), "size_0", [])))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDInstanceGDGameLayerList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.call(jr.call(jr.get(l_game_layer), "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "add_1", [jr.get(l_game_layer)])
            jr.call(jr.get_field(jr.get(l_game_layer), "gdObject"), "reset_0", [])
            jr.call(jr.get(l_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(l_all_binary_game_layer_manager, "insert_1", [jr.get(l_game_layer)])
            Nil
        })
            Nil
        }
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "addAllList_1", [jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDInstanceGDGameLayerList")])
            jr.call(jr.get_field(this, "builder"), "build_0", [])
            jr.call(jr.get_inherited(this, "GD1SpecialAnimation", "logUtil"), "putF_3", [jr.JStr("This layout should not be the highscore layout"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimation", "commonStrings"), "PROCESS")])
            jr.set_field(jr.get_field(this, "globals"), "highscoreSubmissionComplete", jr.JBool(False))
            jr.set_field(this, "clear", jr.JBool(False))
        jr.JNull
    })
}

fn c1_m31__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "clear", jr.JBool(True))
        jr.call(jr.call_static("GDFormInputProcessor", "getInstance_0", []), "reset_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundCacheGDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleRectangleList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleCacheGDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1RectangleList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1CacheGDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2RectangleList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2CacheGDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bRectangleList"), "clear_0", [])
        jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bCacheGDGameLayerList"), "clear_0", [])
        jr.call(jr.get_field(this, "gdNodes"), "clear_0", [])
    jr.JNull
}

fn c1_m32__getglobals(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "globals")
}

fn c1_jinit20(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDSpecialAnimation", this, [])
    c1_jfields(this)
        jr.call(jr.get_inherited(this, "GD1SpecialAnimation", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimation", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimation", "commonStrings"), "CONSTRUCTOR")])
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        jr.call(jr.get_field(this, "gdNodeStatsFactory"), "reset_0", [])
        jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstanceOrCreate_0", []))
        jr.call_static("GD1GDObjectsFactory", "getInstanceOrCreate_0", [])
        jr.set_field(this, "builder", jr.new("GD1SpecialAnimationBuilder", []))
        jr.call(jr.get_field(this, "gdNodeStatsFactory"), "log_2", [jr.get_field(this, "stringBuilder"), this])
        jr.call(jr.get_inherited(this, "GD1SpecialAnimation", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimation", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimation", "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimation",
        "org.allbinary.game.canvas.GD1SpecialAnimation",
        "GDSpecialAnimation",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("pointFactory", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("stringBuilder", jr.JNull), #("gdNodes", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("gdGlobalsSpecialAnimation", jr.JNull), #("globals", jr.JNull), #("builder", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("clear", jr.JBool(False))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_2", ["MyCanvas", "AllBinaryGameLayerManager"], True, c1_m2__getinstance), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("processMotionEvents_0", [], False, c1_m21__processmotionevents), 
            jr.Method("process_0", [], False, c1_m22__process), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m23__paint), 
            jr.Method("textObjectText1_2", ["int", "int"], False, c1_m24__textobjecttext1), 
            jr.Method("textObjectText2_2", ["int", "int"], False, c1_m25__textobjecttext2), 
            jr.Method("textObjectText4_2", ["int", "int"], False, c1_m26__textobjecttext4), 
            jr.Method("textObjectText5_2", ["int", "int"], False, c1_m27__textobjecttext5), 
            jr.Method("open_0", [], False, c1_m28__open), 
            jr.Method("close_0", [], False, c1_m29__close), 
            jr.Method("reinitInstances_0", [], False, c1_m30__reinitinstances), 
            jr.Method("reset_0", [], False, c1_m31__reset), 
            jr.Method("getGlobals_0", [], False, c1_m32__getglobals), 
            jr.Method("jinit_0", [], False, c1_jinit20)],
        c1_jfields,
        c1_jclinit,
    )
}


