// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class GD1Action1GDNodes

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "EMPTY_STRING", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "virtualKeyboardEventHandler", jr.call_static("VirtualKeyboardEventHandler", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdStrings", jr.call_static("GDStrings", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globalResources", jr.call_static("GDGlobalsGDResources", "getInstance_0", []))
    jr.set_field(this, "gdGlobalsObjectsFactory", jr.call_static("GDGlobalsGDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD1SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "halfScale", jr.as_f(jr.div(jr.get_field(this, "scale"), jr.JFloat(2.0))))
    jr.set_field(this, "scaleTouchButtons", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)])))
    jr.set_field(this, "NODE_22266", jr.new_with("GD1Action1GDNodes$GD22266GDNode", this, [], []))
    jr.set_field(this, "NODE_22338", jr.new_with("GD1Action1GDNodes$GD22338GDNode", this, [], []))
    jr.set_field(this, "NODE_22406", jr.new_with("GD1Action1GDNodes$GD22406GDNode", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1Action1GDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1Action1GDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1Action1GDNodes", "instance", jr.new("GD1Action1GDNodes", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1Action1GDNodes", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1Action1GDNodes",
        "org.allbinary.game.canvas.node.action.GD1Action1GDNodes",
        "Object",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("pointFactory", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("abeClientInformation", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("NODE_22266", jr.JNull), #("NODE_22338", jr.JNull), #("NODE_22406", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1Action1GDNodes$GD22266GDNode

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "virtualKeyboardEventHandler", jr.call_static("VirtualKeyboardEventHandler", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdStrings", jr.call_static("GDStrings", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globalResources", jr.call_static("GDGlobalsGDResources", "getInstance_0", []))
    jr.set_field(this, "gdGlobalsObjectsFactory", jr.call_static("GDGlobalsGDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD1SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_22266", jr.JStr("B: Action nodeId=N87802 - 22266 type=ModVarGlobal parameters=scoreLong,=,0,"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            jr.set_field(jr.get_field(this, "gameGlobals"), "scoreLong", jr.as_j(jr.JLong(0)))
    jr.JBool(True)
}

fn c2_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c2_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "gameGlobals"), "scoreLong", jr.as_j(jr.JLong(0)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD1Action1GDNodes$GD22266GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22266GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_22266")), this, jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22266GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c2_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c2_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c2_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22266)])
            c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD1Action1GDNodes$GD22266GDNode",
        "org.allbinary.game.canvas.node.action.GD1Action1GDNodes$GD22266GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_22266", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c2_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c2_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c2_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c2_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c2_jinit23)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1Action1GDNodes$GD22338GDNode

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "virtualKeyboardEventHandler", jr.call_static("VirtualKeyboardEventHandler", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdStrings", jr.call_static("GDStrings", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globalResources", jr.call_static("GDGlobalsGDResources", "getInstance_0", []))
    jr.set_field(this, "gdGlobalsObjectsFactory", jr.call_static("GDGlobalsGDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD1SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_22338", jr.JStr("B: Action nodeId=N87874 - 22338 type=SetX parameters=Instruction2,=,(this.gdUtil.SceneWindowWidth() / 2) - (Instruction2.Width(null) / 2),"))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__instruction2_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__instruction2_g_d_game_layer_list, "size_0", []))
                let l__instruction2_g_d_game_layer = jr.cell(jr.JNull)
                let l__instruction2 = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__instruction2_g_d_game_layer, jr.call(l__instruction2_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__instruction2, jr.get_field(jr.get(l__instruction2_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__instruction2), "setX_1", [jr.sub(jr.div(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.JInt(2)), jr.div(jr.call(jr.get(l__instruction2), "Width_1", [jr.JNull]), jr.JInt(2)))])
                    jr.call(jr.get(l__instruction2_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD1Action1GDNodes$GD22338GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22338GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_22338")), this, jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22338GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c3_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c3_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.try_catch(fn() {
                let l__instruction2_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__instruction2_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__instruction2_g_d_game_layer = jr.call(l__instruction2_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__instruction2 = jr.get_field(l__instruction2_g_d_game_layer, "gdObject")
                jr.call(l__instruction2, "setX_1", [jr.sub(jr.div(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.JInt(2)), jr.div(jr.call(l__instruction2, "Width_1", [jr.JNull]), jr.JInt(2)))])
                jr.call(l__instruction2_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD1Action1GDNodes$GD22338GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22338GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_22338")), this, jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22338GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c3_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c3_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c3_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22338)])
            c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GD1Action1GDNodes$GD22338GDNode",
        "org.allbinary.game.canvas.node.action.GD1Action1GDNodes$GD22338GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_22338", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c3_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c3_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c3_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c3_jinit23)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD1Action1GDNodes$GD22406GDNode

fn c4_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "virtualKeyboardEventHandler", jr.call_static("VirtualKeyboardEventHandler", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdStrings", jr.call_static("GDStrings", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globalResources", jr.call_static("GDGlobalsGDResources", "getInstance_0", []))
    jr.set_field(this, "gdGlobalsObjectsFactory", jr.call_static("GDGlobalsGDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD1SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_22406", jr.JStr("B: Action nodeId=N87942 - 22406 type=Scene parameters=,Phase1,yes,"))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_input_on_new_scene = jr.gt(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newDisplaybleTime"), jr.sub(jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime"), jr.JInt(250)))
                case jr.truth(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas")) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "logUtil"), "putF_3", [jr.concat(jr.get_field(jr.get_field(this, "gdStrings"), "CANVAS_NEW"), jr.get_field(this, "ACTION_AS_STRING_22406")), this, jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -> case jr.truth(l_input_on_new_scene) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "logUtil"), "putF_3", [jr.concat(jr.get_field(jr.get_field(this, "gdStrings"), "SCENE_NEW"), jr.get_field(this, "ACTION_AS_STRING_22406")), this, jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "logUtil"), "putF_3", [jr.get_field(this, "ACTION_AS_STRING_22406"), this, jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "commonStrings"), "PROCESS")])
                    jr.call(jr.call_static("PathFindingThreadPool", "getInstance_0", []), "clear_0", [])
                    let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                    let l_ab_canvas = jr.get_field(l_ab_to_g_b_util, "abCanvas")
                    jr.call(jr.call(l_ab_canvas, "getCustomCommandListener_0", []), "commandAction_2", [jr.get_field(jr.call_static("GDGameCommandFactory", "getInstance_0", []), "PHASE1_GD_LAYOUT"), jr.call_static("ProgressCanvasFactory", "getInstance_0", [])])
                    Nil
                }
                }
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_22406")), this, jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c4_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c4_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_22406")), this, jr.get_field(jr.get_inherited(this, "GD1Action1GDNodes$GD22406GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c4_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c4_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c4_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22406)])
            c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GD1Action1GDNodes$GD22406GDNode",
        "org.allbinary.game.canvas.node.action.GD1Action1GDNodes$GD22406GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_22406", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c4_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c4_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c4_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c4_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c4_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c4_jinit23)],
        c4_jfields,
        c4_jclinit,
    )
}


