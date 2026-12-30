// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class GD1SpecialAnimationConditionGDNodes

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "EMPTY_STRING", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "touchScreenFactory", jr.call_static("TouchScreenFactory", "getInstance_0", []))
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "groupLayerManagerListener", jr.call_static("GroupLayerManagerListener", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdNodes", jr.call(jr.call_static("GDNodeUtil", "getInstance_0", []), "getOrCreateInstance_1", [jr.JInt(1)]))
    jr.set_field(this, "objectStrings", jr.call_static("GDObjectStrings", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD1SpecialAnimationGDResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1SpecialAnimationConditionGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationConditionGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1SpecialAnimationConditionGDNodes", "instance", jr.new("GD1SpecialAnimationConditionGDNodes", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1SpecialAnimationConditionGDNodes", "instance")
}

fn c1_jinit26(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l__n_o_d_e__22255 = jr.new_with("GD1SpecialAnimationConditionGDNodes$1", this, [], [jr.JInt(22255)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), jr.JNull)) {
                True -> {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22255")]))
                Nil
            }
                False -> Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255"), l__n_o_d_e__22255)
            let l__n_o_d_e__22392 = jr.new_with("GD1SpecialAnimationConditionGDNodes$2", this, [], [jr.JInt(22392)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22392")), jr.JNull)) {
                True -> {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22392")]))
                Nil
            }
                False -> Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22392"), l__n_o_d_e__22392)
            let l__n_o_d_e__22429 = jr.new_with("GD1SpecialAnimationConditionGDNodes$3", this, [], [jr.JInt(22429)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429")), jr.JNull)) {
                True -> {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22429")]))
                Nil
            }
                False -> Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429"), l__n_o_d_e__22429)
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("touchScreenFactory", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("groupLayerManagerListener", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdNodes", jr.JNull), #("objectStrings", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit26)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1SpecialAnimationConditionGDNodes$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_22255", jr.JStr("Condition nodeId=N87791 - 22255 type=DepartScene parameters=,"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m3__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas")) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "logUtil"), "putF_3", [jr.get_field(this, "CONDITION_AS_STRING_22255"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "commonStrings"), "PROCESS")])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c2_m4__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c2_m5__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_22255")), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c2_m6__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c2_m7__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDNode", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes$1",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$1",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("CONDITION_AS_STRING_22255", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m3__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c2_m4__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c2_m5__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c2_m6__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c2_m7__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1SpecialAnimationConditionGDNodes$2

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_22392", jr.JStr("Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,"))
    jr.set_field(this, "released", jr.JBool(True))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m6__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "process_0", [])
    jr.JBool(True)
}

fn c3_m8__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                        case jr.truth(jr.eq(jr.call(l_motion_gesture_event, "getMotionGesture_0", []), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                        True -> {
                        jr.set_field(this, "released", jr.JBool(True))
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                        case jr.truth(jr.eq(jr.call(l_motion_gesture_event, "getMotionGesture_0", []), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                        True -> {
                        jr.set_field(this, "released", jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                        case jr.truth(jr.get_field(this, "released")) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c3_m9__processreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
                    jr.call_inherited(this, "GD1SpecialAnimationConditionGDNodes$2", "processReleasedStats_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "processReleased_0", [])
    jr.JBool(True)
}

fn c3_m10__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$2", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$2", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_22392")), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$2", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c3_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c3_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDNode", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes$2",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$2",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_22392", jr.JNull), #("released", jr.JBool(False))],
        [],
        [
            jr.Method("process_0", [], False, c3_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m8__processmotion), 
            jr.Method("processReleased_0", [], False, c3_m9__processreleased), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m10__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c3_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c3_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD1SpecialAnimationConditionGDNodes$3

fn c4_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_22429", jr.JStr("Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,"))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m5__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "logUtil"), "putF_3", [jr.get_field(this, "CONDITION_AS_STRING_22429"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "commonStrings"), "PROCESS")])
                    jr.aset(jr.get_field(jr.get_field(this, "globals"), "anyKeyProcessorArray"), jr.JInt(0), jr.new_with("GD1SpecialAnimationConditionGDNodes$4", this, [], []))
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429"), jr.new("GDNode", [jr.JInt(22429)]))
    jr.JBool(True)
}

fn c4_m6__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c4_m7__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_22429")), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c4_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c4_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDNode", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes$3",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$3",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_22429", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c4_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c4_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c4_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c4_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c4_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD1SpecialAnimationConditionGDNodes$4

fn c5_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m4__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
                            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$4", "releasedGameInputProcessor"), "process_2", [l_allbinary_layer_manager, l_key_as_integer])
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "process_0", [])
    jr.JNull
}

fn c5_m5__processreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "processReleased_0", [])
                            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$4", "releasedGameInputProcessor"), "processReleased_2", [l_allbinary_layer_manager, l_key_as_integer])
    jr.JNull
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDRGameInputProcessor", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes$4",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$4",
        "GDRGameInputProcessor",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("process_2", ["AllBinaryLayerManager", "Integer"], False, c5_m4__process), 
            jr.Method("processReleased_2", ["AllBinaryLayerManager", "Integer"], False, c5_m5__processreleased), 
            jr.Method("jinit_0", [], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}


