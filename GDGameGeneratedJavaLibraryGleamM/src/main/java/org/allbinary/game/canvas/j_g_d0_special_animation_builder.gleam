// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class GD0SpecialAnimationBuilder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "objectStrings", jr.call_static("GDObjectStrings", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdGlobalsObjectsFactory", jr.call_static("GDGlobalsGDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m17__createspecialanimationimageresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.ret(jr.call_static("GD0SpecialAnimationImageResources", "getInstanceOrCreate_0", []))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "EXCEPTION_LABEL"), jr.JStr("GD0SpecialAnimationImageResources")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.ret(jr.JNull)
        jr.JNull
    })
}

fn c1_m18__createspecialanimationtouchimageresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.ret(jr.call_static("GD0SpecialAnimationTouchImageResources", "getInstanceOrCreate_0", []))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "EXCEPTION_LABEL"), jr.JStr("GD0SpecialAnimationTouchImageResources")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.ret(jr.JNull)
        jr.JNull
    })
}

fn c1_m19__createspecialanimationgdresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.ret(jr.call_static("GD0SpecialAnimationGDResources", "getInstanceOrCreate_0", []))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.ret(jr.JNull)
        jr.JNull
    })
}

fn c1_m20__createglobalspecialanimationimageresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.ret(jr.call_static("GDGlobalSpecialAnimationImageResources", "getInstanceOrCreate_0", []))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "EXCEPTION_LABEL"), jr.JStr("GDGlobalSpecialAnimationImageResources")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.ret(jr.JNull)
        jr.JNull
    })
}

fn c1_m21__createglobalsspecialanimationgdresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.ret(jr.call_static("GDGlobalsGDResources", "getInstanceOrCreate_0", []))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.ret(jr.JNull)
        jr.JNull
    })
}

fn c1_m23__build(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "PROCESS")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_temp_game_layer_util = jr.call_static("TempGameLayerUtil", "getInstance_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17114")), "process_0", [])
            let l_node_list19171 = jr.new("BasicArrayListD", [])
            let l_node_list20149 = jr.new("BasicArrayListD", [])
            let l_node_list20263 = jr.new("BasicArrayListD", [])
            let l_node_list20359 = jr.new("BasicArrayListD", [])
            let l_node_list20608 = jr.new("BasicArrayListD", [])
            let l_node_list20882 = jr.new("BasicArrayListD", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19911")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19973")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20035")), "process_0", [])
            case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "globals"), "anyKeyProcessorArray"), jr.JInt(0)), jr.JNull)) {
                True -> {
                jr.aset(jr.get_field(jr.get_field(this, "globals"), "anyKeyProcessorArray"), jr.JInt(0), jr.call_static("GameInputProcessor", "getInstance_0", []))
                Nil
            }
                False -> Nil
            }
            jr.call_static("GameInputProcessorUtil", "init_1", [jr.get_field(jr.get_field(this, "globals"), "inputProcessorArray")])
            jr.call_static("GameInputProcessorUtil", "init_1", [jr.get_field(jr.get_field(this, "globals"), "unmappedInputProcessorArray")])
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "putF_3", [jr.JStr("DepartScene - completed newCanvas is now false"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "PROCESS")])
            jr.set_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas", jr.JBool(False))
            jr.set_field(jr.get_field(jr.get_field(this, "globals"), "eventListenerInterfaceLastPoint"), "initialized", jr.JBool(True))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "PROCESS"), l_e])
            Nil
        } })], fn() { Nil })
        jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "PROCESS")])
    jr.JNull
}

