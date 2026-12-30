// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GD1BuiltIn0GDNodes

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "NODE_22250", jr.new_with("GD1BuiltIn0GDNodes$GD22250GDNode", this, [], []))
    jr.set_field(this, "NODE_22424", jr.new_with("GD1BuiltIn0GDNodes$GD22424GDNode", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1BuiltIn0GDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1BuiltIn0GDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1BuiltIn0GDNodes", "instance", jr.new("GD1BuiltIn0GDNodes", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1BuiltIn0GDNodes", "instance")
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1BuiltIn0GDNodes",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("gdObjectsFactory", jr.JNull), #("globals", jr.JNull), #("imageResources", jr.JNull), #("NODE_22250", jr.JNull), #("NODE_22424", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1BuiltIn0GDNodes$GD22250GDNode

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_22250", jr.JStr("Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m8__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "process_0", [])) {
                True -> {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "process_0", [])
                Nil
            }
                False -> Nil
            }
    jr.JBool(True)
}

fn c2_m9__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "processIndex_1", [l_index3])) {
                True -> {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "processIndex_1", [l_index3])
                Nil
            }
                False -> Nil
            }
    jr.JBool(True)
}

fn c2_m10__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -> {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -> Nil
            }
    jr.JBool(True)
}

fn c2_m11__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "processGD_1", [l_game_layer_array])) {
                True -> {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -> Nil
            }
    jr.JBool(True)
}

fn c2_m12__processreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "processReleased_0", [])) {
                True -> {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22250)])
            c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD1BuiltIn0GDNodes$GD22250GDNode",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes$GD22250GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_22250", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c2_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c2_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c2_m11__processgd), 
            jr.Method("processReleased_0", [], False, c2_m12__processreleased), 
            jr.Method("jinit_0", [], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1BuiltIn0GDNodes$GD22424GDNode

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_22424", jr.JStr("Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m8__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c3_m9__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c3_m10__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -> {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -> Nil
            }
    jr.JBool(True)
}

fn c3_m11__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429")), "processGD_1", [l_game_layer_array])) {
                True -> {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -> Nil
            }
    jr.JBool(True)
}

fn c3_m12__processreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429")), "processReleased_0", [])) {
                True -> {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22424)])
            c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GD1BuiltIn0GDNodes$GD22424GDNode",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes$GD22424GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_22424", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c3_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c3_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m11__processgd), 
            jr.Method("processReleased_0", [], False, c3_m12__processreleased), 
            jr.Method("jinit_0", [], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
    )
}