fn c1_jinit22(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
        jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "START")]), "append_1", [jr.JStr(":GD0SpecialAnimationBuilder scale: ")]), "appendfloat_1", [l_scale]), "toString_0", []), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "CONSTRUCTOR")])
        Nil
        jr.set_field(jr.get_field(this, "globals"), "eventListenerInterfaceLastPoint", jr.new_with("GD0SpecialAnimationBuilder$1MouseBaseMotionGestureEventListener", this, [], []))
        jr.set_field(jr.get_field(this, "globals"), "lastPointGDNode", jr.new_with("GD0SpecialAnimationBuilder$1", this, [], [jr.JInt(-14489)]))
        jr.set_field(jr.get_field(this, "globals"), "mouseButtonGDNode_19564", jr.new_with("GD0SpecialAnimationBuilder$2", this, [], [jr.JInt(-19564)]))
        let l_external_event_nodes = jr.cell(jr.JNull)
        let l_external_layout_nodes = jr.cell(jr.JNull)
        let l_external_action_nodes = jr.cell(jr.JNull)
        let l_external_condition_nodes = jr.cell(jr.JNull)
        let l_external_other_event_nodes = jr.cell(jr.JNull)
        let l_external_object_event_nodes = jr.cell(jr.JNull)
        let l_action_nodes = jr.cell(jr.JNull)
        let l_condition_nodes = jr.cell(jr.JNull)
        let l_other_event_nodes = jr.cell(jr.JNull)
        let l_object_event_nodes = jr.cell(jr.JNull)
        let l_node_array = jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray")
        let l_size = jr.as_i(jr.alen(l_node_array))
        let l_global_image_resources = jr.call(this, "createGlobalSpecialAnimationImageResources_0", [])
        let l_image_resources = jr.call(this, "createSpecialAnimationImageResources_0", [])
        let l_touch_image_resources = jr.call(this, "createSpecialAnimationTouchImageResources_0", [])
        let l_global_resources = jr.call(this, "createGlobalsSpecialAnimationGDResources_0", [])
        let l_resources = jr.call(this, "createSpecialAnimationGDResources_0", [])
        jr.set(l_external_event_nodes, jr.call_static("GD0SpecialAnimationExternalEventGDNodes", "getInstance_0", []))
        jr.set(l_external_layout_nodes, jr.call_static("GD0SpecialAnimationExternalLayoutGDNodes", "getInstance_0", []))
        jr.set(l_external_action_nodes, jr.call_static("GD0SpecialAnimationExternalActionGDNodes", "getInstance_0", []))
        jr.set(l_external_condition_nodes, jr.call_static("GD0SpecialAnimationExternalConditionGDNodes", "getInstance_0", []))
        jr.set(l_external_other_event_nodes, jr.call_static("GD0SpecialAnimationExternalOtherEventGDNodes", "getInstance_0", []))
        jr.set(l_external_object_event_nodes, jr.call_static("GD0SpecialAnimationExternalObjectEventGDNodes", "getInstance_0", []))
        jr.set(l_action_nodes, jr.call_static("GD0SpecialAnimationActionGDNodes", "getInstance_0", []))
        jr.set(l_condition_nodes, jr.call_static("GD0SpecialAnimationConditionGDNodes", "getInstance_0", []))
        jr.set(l_other_event_nodes, jr.call_static("GD0SpecialAnimationOtherEventGDNodes", "getInstance_0", []))
        jr.set(l_object_event_nodes, jr.call_static("GD0SpecialAnimationObjectEventGDNodes", "getInstance_0", []))
        jr.try_catch(fn() {
            jr.call(jr.call_static("GD0Game0CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            jr.call(jr.call_static("GD0Game1CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            jr.call(jr.call_static("GD0Game2CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            jr.call(jr.call_static("GD0Game3CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            jr.call(jr.call_static("GD0Game4CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            jr.call(jr.call_static("GD0Game5CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            jr.call(jr.call_static("GD0Game6CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            jr.call(jr.call_static("GD0Game7CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            jr.call(jr.call_static("GD0Game8CreateInstance", "getInstance_0", []), "init_2", [l_image_resources, l_resources])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
        jr.call(this, "build_0", [])
        jr.call(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationBuilder", "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD0SpecialAnimationBuilder",
        "org.allbinary.game.canvas.GD0SpecialAnimationBuilder",
        "SpecialAnimation",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("pointFactory", jr.JNull), #("basicColorUtil", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("objectStrings", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [],
        [
            jr.Method("createSpecialAnimationImageResources_0", [], False, c1_m17__createspecialanimationimageresources), 
            jr.Method("createSpecialAnimationTouchImageResources_0", [], False, c1_m18__createspecialanimationtouchimageresources), 
            jr.Method("createSpecialAnimationGDResources_0", [], False, c1_m19__createspecialanimationgdresources), 
            jr.Method("createGlobalSpecialAnimationImageResources_0", [], False, c1_m20__createglobalspecialanimationimageresources), 
            jr.Method("createGlobalsSpecialAnimationGDResources_0", [], False, c1_m21__createglobalsspecialanimationgdresources), 
            jr.Method("build_0", [], False, c1_m23__build), 
            jr.Method("jinit_0", [], False, c1_jinit22)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0SpecialAnimationBuilder$1MouseBaseMotionGestureEventListener

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m3__onmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.method(fn() {
                    jr.try_catch(fn() {
                    case jr.truth(jr.not(jr.get_inherited(this, "GD0SpecialAnimationBuilder$1MouseBaseMotionGestureEventListener", "initialized"))) {
                        True -> {
                        jr.ret(jr.JNull)
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set_field(jr.get_field(this, "gameGlobalsFactory"), "point", jr.call(l_motion_gesture_event, "getCurrentPoint_0", []))
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "globals"), "motionEventListOfList"), jr.get_field(jr.get_field(this, "globals"), "inUseMotionEventListIndex")), "add_1", [l_motion_gesture_event])
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
                    let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                    jr.call(l_log_util, "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "PROCESS"), l_e])
                    Nil
                } })], fn() { Nil })
        jr.JNull
    })
}

fn c2_m4__onscrolledmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "globals"), "scrollingMotionEventListOfList"), jr.get_field(jr.get_field(this, "globals"), "inUseScrollingMotionEventListIndex")), "add_1", [l_motion_gesture_event])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDMotionGestureEventListener", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD0SpecialAnimationBuilder$1MouseBaseMotionGestureEventListener",
        "org.allbinary.game.canvas.GD0SpecialAnimationBuilder$1MouseBaseMotionGestureEventListener",
        "GDMotionGestureEventListener",
        [],
        False,
        [#("jouter", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("onMotionGestureEvent_1", ["MotionGestureEvent"], False, c2_m3__onmotiongestureevent), 
            jr.Method("onScrolledMotionGestureEvent_1", ["MotionGestureEvent"], False, c2_m4__onscrolledmotiongestureevent), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD0SpecialAnimationBuilder$1

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m4__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.JBool(True)
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDNode", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GD0SpecialAnimationBuilder$1",
        "org.allbinary.game.canvas.GD0SpecialAnimationBuilder$1",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull)],
        [],
        [
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m4__processmotion), 
            jr.Method("jinit_1", ["Object"], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD0SpecialAnimationBuilder$2

fn c4_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m3__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19564")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
}

fn c4_m4__processreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19564")), "processReleased_0", [])
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDNode", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GD0SpecialAnimationBuilder$2",
        "org.allbinary.game.canvas.GD0SpecialAnimationBuilder$2",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull)],
        [],
        [
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c4_m3__processmotion), 
            jr.Method("processReleased_0", [], False, c4_m4__processreleased), 
            jr.Method("jinit_1", ["Object"], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}


