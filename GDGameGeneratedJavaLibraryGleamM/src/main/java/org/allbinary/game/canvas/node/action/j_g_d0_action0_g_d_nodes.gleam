// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class(), c13_class(), c14_class(), c15_class(), c16_class(), c17_class(), c18_class(), c19_class(), c20_class(), c21_class(), c22_class(), c23_class(), c24_class(), c25_class(), c26_class(), c27_class(), c28_class(), c29_class(), c30_class(), c31_class(), c32_class(), c33_class(), c34_class(), c35_class(), c36_class(), c37_class(), c38_class(), c39_class(), c40_class(), c41_class(), c42_class(), c43_class(), c44_class(), c45_class(), c46_class(), c47_class(), c48_class(), c49_class(), c50_class(), c51_class(), c52_class(), c53_class(), c54_class(), c55_class(), c56_class(), c57_class(), c58_class(), c59_class(), c60_class(), c61_class(), c62_class()]
}

// class GD0Action0GDNodes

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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "halfScale", jr.as_f(jr.div(jr.get_field(this, "scale"), jr.JFloat(2.0))))
    jr.set_field(this, "scaleTouchButtons", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "NODE_17130", jr.new_with("GD0Action0GDNodes$GD17130GDNode", this, [], []))
    jr.set_field(this, "NODE_17144", jr.new_with("GD0Action0GDNodes$GD17144GDNode", this, [], []))
    jr.set_field(this, "NODE_17194", jr.new_with("GD0Action0GDNodes$GD17194GDNode", this, [], []))
    jr.set_field(this, "NODE_17212", jr.new_with("GD0Action0GDNodes$GD17212GDNode", this, [], []))
    jr.set_field(this, "NODE_17230", jr.new_with("GD0Action0GDNodes$GD17230GDNode", this, [], []))
    jr.set_field(this, "NODE_17284", jr.new_with("GD0Action0GDNodes$GD17284GDNode", this, [], []))
    jr.set_field(this, "NODE_17302", jr.new_with("GD0Action0GDNodes$GD17302GDNode", this, [], []))
    jr.set_field(this, "NODE_17320", jr.new_with("GD0Action0GDNodes$GD17320GDNode", this, [], []))
    jr.set_field(this, "NODE_17421", jr.new_with("GD0Action0GDNodes$GD17421GDNode", this, [], []))
    jr.set_field(this, "NODE_17484", jr.new_with("GD0Action0GDNodes$GD17484GDNode", this, [], []))
    jr.set_field(this, "NODE_17511", jr.new_with("GD0Action0GDNodes$GD17511GDNode", this, [], []))
    jr.set_field(this, "NODE_17574", jr.new_with("GD0Action0GDNodes$GD17574GDNode", this, [], []))
    jr.set_field(this, "NODE_17634", jr.new_with("GD0Action0GDNodes$GD17634GDNode", this, [], []))
    jr.set_field(this, "NODE_17864", jr.new_with("GD0Action0GDNodes$GD17864GDNode", this, [], []))
    jr.set_field(this, "NODE_17933", jr.new_with("GD0Action0GDNodes$GD17933GDNode", this, [], []))
    jr.set_field(this, "NODE_18132", jr.new_with("GD0Action0GDNodes$GD18132GDNode", this, [], []))
    jr.set_field(this, "NODE_18150", jr.new_with("GD0Action0GDNodes$GD18150GDNode", this, [], []))
    jr.set_field(this, "NODE_18264", jr.new_with("GD0Action0GDNodes$GD18264GDNode", this, [], []))
    jr.set_field(this, "NODE_18282", jr.new_with("GD0Action0GDNodes$GD18282GDNode", this, [], []))
    jr.set_field(this, "NODE_18324", jr.new_with("GD0Action0GDNodes$GD18324GDNode", this, [], []))
    jr.set_field(this, "NODE_18350", jr.new_with("GD0Action0GDNodes$GD18350GDNode", this, [], []))
    jr.set_field(this, "NODE_18362", jr.new_with("GD0Action0GDNodes$GD18362GDNode", this, [], []))
    jr.set_field(this, "NODE_18402", jr.new_with("GD0Action0GDNodes$GD18402GDNode", this, [], []))
    jr.set_field(this, "NODE_18420", jr.new_with("GD0Action0GDNodes$GD18420GDNode", this, [], []))
    jr.set_field(this, "NODE_18574", jr.new_with("GD0Action0GDNodes$GD18574GDNode", this, [], []))
    jr.set_field(this, "NODE_18592", jr.new_with("GD0Action0GDNodes$GD18592GDNode", this, [], []))
    jr.set_field(this, "NODE_18660", jr.new_with("GD0Action0GDNodes$GD18660GDNode", this, [], []))
    jr.set_field(this, "NODE_18682", jr.new_with("GD0Action0GDNodes$GD18682GDNode", this, [], []))
    jr.set_field(this, "NODE_18734", jr.new_with("GD0Action0GDNodes$GD18734GDNode", this, [], []))
    jr.set_field(this, "NODE_18752", jr.new_with("GD0Action0GDNodes$GD18752GDNode", this, [], []))
    jr.set_field(this, "NODE_18820", jr.new_with("GD0Action0GDNodes$GD18820GDNode", this, [], []))
    jr.set_field(this, "NODE_18842", jr.new_with("GD0Action0GDNodes$GD18842GDNode", this, [], []))
    jr.set_field(this, "NODE_18860", jr.new_with("GD0Action0GDNodes$GD18860GDNode", this, [], []))
    jr.set_field(this, "NODE_18993", jr.new_with("GD0Action0GDNodes$GD18993GDNode", this, [], []))
    jr.set_field(this, "NODE_19011", jr.new_with("GD0Action0GDNodes$GD19011GDNode", this, [], []))
    jr.set_field(this, "NODE_19052", jr.new_with("GD0Action0GDNodes$GD19052GDNode", this, [], []))
    jr.set_field(this, "NODE_19113", jr.new_with("GD0Action0GDNodes$GD19113GDNode", this, [], []))
    jr.set_field(this, "NODE_19190", jr.new_with("GD0Action0GDNodes$GD19190GDNode", this, [], []))
    jr.set_field(this, "NODE_19592", jr.new_with("GD0Action0GDNodes$GD19592GDNode", this, [], []))
    jr.set_field(this, "NODE_19620", jr.new_with("GD0Action0GDNodes$GD19620GDNode", this, [], []))
    jr.set_field(this, "NODE_19634", jr.new_with("GD0Action0GDNodes$GD19634GDNode", this, [], []))
    jr.set_field(this, "NODE_19833", jr.new_with("GD0Action0GDNodes$GD19833GDNode", this, [], []))
    jr.set_field(this, "NODE_20010", jr.new_with("GD0Action0GDNodes$GD20010GDNode", this, [], []))
    jr.set_field(this, "NODE_20072", jr.new_with("GD0Action0GDNodes$GD20072GDNode", this, [], []))
    jr.set_field(this, "NODE_20094", jr.new_with("GD0Action0GDNodes$GD20094GDNode", this, [], []))
    jr.set_field(this, "NODE_20182", jr.new_with("GD0Action0GDNodes$GD20182GDNode", this, [], []))
    jr.set_field(this, "NODE_20214", jr.new_with("GD0Action0GDNodes$GD20214GDNode", this, [], []))
    jr.set_field(this, "NODE_20232", jr.new_with("GD0Action0GDNodes$GD20232GDNode", this, [], []))
    jr.set_field(this, "NODE_20282", jr.new_with("GD0Action0GDNodes$GD20282GDNode", this, [], []))
    jr.set_field(this, "NODE_20310", jr.new_with("GD0Action0GDNodes$GD20310GDNode", this, [], []))
    jr.set_field(this, "NODE_20392", jr.new_with("GD0Action0GDNodes$GD20392GDNode", this, [], []))
    jr.set_field(this, "NODE_20580", jr.new_with("GD0Action0GDNodes$GD20580GDNode", this, [], []))
    jr.set_field(this, "NODE_20641", jr.new_with("GD0Action0GDNodes$GD20641GDNode", this, [], []))
    jr.set_field(this, "NODE_20673", jr.new_with("GD0Action0GDNodes$GD20673GDNode", this, [], []))
    jr.set_field(this, "NODE_20810", jr.new_with("GD0Action0GDNodes$GD20810GDNode", this, [], []))
    jr.set_field(this, "NODE_20901", jr.new_with("GD0Action0GDNodes$GD20901GDNode", this, [], []))
    jr.set_field(this, "NODE_21053", jr.new_with("GD0Action0GDNodes$GD21053GDNode", this, [], []))
    jr.set_field(this, "NODE_21100", jr.new_with("GD0Action0GDNodes$GD21100GDNode", this, [], []))
    jr.set_field(this, "NODE_21224", jr.new_with("GD0Action0GDNodes$GD21224GDNode", this, [], []))
    jr.set_field(this, "NODE_21272", jr.new_with("GD0Action0GDNodes$GD21272GDNode", this, [], []))
    jr.set_field(this, "NODE_21290", jr.new_with("GD0Action0GDNodes$GD21290GDNode", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD0Action0GDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Action0GDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD0Action0GDNodes", "instance", jr.new("GD0Action0GDNodes", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD0Action0GDNodes", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes",
        "Object",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("pointFactory", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("abeClientInformation", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("NODE_17130", jr.JNull), #("NODE_17144", jr.JNull), #("NODE_17194", jr.JNull), #("NODE_17212", jr.JNull), #("NODE_17230", jr.JNull), #("NODE_17284", jr.JNull), #("NODE_17302", jr.JNull), #("NODE_17320", jr.JNull), #("NODE_17421", jr.JNull), #("NODE_17484", jr.JNull), #("NODE_17511", jr.JNull), #("NODE_17574", jr.JNull), #("NODE_17634", jr.JNull), #("NODE_17864", jr.JNull), #("NODE_17933", jr.JNull), #("NODE_18132", jr.JNull), #("NODE_18150", jr.JNull), #("NODE_18264", jr.JNull), #("NODE_18282", jr.JNull), #("NODE_18324", jr.JNull), #("NODE_18350", jr.JNull), #("NODE_18362", jr.JNull), #("NODE_18402", jr.JNull), #("NODE_18420", jr.JNull), #("NODE_18574", jr.JNull), #("NODE_18592", jr.JNull), #("NODE_18660", jr.JNull), #("NODE_18682", jr.JNull), #("NODE_18734", jr.JNull), #("NODE_18752", jr.JNull), #("NODE_18820", jr.JNull), #("NODE_18842", jr.JNull), #("NODE_18860", jr.JNull), #("NODE_18993", jr.JNull), #("NODE_19011", jr.JNull), #("NODE_19052", jr.JNull), #("NODE_19113", jr.JNull), #("NODE_19190", jr.JNull), #("NODE_19592", jr.JNull), #("NODE_19620", jr.JNull), #("NODE_19634", jr.JNull), #("NODE_19833", jr.JNull), #("NODE_20010", jr.JNull), #("NODE_20072", jr.JNull), #("NODE_20094", jr.JNull), #("NODE_20182", jr.JNull), #("NODE_20214", jr.JNull), #("NODE_20232", jr.JNull), #("NODE_20282", jr.JNull), #("NODE_20310", jr.JNull), #("NODE_20392", jr.JNull), #("NODE_20580", jr.JNull), #("NODE_20641", jr.JNull), #("NODE_20673", jr.JNull), #("NODE_20810", jr.JNull), #("NODE_20901", jr.JNull), #("NODE_21053", jr.JNull), #("NODE_21100", jr.JNull), #("NODE_21224", jr.JNull), #("NODE_21272", jr.JNull), #("NODE_21290", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0Action0GDNodes$GD17130GDNode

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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17130", jr.JStr("B: Action nodeId=N82666 - 17130 type=ResetTimer parameters=,InvaderTimer,"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "InvaderTimerTimeDelayHelper"), "setStartTime_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "lastStartTime")])
    jr.JBool(True)
}

fn c2_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c2_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c2_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17130GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17130GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17130")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17130GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c2_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c2_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c2_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17130)])
            c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17130GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17130GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17130", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c2_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c2_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c2_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c2_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c2_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c2_jinit23)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD0Action0GDNodes$GD17144GDNode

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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17144", jr.JStr("B: Action nodeId=N82680 - 17144 type=ResetTimer parameters=,UFOTimer,"))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "UFOTimerTimeDelayHelper"), "setStartTime_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "lastStartTime")])
    jr.JBool(True)
}

fn c3_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c3_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c3_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17144GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17144GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17144")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17144GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c3_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c3_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c3_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17144)])
            c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17144GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17144GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17144", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c3_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c3_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c3_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c3_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c3_jinit23)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD0Action0GDNodes$GD17194GDNode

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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17194", jr.JStr("B: Action nodeId=N82730 - 17194 type=ModVarScene parameters=invader1Count,=,1,"))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "invader1Count", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17194GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17194GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17194")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17194GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "invader1Count", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17194GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17194GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17194")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17194GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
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
            jr.super_init("GDNode", this, [jr.JInt(17194)])
            c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17194GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17194GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17194", jr.JNull)],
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

// class GD0Action0GDNodes$GD17212GDNode

fn c5_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17212", jr.JStr("B: Action nodeId=N82748 - 17212 type=ModVarScene parameters=invader2Count,=,1,"))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "invader2Count", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17212GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17212GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17212")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17212GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c5_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c5_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "invader2Count", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17212GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17212GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17212")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17212GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c5_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c5_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c5_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17212)])
            c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17212GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17212GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17212", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c5_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c5_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c5_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c5_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c5_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c5_jinit23)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GD0Action0GDNodes$GD17230GDNode

fn c6_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17230", jr.JStr("B: Action nodeId=N82766 - 17230 type=ModVarScene parameters=invader3Count,=,1,"))
    jr.JNull
}

fn c6_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c6_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "invader3Count", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17230GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17230GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17230")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17230GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c6_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c6_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "invader3Count", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17230GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17230GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17230")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17230GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c6_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c6_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c6_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17230)])
            c6_jfields(this)
    this
}

fn c6_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17230GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17230GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17230", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c6_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c6_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c6_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c6_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c6_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c6_jinit23)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GD0Action0GDNodes$GD17284GDNode

fn c7_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17284", jr.JStr("B: Action nodeId=N82820 - 17284 type=ModVarScene parameters=enemyCount,=,24,"))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c7_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "enemyCount", jr.as_i(jr.JInt(24)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17284GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17284GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17284")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17284GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c7_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c7_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "enemyCount", jr.as_i(jr.JInt(24)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17284GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17284GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17284")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17284GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c7_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c7_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c7_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17284)])
            c7_jfields(this)
    this
}

fn c7_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17284GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17284GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17284", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c7_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c7_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c7_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c7_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c7_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c7_jinit23)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GD0Action0GDNodes$GD17302GDNode

fn c8_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17302", jr.JStr("B: Action nodeId=N82838 - 17302 type=ModVarScene parameters=bombCount,=,0,"))
    jr.JNull
}

fn c8_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c8_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "bombCount", jr.as_i(jr.JInt(0)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17302GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17302GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17302")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17302GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c8_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c8_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "bombCount", jr.as_i(jr.JInt(0)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17302GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17302GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17302")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17302GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c8_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c8_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c8_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17302)])
            c8_jfields(this)
    this
}

fn c8_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17302GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17302GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17302", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c8_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c8_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c8_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c8_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c8_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c8_jinit23)],
        c8_jfields,
        c8_jclinit,
    )
}

// class GD0Action0GDNodes$GD17320GDNode

fn c9_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17320", jr.JStr("B: Action nodeId=N82856 - 17320 type=ModVarScene parameters=BOMB_MAX,=,4,"))
    jr.JNull
}

fn c9_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c9_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(4)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17320GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17320GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17320")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17320GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c9_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c9_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(4)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17320GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17320GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17320")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17320GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c9_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c9_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c9_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17320)])
            c9_jfields(this)
    this
}

fn c9_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17320GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17320GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17320", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c9_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c9_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c9_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c9_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c9_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c9_jinit23)],
        c9_jfields,
        c9_jclinit,
    )
}

// class GD0Action0GDNodes$GD17421GDNode

fn c10_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17421", jr.JStr("B: Action nodeId=N82957 - 17421 type=SetX parameters=Left,=,0,"))
    jr.JNull
}

fn c10_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c10_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__left_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__left_g_d_game_layer_list, "size_0", []))
                let l__left_g_d_game_layer = jr.cell(jr.JNull)
                let l__left = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__left_g_d_game_layer, jr.call(l__left_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__left, jr.get_field(jr.get(l__left_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__left), "setX_1", [jr.JInt(0)])
                    jr.call(jr.get(l__left_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17421GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17421GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17421")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17421GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c10_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c10_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__left_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(10))
                let l__left = jr.get_field(l__left_g_d_game_layer, "gdObject")
                jr.call(l__left, "setX_1", [jr.JInt(0)])
                jr.call(l__left_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17421GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17421GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17421")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17421GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c10_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c10_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c10_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17421)])
            c10_jfields(this)
    this
}

fn c10_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17421GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17421GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17421", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c10_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c10_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c10_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c10_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c10_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c10_jinit23)],
        c10_jfields,
        c10_jclinit,
    )
}

// class GD0Action0GDNodes$GD17484GDNode

fn c11_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17484", jr.JStr("B: Action nodeId=N83020 - 17484 type=SetY parameters=Right,=,this.gdUtil.SceneWindowHeight() - Right.Height(null),"))
    jr.JNull
}

fn c11_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c11_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__right_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__right_g_d_game_layer_list, "size_0", []))
                let l__right_g_d_game_layer = jr.cell(jr.JNull)
                let l__right = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__right_g_d_game_layer, jr.call(l__right_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__right, jr.get_field(jr.get(l__right_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__right), "setY_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.call(jr.get(l__right), "Height_1", [jr.JNull]))])
                    jr.call(jr.get(l__right_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17484GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17484GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17484")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17484GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c11_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c11_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__right_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(11))
                let l__right = jr.get_field(l__right_g_d_game_layer, "gdObject")
                jr.call(l__right, "setY_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.call(l__right, "Height_1", [jr.JNull]))])
                jr.call(l__right_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17484GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17484GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17484")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17484GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c11_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c11_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c11_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17484)])
            c11_jfields(this)
    this
}

fn c11_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17484GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17484GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17484", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c11_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c11_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c11_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c11_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c11_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c11_jinit23)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GD0Action0GDNodes$GD17511GDNode

fn c12_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17511", jr.JStr("B: Action nodeId=N83047 - 17511 type=SetX parameters=Fire,=,this.gdUtil.SceneWindowWidth() - Fire.Width(null),"))
    jr.JNull
}

fn c12_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c12_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__fire_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__fire_g_d_game_layer_list, "size_0", []))
                let l__fire_g_d_game_layer = jr.cell(jr.JNull)
                let l__fire = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__fire_g_d_game_layer, jr.call(l__fire_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__fire, jr.get_field(jr.get(l__fire_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__fire), "setX_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.call(jr.get(l__fire), "Width_1", [jr.JNull]))])
                    jr.call(jr.get(l__fire_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17511GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17511GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17511")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17511GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c12_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c12_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__fire_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(12))
                let l__fire = jr.get_field(l__fire_g_d_game_layer, "gdObject")
                jr.call(l__fire, "setX_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.call(l__fire, "Width_1", [jr.JNull]))])
                jr.call(l__fire_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17511GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17511GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17511")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17511GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c12_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c12_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c12_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17511)])
            c12_jfields(this)
    this
}

fn c12_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17511GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17511GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17511", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c12_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c12_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c12_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c12_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c12_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c12_jinit23)],
        c12_jfields,
        c12_jclinit,
    )
}

// class GD0Action0GDNodes$GD17574GDNode

fn c13_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17574", jr.JStr("B: Action nodeId=N83110 - 17574 type=SetY parameters=Ship,=,this.gdUtil.SceneWindowHeight() - Ship.Height(null) - (this.gdUtil.SceneWindowHeight() / 10),"))
    jr.JNull
}

fn c13_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c13_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__ship_g_d_game_layer_list, "size_0", []))
                let l__ship_g_d_game_layer = jr.cell(jr.JNull)
                let l__ship = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__ship_g_d_game_layer, jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__ship, jr.get_field(jr.get(l__ship_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__ship), "setY_1", [jr.sub(jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.call(jr.get(l__ship), "Height_1", [jr.JNull])), jr.div(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.JInt(10)))])
                    jr.call(jr.get(l__ship_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17574GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17574GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17574")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17574GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c13_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c13_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__ship_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(7))
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                jr.call(l__ship, "setY_1", [jr.sub(jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.call(l__ship, "Height_1", [jr.JNull])), jr.div(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.JInt(10)))])
                jr.call(l__ship_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17574GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17574GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17574")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17574GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c13_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c13_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c13_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17574)])
            c13_jfields(this)
    this
}

fn c13_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17574GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17574GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17574", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c13_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c13_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c13_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c13_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c13_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c13_jinit23)],
        c13_jfields,
        c13_jclinit,
    )
}

// class GD0Action0GDNodes$GD17634GDNode

fn c14_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17634", jr.JStr("B: Action nodeId=N83170 - 17634 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,LandscapeBases,0,0,1,"))
    jr.JNull
}

fn c14_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c14_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_layout_g_d_nodes = jr.call_static("GD0SpecialAnimationExternalLayoutGDNodes", "getInstance_0", [])
            let l__l_a_y_o_u_t = jr.JStr("LandscapeBases")
            let l_size = jr.as_i(jr.call(jr.get_field(l_gd_layout_g_d_nodes, "layoutNameList"), "size_0", []))
            let l_key = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() {
                jr.set(l_key, jr.call(jr.get_field(l_gd_layout_g_d_nodes, "layoutNameList"), "get_1", [jr.get(l_index)]))
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.get(l_key), l__l_a_y_o_u_t]), jr.JInt(0))) {
                    True -> {
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
            let l_layout_g_d_node = jr.call(jr.get_field(l_gd_layout_g_d_nodes, "layoutGDNodeList"), "get_1", [jr.get(l_index)])
            jr.call(l_layout_g_d_node, "process_0", [])
    jr.JBool(True)
}

fn c14_m26__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.call(this, "process_0", [])
}

fn c14_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17634)])
            c14_jfields(this)
    this
}

fn c14_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17634GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17634GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17634", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c14_m25__process), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c14_m26__processgd), 
            jr.Method("jinit_0", [], False, c14_jinit23)],
        c14_jfields,
        c14_jclinit,
    )
}

// class GD0Action0GDNodes$GD17864GDNode

fn c15_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17864", jr.JStr("B: Action nodeId=N83400 - 17864 type=ResizableCapability::ResizableBehavior::SetSize parameters=Background,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,"))
    jr.JNull
}

fn c15_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c15_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l__background_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList")
                let l_size = jr.as_i(jr.call(l__background_g_d_game_layer_list, "size_0", []))
                let l__background_g_d_game_layer = jr.cell(jr.JNull)
                let l__background = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__background_g_d_game_layer, jr.call(l__background_g_d_game_layer_list, "get_1", [jr.get(l_index)]))
                    jr.set(l__background, jr.get_field(jr.get(l__background_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__background), "updateSize_2", [jr.add(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.JInt(30)), jr.add(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.JInt(30))])
                    jr.call(jr.get(l__background_g_d_game_layer), "updateSize_0", [])
                    jr.call(jr.get(l__background_g_d_game_layer), "setScalable_0", [])
                    jr.call(jr.get(l__background_g_d_game_layer), "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17864")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c15_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l__background_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList")
                let l__background_g_d_game_layer = jr.call(l__background_g_d_game_layer_list, "get_1", [l_index])
                let l__background = jr.get_field(l__background_g_d_game_layer, "gdObject")
                jr.call(l__background, "updateSize_2", [jr.add(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.JInt(30)), jr.add(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.JInt(30))])
                jr.call(l__background_g_d_game_layer, "updateSize_0", [])
                jr.call(l__background_g_d_game_layer, "setScalable_0", [])
                jr.call(l__background_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17864")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c15_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c15_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__background_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(8))
                let l__background = jr.get_field(l__background_g_d_game_layer, "gdObject")
                jr.call(l__background, "updateSize_2", [jr.add(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.JInt(30)), jr.add(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.JInt(30))])
                jr.call(l__background_g_d_game_layer, "updateSize_0", [])
                jr.call(l__background_g_d_game_layer, "setScalable_0", [])
                jr.call(l__background_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17864")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17864GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c15_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c15_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c15_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17864)])
            c15_jfields(this)
    this
}

fn c15_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17864GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17864GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17864", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c15_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c15_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c15_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c15_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c15_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c15_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c15_jinit23)],
        c15_jfields,
        c15_jclinit,
    )
}

// class GD0Action0GDNodes$GD17933GDNode

fn c16_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_17933", jr.JStr("B: Action nodeId=N83469 - 17933 type=SetX parameters=Base,+,75,"))
    jr.JNull
}

fn c16_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c16_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__base_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__base_g_d_game_layer_list, "size_0", []))
                let l__base_g_d_game_layer = jr.cell(jr.JNull)
                let l__base = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__base_g_d_game_layer, jr.call(l__base_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__base, jr.get_field(jr.get(l__base_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__base), "setX_1", [jr.add(jr.get_field(jr.get(l__base), "xP"), jr.JInt(75))])
                    jr.call(jr.get(l__base_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17933GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17933GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17933")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17933GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c16_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c16_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(19))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base, "setX_1", [jr.add(jr.get_field(l__base, "xP"), jr.JInt(75))])
                jr.call(l__base_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD17933GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17933GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17933")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD17933GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c16_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c16_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c16_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17933)])
            c16_jfields(this)
    this
}

fn c16_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD17933GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD17933GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17933", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c16_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c16_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c16_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c16_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c16_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c16_jinit23)],
        c16_jfields,
        c16_jclinit,
    )
}

// class GD0Action0GDNodes$GD18132GDNode

fn c17_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18132", jr.JStr("B: Action nodeId=N83668 - 18132 type=ModVarGlobalTxt parameters=player_hold_num0_key,=,w,"))
    jr.set_field(this, "__W", jr.JStr("w"))
    jr.JNull
}

fn c17_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c17_m26__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.set_field(jr.get_field(this, "gameGlobals"), "player_hold_num0_key", jr.get_field(this, "__W"))
    jr.JBool(True)
}

fn c17_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c17_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "gameGlobals"), "player_hold_num0_key", jr.JStr("w"))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18132GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18132GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18132")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18132GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c17_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c17_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c17_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18132)])
            c17_jfields(this)
    this
}

fn c17_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18132GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18132GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18132", jr.JNull), #("__W", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c17_m26__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c17_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c17_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c17_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c17_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c17_jinit23)],
        c17_jfields,
        c17_jclinit,
    )
}

// class GD0Action0GDNodes$GD18150GDNode

fn c18_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18150", jr.JStr("B: Action nodeId=N83686 - 18150 type=ModVarGlobalTxt parameters=player_turnright_key,=,d,"))
    jr.set_field(this, "__D", jr.JStr("d"))
    jr.JNull
}

fn c18_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c18_m26__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.set_field(jr.get_field(this, "gameGlobals"), "player_turnright_key", jr.get_field(this, "__D"))
    jr.JBool(True)
}

fn c18_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c18_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "gameGlobals"), "player_turnright_key", jr.JStr("d"))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18150GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18150GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18150")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18150GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c18_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c18_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c18_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18150)])
            c18_jfields(this)
    this
}

fn c18_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18150GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18150GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18150", jr.JNull), #("__D", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c18_m26__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c18_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c18_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c18_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c18_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c18_jinit23)],
        c18_jfields,
        c18_jclinit,
    )
}

// class GD0Action0GDNodes$GD18264GDNode

fn c19_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18264", jr.JStr("B: Action nodeId=N83800 - 18264 type=SetNumberVariable parameters=controlsTimeoutTime,=,gameTickTimeDelayHelper.startTime,"))
    jr.JNull
}

fn c19_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c19_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            jr.set_field(jr.get_field(this, "gameGlobals"), "controlsTimeoutTime", jr.as_j(jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime")))
    jr.JBool(True)
}

fn c19_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c19_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "gameGlobals"), "controlsTimeoutTime", jr.as_j(jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime")))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18264GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18264GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18264")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18264GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c19_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c19_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c19_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18264)])
            c19_jfields(this)
    this
}

fn c19_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18264GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18264GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18264", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c19_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c19_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c19_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c19_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c19_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c19_jinit23)],
        c19_jfields,
        c19_jclinit,
    )
}

// class GD0Action0GDNodes$GD18282GDNode

fn c20_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18282", jr.JStr("B: Action nodeId=N83818 - 18282 type=SetX parameters=Fire,=,this.gdUtil.SceneWindowWidth() - Fire.Width(null),"))
    jr.JNull
}

fn c20_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c20_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__fire_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__fire_g_d_game_layer_list, "size_0", []))
                let l__fire_g_d_game_layer = jr.cell(jr.JNull)
                let l__fire = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__fire_g_d_game_layer, jr.call(l__fire_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__fire, jr.get_field(jr.get(l__fire_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__fire), "setX_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.call(jr.get(l__fire), "Width_1", [jr.JNull]))])
                    jr.call(jr.get(l__fire_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18282GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18282GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18282")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18282GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c20_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c20_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.try_catch(fn() {
                let l__fire_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__fire_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__fire_g_d_game_layer = jr.call(l__fire_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__fire = jr.get_field(l__fire_g_d_game_layer, "gdObject")
                jr.call(l__fire, "setX_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.call(l__fire, "Width_1", [jr.JNull]))])
                jr.call(l__fire_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18282GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18282GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18282")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18282GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c20_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c20_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c20_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18282)])
            c20_jfields(this)
    this
}

fn c20_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18282GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18282GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18282", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c20_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c20_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c20_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c20_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c20_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c20_jinit23)],
        c20_jfields,
        c20_jclinit,
    )
}

// class GD0Action0GDNodes$GD18324GDNode

fn c21_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18324", jr.JStr("B: Action nodeId=N83860 - 18324 type=HideLayer parameters=,Overlay,"))
    jr.JNull
}

fn c21_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c21_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c21_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c21_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18324GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18324GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18324")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18324GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c21_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c21_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c21_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18324)])
            c21_jfields(this)
    this
}

fn c21_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18324GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18324GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18324", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c21_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c21_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c21_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c21_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c21_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c21_jinit23)],
        c21_jfields,
        c21_jclinit,
    )
}

// class GD0Action0GDNodes$GD18350GDNode

fn c22_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18350", jr.JStr("B: Action nodeId=N83886 - 18350 type=Hide parameters=Right,"))
    jr.JNull
}

fn c22_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c22_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList")
            let l_size2 = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
            let l_gd_game_layer = jr.cell(jr.JNull)
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                jr.set(l_gd_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index2)]))
                jr.call(jr.get(l_gd_game_layer), "setVisible_1", [jr.JBool(False)])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c22_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processIndexStats_1", [l_index3])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList")
            let l_gd_game_layer = jr.call(l_gd_game_layer_list, "get_1", [l_index3])
            jr.call(l_gd_game_layer, "setVisible_1", [jr.JBool(False)])
    jr.JBool(True)
}

fn c22_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c22_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                let l__right_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__right_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__right_g_d_game_layer = jr.call(l__right_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__right = jr.get_field(l__right_g_d_game_layer, "gdObject")
                jr.call(l__right_g_d_game_layer, "setVisible_1", [jr.JBool(False)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18350GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18350GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18350")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18350GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c22_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c22_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c22_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18350)])
            c22_jfields(this)
    this
}

fn c22_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18350GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18350GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18350", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c22_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c22_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c22_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c22_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c22_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c22_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c22_jinit23)],
        c22_jfields,
        c22_jclinit,
    )
}

// class GD0Action0GDNodes$GD18362GDNode

fn c23_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18362", jr.JStr("B: Action nodeId=N83898 - 18362 type=Hide parameters=Fire,"))
    jr.JNull
}

fn c23_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c23_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
            let l_size2 = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
            let l_gd_game_layer = jr.cell(jr.JNull)
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                jr.set(l_gd_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index2)]))
                jr.call(jr.get(l_gd_game_layer), "setVisible_1", [jr.JBool(False)])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c23_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processIndexStats_1", [l_index3])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
            let l_gd_game_layer = jr.call(l_gd_game_layer_list, "get_1", [l_index3])
            jr.call(l_gd_game_layer, "setVisible_1", [jr.JBool(False)])
    jr.JBool(True)
}

fn c23_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c23_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                let l__fire_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__fire_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__fire_g_d_game_layer = jr.call(l__fire_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__fire = jr.get_field(l__fire_g_d_game_layer, "gdObject")
                jr.call(l__fire_g_d_game_layer, "setVisible_1", [jr.JBool(False)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18362GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18362GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18362")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18362GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c23_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c23_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c23_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18362)])
            c23_jfields(this)
    this
}

fn c23_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18362GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18362GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18362", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c23_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c23_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c23_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c23_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c23_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c23_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c23_jinit23)],
        c23_jfields,
        c23_jclinit,
    )
}

// class GD0Action0GDNodes$GD18402GDNode

fn c24_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18402", jr.JStr("B: Action nodeId=N83938 - 18402 type=MettreX parameters=Invader1,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"))
    jr.JNull
}

fn c24_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c24_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__invader1_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__invader1_g_d_game_layer_list, "size_0", []))
                let l__invader1_g_d_game_layer = jr.cell(jr.JNull)
                let l__invader1 = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__invader1_g_d_game_layer, jr.call(l__invader1_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__invader1, jr.get_field(jr.get(l__invader1_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__invader1), "setX_1", [jr.add(jr.get_field(jr.get(l__invader1), "xP"), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyDirection")])))])
                    jr.call(jr.get(l__invader1_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18402GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18402GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18402")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18402GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c24_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c24_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                jr.call(l__invader1, "setX_1", [jr.add(jr.get_field(l__invader1, "xP"), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyDirection")])))])
                jr.call(l__invader1_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18402GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18402GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18402")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18402GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c24_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c24_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c24_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18402)])
            c24_jfields(this)
    this
}

fn c24_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18402GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18402GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18402", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c24_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c24_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c24_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c24_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c24_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c24_jinit23)],
        c24_jfields,
        c24_jclinit,
    )
}

// class GD0Action0GDNodes$GD18420GDNode

fn c25_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18420", jr.JStr("B: Action nodeId=N83956 - 18420 type=MettreY parameters=Invader1,=,24 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"))
    jr.JNull
}

fn c25_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c25_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__invader1_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__invader1_g_d_game_layer_list, "size_0", []))
                let l__invader1_g_d_game_layer = jr.cell(jr.JNull)
                let l__invader1 = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__invader1_g_d_game_layer, jr.call(l__invader1_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__invader1, jr.get_field(jr.get(l__invader1_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__invader1), "setY_1", [jr.add(jr.JInt(24), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyRow")])))])
                    jr.call(jr.get(l__invader1_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18420GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18420GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18420")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18420GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c25_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c25_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                jr.call(l__invader1, "setY_1", [jr.add(jr.JInt(24), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyRow")])))])
                jr.call(l__invader1_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18420GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18420GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18420")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18420GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c25_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c25_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c25_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18420)])
            c25_jfields(this)
    this
}

fn c25_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18420GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18420GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18420", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c25_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c25_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c25_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c25_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c25_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c25_jinit23)],
        c25_jfields,
        c25_jclinit,
    )
}

// class GD0Action0GDNodes$GD18574GDNode

fn c26_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18574", jr.JStr("B: Action nodeId=N84110 - 18574 type=MettreY parameters=Invader2,=,88 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"))
    jr.JNull
}

fn c26_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c26_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__invader2_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__invader2_g_d_game_layer_list, "size_0", []))
                let l__invader2_g_d_game_layer = jr.cell(jr.JNull)
                let l__invader2 = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__invader2_g_d_game_layer, jr.call(l__invader2_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__invader2, jr.get_field(jr.get(l__invader2_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__invader2), "setY_1", [jr.add(jr.JInt(88), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyRow")])))])
                    jr.call(jr.get(l__invader2_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18574GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18574GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18574")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18574GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c26_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c26_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
                let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
                jr.call(l__invader2, "setY_1", [jr.add(jr.JInt(88), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyRow")])))])
                jr.call(l__invader2_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18574GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18574GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18574")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18574GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c26_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c26_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c26_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18574)])
            c26_jfields(this)
    this
}

fn c26_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18574GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18574GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18574", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c26_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c26_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c26_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c26_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c26_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c26_jinit23)],
        c26_jfields,
        c26_jclinit,
    )
}

// class GD0Action0GDNodes$GD18592GDNode

fn c27_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18592", jr.JStr("B: Action nodeId=N84128 - 18592 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),"))
    jr.JNull
}

fn c27_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c27_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "randomValue", jr.as_i(jr.call(jr.get_field(this, "gdUtil"), "Random_1", [jr.JInt(30)])))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18592GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18592GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18592")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18592GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c27_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c27_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
                let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
                jr.set_field(jr.get_field(this, "globals"), "randomValue", jr.as_i(jr.call(jr.get_field(this, "gdUtil"), "Random_1", [jr.JInt(30)])))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18592GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18592GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18592")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18592GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c27_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c27_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c27_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18592)])
            c27_jfields(this)
    this
}

fn c27_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18592GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18592GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18592", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c27_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c27_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c27_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c27_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c27_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c27_jinit23)],
        c27_jfields,
        c27_jclinit,
    )
}

// class GD0Action0GDNodes$GD18660GDNode

fn c28_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18660", jr.JStr("B: Action nodeId=N84196 - 18660 type=Create parameters=,Bomb,Invader2.X() + (Invader2.Width(null) / 2),Invader2.Y(),,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c28_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c28_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
            let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader2, "X_0", []), jr.div(jr.call(l__invader2, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader2, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
            jr.call(this, "processEnd_0", [])
    jr.JBool(True)
}

fn c28_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
            let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader2, "X_0", []), jr.div(jr.call(l__invader2, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader2, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
    jr.JBool(True)
}

fn c28_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
            jr.call_super("GDNode", this, "processCreateStats_1", [l_gd_object])
            let l_string_builder = jr.new("StringMaker", [])
            let l__bomb_g_d_game_layer = jr.cell(jr.JNull)
            case jr.truth(jr.lt(jr.call(jr.get_field(jr.get_field(this, "globals"), "BombCacheGDGameLayerList"), "size_0", []), jr.JInt(1))) {
                True -> {
                case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16)), jr.get_static("Integer", "MAX_VALUE"))) {
                    True -> {
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16), jr.JInt(0))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l__bomb_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "resources"), "BombGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [jr.to_i(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16)))]), "toString_0", []), l_gd_object, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16), jr.add(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16)), jr.JInt(1)))
                Nil
            }
                False -> {
                jr.set(l__bomb_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BombCacheGDGameLayerList"), "removeAt_1", [jr.JInt(0)]))
                jr.call(jr.get(l__bomb_g_d_game_layer), "setGDObject_1", [l_gd_object])
                Nil
            }
            }
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(16), jr.get(l__bomb_g_d_game_layer))
            jr.call(jr.get(l__bomb_g_d_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList"), "add_1", [jr.get(l__bomb_g_d_game_layer)])
            jr.set_field(this, "createdGameLayer", jr.get(l__bomb_g_d_game_layer))
    jr.JBool(False)
}

fn c28_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c28_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
            let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader2, "X_0", []), jr.div(jr.call(l__invader2, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader2, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
    jr.JBool(False)
}

fn c28_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
                let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
                let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
                jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader2, "X_0", []), jr.div(jr.call(l__invader2, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader2, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bomb])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18660GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18660GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18660")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18660GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c28_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c28_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c28_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processEndStats_0", [])
            case jr.truth(jr.ne(jr.get_field(this, "createdGameLayer"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                True -> {
                let l__bomb_g_d_game_layer = jr.get_field(this, "createdGameLayer")
                jr.call(l__bomb_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__bomb_g_d_game_layer])
                Nil
            }
                False -> {
                Nil
            }
            }
    jr.JNull
}

fn c28_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18660)])
            c28_jfields(this)
    this
}

fn c28_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18660GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18660GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18660", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c28_m25__process), 
            jr.Method("processCreate_0", [], False, c28_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c28_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c28_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c28_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c28_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c28_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c28_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c28_m34__processend), 
            jr.Method("jinit_0", [], False, c28_jinit23)],
        c28_jfields,
        c28_jclinit,
    )
}

// class GD0Action0GDNodes$GD18682GDNode

fn c29_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18682", jr.JStr("B: Action nodeId=N84218 - 18682 type=ModVarScene parameters=bombCount,+,1,"))
    jr.JNull
}

fn c29_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c29_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18682GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18682GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18682")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18682GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c29_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c29_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
                let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18682GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18682GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18682")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18682GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c29_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c29_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c29_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18682)])
            c29_jfields(this)
    this
}

fn c29_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18682GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18682GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18682", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c29_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c29_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c29_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c29_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c29_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c29_jinit23)],
        c29_jfields,
        c29_jclinit,
    )
}

// class GD0Action0GDNodes$GD18734GDNode

fn c30_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18734", jr.JStr("B: Action nodeId=N84270 - 18734 type=MettreY parameters=Invader3,=,152 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"))
    jr.JNull
}

fn c30_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c30_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__invader3_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__invader3_g_d_game_layer_list, "size_0", []))
                let l__invader3_g_d_game_layer = jr.cell(jr.JNull)
                let l__invader3 = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__invader3_g_d_game_layer, jr.call(l__invader3_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__invader3, jr.get_field(jr.get(l__invader3_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__invader3), "setY_1", [jr.add(jr.JInt(152), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyRow")])))])
                    jr.call(jr.get(l__invader3_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18734GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18734GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18734")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18734GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c30_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c30_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
                let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
                jr.call(l__invader3, "setY_1", [jr.add(jr.JInt(152), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyRow")])))])
                jr.call(l__invader3_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18734GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18734GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18734")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18734GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c30_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c30_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c30_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18734)])
            c30_jfields(this)
    this
}

fn c30_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18734GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18734GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18734", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c30_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c30_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c30_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c30_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c30_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c30_jinit23)],
        c30_jfields,
        c30_jclinit,
    )
}

// class GD0Action0GDNodes$GD18752GDNode

fn c31_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18752", jr.JStr("B: Action nodeId=N84288 - 18752 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),"))
    jr.JNull
}

fn c31_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c31_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "randomValue", jr.as_i(jr.call(jr.get_field(this, "gdUtil"), "Random_1", [jr.JInt(30)])))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18752GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18752GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18752")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18752GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c31_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c31_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
                let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
                jr.set_field(jr.get_field(this, "globals"), "randomValue", jr.as_i(jr.call(jr.get_field(this, "gdUtil"), "Random_1", [jr.JInt(30)])))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18752GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18752GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18752")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18752GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c31_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c31_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c31_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18752)])
            c31_jfields(this)
    this
}

fn c31_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18752GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18752GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18752", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c31_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c31_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c31_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c31_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c31_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c31_jinit23)],
        c31_jfields,
        c31_jclinit,
    )
}

// class GD0Action0GDNodes$GD18820GDNode

fn c32_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18820", jr.JStr("B: Action nodeId=N84356 - 18820 type=Create parameters=,Bomb,Invader3.X() + (Invader3.Width(null) / 2),Invader3.Y(),,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c32_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c32_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
            let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader3, "X_0", []), jr.div(jr.call(l__invader3, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader3, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
            jr.call(this, "processEnd_0", [])
    jr.JBool(True)
}

fn c32_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
            let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader3, "X_0", []), jr.div(jr.call(l__invader3, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader3, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
    jr.JBool(True)
}

fn c32_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
            jr.call_super("GDNode", this, "processCreateStats_1", [l_gd_object])
            let l_string_builder = jr.new("StringMaker", [])
            let l__bomb_g_d_game_layer = jr.cell(jr.JNull)
            case jr.truth(jr.lt(jr.call(jr.get_field(jr.get_field(this, "globals"), "BombCacheGDGameLayerList"), "size_0", []), jr.JInt(1))) {
                True -> {
                case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16)), jr.get_static("Integer", "MAX_VALUE"))) {
                    True -> {
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16), jr.JInt(0))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l__bomb_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "resources"), "BombGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [jr.to_i(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16)))]), "toString_0", []), l_gd_object, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16), jr.add(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(16)), jr.JInt(1)))
                Nil
            }
                False -> {
                jr.set(l__bomb_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BombCacheGDGameLayerList"), "removeAt_1", [jr.JInt(0)]))
                jr.call(jr.get(l__bomb_g_d_game_layer), "setGDObject_1", [l_gd_object])
                Nil
            }
            }
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(16), jr.get(l__bomb_g_d_game_layer))
            jr.call(jr.get(l__bomb_g_d_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList"), "add_1", [jr.get(l__bomb_g_d_game_layer)])
            jr.set_field(this, "createdGameLayer", jr.get(l__bomb_g_d_game_layer))
    jr.JBool(False)
}

fn c32_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c32_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
            let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader3, "X_0", []), jr.div(jr.call(l__invader3, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader3, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
    jr.JBool(False)
}

fn c32_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
                let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
                let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
                jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader3, "X_0", []), jr.div(jr.call(l__invader3, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader3, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bomb])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18820GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18820GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18820")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18820GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c32_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c32_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c32_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processEndStats_0", [])
            case jr.truth(jr.ne(jr.get_field(this, "createdGameLayer"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                True -> {
                let l__bomb_g_d_game_layer = jr.get_field(this, "createdGameLayer")
                jr.call(l__bomb_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__bomb_g_d_game_layer])
                Nil
            }
                False -> {
                Nil
            }
            }
    jr.JNull
}

fn c32_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18820)])
            c32_jfields(this)
    this
}

fn c32_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18820GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18820GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18820", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c32_m25__process), 
            jr.Method("processCreate_0", [], False, c32_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c32_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c32_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c32_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c32_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c32_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c32_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c32_m34__processend), 
            jr.Method("jinit_0", [], False, c32_jinit23)],
        c32_jfields,
        c32_jclinit,
    )
}

// class GD0Action0GDNodes$GD18842GDNode

fn c33_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18842", jr.JStr("B: Action nodeId=N84378 - 18842 type=ModVarScene parameters=bombCount,+,1,"))
    jr.JNull
}

fn c33_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c33_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18842GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18842GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18842")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18842GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c33_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c33_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
                let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18842GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18842GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18842")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18842GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c33_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c33_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c33_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18842)])
            c33_jfields(this)
    this
}

fn c33_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18842GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18842GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18842", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c33_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c33_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c33_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c33_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c33_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c33_jinit23)],
        c33_jfields,
        c33_jclinit,
    )
}

// class GD0Action0GDNodes$GD18860GDNode

fn c34_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18860", jr.JStr("B: Action nodeId=N84396 - 18860 type=PlaySoundOnChannel parameters=,bomb_laserretro_003.ogg,3,30,100,,"))
    jr.JNull
}

fn c34_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c34_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_sound = jr.call_static("GDBombLaserretro003Sound", "getInstance_0", [])
                let l_player = jr.call(l_sound, "getPlayerP_0", [])
                let l_left_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_right_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_volume = jr.as_i(jr.JInt(100))
                jr.set(l_left_volume, jr.as_i(l_volume))
                jr.set(l_right_volume, jr.as_i(l_volume))
                jr.call(l_player, "setVolume_2", [jr.get(l_left_volume), jr.get(l_right_volume)])
                case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(3)), "contains_1", [l_sound]))) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(3)), "add_1", [l_sound])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_player, "start_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18860GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_18860"), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18860GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c34_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c34_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c34_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18860GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18860GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18860")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18860GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c34_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c34_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c34_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18860)])
            c34_jfields(this)
    this
}

fn c34_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18860GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18860GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18860", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c34_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c34_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c34_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c34_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c34_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c34_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c34_jinit23)],
        c34_jfields,
        c34_jclinit,
    )
}

// class GD0Action0GDNodes$GD18993GDNode

fn c35_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_18993", jr.JStr("B: Action nodeId=N84529 - 18993 type=ModVarScene parameters=enemyDirection,=,1,"))
    jr.JNull
}

fn c35_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c35_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "enemyDirection", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18993GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18993GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18993")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18993GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c35_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c35_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.set_field(jr.get_field(this, "globals"), "enemyDirection", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD18993GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18993GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18993")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD18993GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c35_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c35_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c35_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18993)])
            c35_jfields(this)
    this
}

fn c35_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD18993GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD18993GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18993", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c35_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c35_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c35_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c35_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c35_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c35_jinit23)],
        c35_jfields,
        c35_jclinit,
    )
}

// class GD0Action0GDNodes$GD19011GDNode

fn c36_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_19011", jr.JStr("B: Action nodeId=N84547 - 19011 type=ModVarScene parameters=enemyRow,+,1,"))
    jr.JNull
}

fn c36_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c36_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "enemyRow") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "enemyRow", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19011GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19011GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19011")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19011GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c36_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c36_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "enemyRow") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "enemyRow", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19011GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19011GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19011")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19011GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c36_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c36_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c36_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19011)])
            c36_jfields(this)
    this
}

fn c36_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD19011GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD19011GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19011", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c36_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c36_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c36_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c36_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c36_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c36_jinit23)],
        c36_jfields,
        c36_jclinit,
    )
}

// class GD0Action0GDNodes$GD19052GDNode

fn c37_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_19052", jr.JStr("B: Action nodeId=N84588 - 19052 type=ModVarScene parameters=delayNominator,-,100,"))
    jr.JNull
}

fn c37_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c37_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "delayNominator") }, fn(jv) { jr.sub(jv, jr.JInt(100)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "delayNominator", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19052GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19052GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19052")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19052GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c37_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c37_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "delayNominator") }, fn(jv) { jr.sub(jv, jr.JInt(100)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "delayNominator", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19052GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19052GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19052")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19052GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c37_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c37_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c37_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19052)])
            c37_jfields(this)
    this
}

fn c37_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD19052GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD19052GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19052", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c37_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c37_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c37_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c37_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c37_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c37_jinit23)],
        c37_jfields,
        c37_jclinit,
    )
}

// class GD0Action0GDNodes$GD19113GDNode

fn c38_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_19113", jr.JStr("B: Action nodeId=N84649 - 19113 type=ModVarScene parameters=enemyRow,+,1,"))
    jr.JNull
}

fn c38_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c38_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "enemyRow") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "enemyRow", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19113GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19113GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19113")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19113GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c38_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c38_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "enemyRow") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "enemyRow", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19113GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19113GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19113")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19113GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c38_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c38_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c38_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19113)])
            c38_jfields(this)
    this
}

fn c38_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD19113GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD19113GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19113", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c38_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c38_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c38_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c38_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c38_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c38_jinit23)],
        c38_jfields,
        c38_jclinit,
    )
}

// class GD0Action0GDNodes$GD19190GDNode

fn c39_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_19190", jr.JStr("B: Action nodeId=N84726 - 19190 type=Delete parameters=Base,,"))
    jr.JNull
}

fn c39_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c39_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "BaseRemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__base_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__base_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(19), jr.get(l__base_g_d_game_layer))
                jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            })
                Nil
            }
            jr.call(l_gd_game_layer_remove_list, "clear_0", [])
    jr.JBool(True)
}

fn c39_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c39_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19190GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19190GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19190")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19190GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c39_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19190GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19190GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19190")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19190GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c39_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c39_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c39_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19190)])
            c39_jfields(this)
    this
}

fn c39_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD19190GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD19190GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19190", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c39_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c39_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c39_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c39_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c39_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c39_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c39_jinit23)],
        c39_jfields,
        c39_jclinit,
    )
}

// class GD0Action0GDNodes$GD19592GDNode

fn c40_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_19592", jr.JStr("B: Action nodeId=N85128 - 19592 type=Show parameters=Left,,"))
    jr.JNull
}

fn c40_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c40_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList")
            let l_size2 = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
            let l_gd_game_layer = jr.cell(jr.JNull)
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                jr.set(l_gd_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index2)]))
                jr.call(jr.get(l_gd_game_layer), "setVisible_1", [jr.JBool(True)])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c40_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processIndexStats_1", [l_index3])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList")
            let l_gd_game_layer = jr.call(l_gd_game_layer_list, "get_1", [l_index3])
            jr.call(l_gd_game_layer, "setVisible_1", [jr.JBool(True)])
    jr.JBool(True)
}

fn c40_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c40_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                let l__left_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__left_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__left_g_d_game_layer = jr.call(l__left_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__left = jr.get_field(l__left_g_d_game_layer, "gdObject")
                jr.call(l__left_g_d_game_layer, "setVisible_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19592GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19592GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19592")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19592GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c40_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c40_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c40_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19592)])
            c40_jfields(this)
    this
}

fn c40_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD19592GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD19592GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19592", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c40_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c40_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c40_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c40_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c40_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c40_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c40_jinit23)],
        c40_jfields,
        c40_jclinit,
    )
}

// class GD0Action0GDNodes$GD19620GDNode

fn c41_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_19620", jr.JStr("B: Action nodeId=N85156 - 19620 type=Show parameters=Fire,,"))
    jr.JNull
}

fn c41_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c41_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
            let l_size2 = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
            let l_gd_game_layer = jr.cell(jr.JNull)
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                jr.set(l_gd_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index2)]))
                jr.call(jr.get(l_gd_game_layer), "setVisible_1", [jr.JBool(True)])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c41_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processIndexStats_1", [l_index3])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
            let l_gd_game_layer = jr.call(l_gd_game_layer_list, "get_1", [l_index3])
            jr.call(l_gd_game_layer, "setVisible_1", [jr.JBool(True)])
    jr.JBool(True)
}

fn c41_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c41_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                let l__fire_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__fire_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__fire_g_d_game_layer = jr.call(l__fire_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__fire = jr.get_field(l__fire_g_d_game_layer, "gdObject")
                jr.call(l__fire_g_d_game_layer, "setVisible_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19620GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19620GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19620")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19620GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c41_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c41_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c41_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19620)])
            c41_jfields(this)
    this
}

fn c41_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD19620GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD19620GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19620", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c41_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c41_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c41_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c41_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c41_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c41_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c41_jinit23)],
        c41_jfields,
        c41_jclinit,
    )
}

// class GD0Action0GDNodes$GD19634GDNode

fn c42_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_19634", jr.JStr("B: Action nodeId=N85170 - 19634 type=SetNumberVariable parameters=controlsTimeoutTime,=,gameTickTimeDelayHelper.startTime,"))
    jr.JNull
}

fn c42_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c42_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            jr.set_field(jr.get_field(this, "gameGlobals"), "controlsTimeoutTime", jr.as_j(jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime")))
    jr.JBool(True)
}

fn c42_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c42_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "gameGlobals"), "controlsTimeoutTime", jr.as_j(jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime")))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19634GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19634GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19634")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19634GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c42_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c42_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c42_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19634)])
            c42_jfields(this)
    this
}

fn c42_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD19634GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD19634GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19634", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c42_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c42_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c42_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c42_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c42_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c42_jinit23)],
        c42_jfields,
        c42_jclinit,
    )
}

// class GD0Action0GDNodes$GD19833GDNode

fn c43_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_19833", jr.JStr("B: Action nodeId=N85369 - 19833 type=Create parameters=,Bullet,Ship.X() + (Ship.Width(null) / 2) - 4,Ship.Y(),,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c43_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c43_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processStats_0", [])
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l__bullet = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BulletGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")])
                jr.call(l__bullet, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.sub(jr.add(jr.call(l__ship, "X_0", []), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2))), jr.JInt(4)), jr.call(l__ship, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bullet])
                jr.call(this, "processEnd_0", [])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c43_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processStats_0", [])
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l__bullet = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BulletGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")])
                jr.call(l__bullet, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.sub(jr.add(jr.call(l__ship, "X_0", []), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2))), jr.JInt(4)), jr.call(l__ship, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bullet])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c43_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
            jr.call_super("GDNode", this, "processCreateStats_1", [l_gd_object])
            let l_string_builder = jr.new("StringMaker", [])
            let l__bullet_g_d_game_layer = jr.cell(jr.JNull)
            case jr.truth(jr.lt(jr.call(jr.get_field(jr.get_field(this, "globals"), "BulletCacheGDGameLayerList"), "size_0", []), jr.JInt(1))) {
                True -> {
                case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9)), jr.get_static("Integer", "MAX_VALUE"))) {
                    True -> {
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9), jr.JInt(0))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l__bullet_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "resources"), "BulletGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [jr.to_i(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9)))]), "toString_0", []), l_gd_object, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9), jr.add(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9)), jr.JInt(1)))
                Nil
            }
                False -> {
                jr.set(l__bullet_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BulletCacheGDGameLayerList"), "removeAt_1", [jr.JInt(0)]))
                jr.call(jr.get(l__bullet_g_d_game_layer), "setGDObject_1", [l_gd_object])
                Nil
            }
            }
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), jr.get(l__bullet_g_d_game_layer))
            jr.call(jr.get(l__bullet_g_d_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList"), "add_1", [jr.get(l__bullet_g_d_game_layer)])
            jr.set_field(this, "createdGameLayer", jr.get(l__bullet_g_d_game_layer))
    jr.JBool(False)
}

fn c43_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c43_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l__bullet = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BulletGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")])
                jr.call(l__bullet, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.sub(jr.add(jr.call(l__ship, "X_0", []), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2))), jr.JInt(4)), jr.call(l__ship, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bullet])
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c43_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l__bullet = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BulletGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")])
                jr.call(l__bullet, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.sub(jr.add(jr.call(l__ship, "X_0", []), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2))), jr.JInt(4)), jr.call(l__ship, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bullet])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD19833GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19833GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19833")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD19833GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c43_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c43_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c43_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processEndStats_0", [])
            case jr.truth(jr.ne(jr.get_field(this, "createdGameLayer"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                True -> {
                let l__bullet_g_d_game_layer = jr.get_field(this, "createdGameLayer")
                jr.call(l__bullet_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__bullet_g_d_game_layer])
                Nil
            }
                False -> {
                Nil
            }
            }
    jr.JNull
}

fn c43_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19833)])
            c43_jfields(this)
    this
}

fn c43_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD19833GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD19833GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19833", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c43_m25__process), 
            jr.Method("processCreate_0", [], False, c43_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c43_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c43_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c43_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c43_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c43_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c43_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c43_m34__processend), 
            jr.Method("jinit_0", [], False, c43_jinit23)],
        c43_jfields,
        c43_jclinit,
    )
}

// class GD0Action0GDNodes$GD20010GDNode

fn c44_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20010", jr.JStr("B: Action nodeId=N85546 - 20010 type=MettreX parameters=Ship,+,180 * this.gdUtil.TimeDelta(),"))
    jr.JNull
}

fn c44_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c44_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__ship_g_d_game_layer_list, "size_0", []))
                let l__ship_g_d_game_layer = jr.cell(jr.JNull)
                let l__ship = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__ship_g_d_game_layer, jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__ship, jr.get_field(jr.get(l__ship_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__ship), "setX_1", [jr.add(jr.to_d(jr.get_field(jr.get(l__ship), "xP")), jr.mul(jr.JDouble(180.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])))])
                    jr.call(jr.get(l__ship_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20010GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20010GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20010")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20010GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c44_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c44_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.try_catch(fn() {
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                jr.call(l__ship, "setX_1", [jr.add(jr.to_d(jr.get_field(l__ship, "xP")), jr.mul(jr.JDouble(180.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])))])
                jr.call(l__ship_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20010GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20010GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20010")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20010GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c44_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c44_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c44_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20010)])
            c44_jfields(this)
    this
}

fn c44_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20010GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20010GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20010", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c44_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c44_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c44_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c44_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c44_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c44_jinit23)],
        c44_jfields,
        c44_jclinit,
    )
}

// class GD0Action0GDNodes$GD20072GDNode

fn c45_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20072", jr.JStr("B: Action nodeId=N85608 - 20072 type=Create parameters=,Bullet,Ship.X() + (Ship.Width(null) / 2) - 4,Ship.Y(),,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c45_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c45_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processStats_0", [])
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l__bullet = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BulletGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")])
                jr.call(l__bullet, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.sub(jr.add(jr.call(l__ship, "X_0", []), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2))), jr.JInt(4)), jr.call(l__ship, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bullet])
                jr.call(this, "processEnd_0", [])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c45_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processStats_0", [])
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l__bullet = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BulletGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")])
                jr.call(l__bullet, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.sub(jr.add(jr.call(l__ship, "X_0", []), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2))), jr.JInt(4)), jr.call(l__ship, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bullet])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c45_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
            jr.call_super("GDNode", this, "processCreateStats_1", [l_gd_object])
            let l_string_builder = jr.new("StringMaker", [])
            let l__bullet_g_d_game_layer = jr.cell(jr.JNull)
            case jr.truth(jr.lt(jr.call(jr.get_field(jr.get_field(this, "globals"), "BulletCacheGDGameLayerList"), "size_0", []), jr.JInt(1))) {
                True -> {
                case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9)), jr.get_static("Integer", "MAX_VALUE"))) {
                    True -> {
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9), jr.JInt(0))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l__bullet_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "resources"), "BulletGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [jr.to_i(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9)))]), "toString_0", []), l_gd_object, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9), jr.add(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(9)), jr.JInt(1)))
                Nil
            }
                False -> {
                jr.set(l__bullet_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BulletCacheGDGameLayerList"), "removeAt_1", [jr.JInt(0)]))
                jr.call(jr.get(l__bullet_g_d_game_layer), "setGDObject_1", [l_gd_object])
                Nil
            }
            }
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), jr.get(l__bullet_g_d_game_layer))
            jr.call(jr.get(l__bullet_g_d_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList"), "add_1", [jr.get(l__bullet_g_d_game_layer)])
            jr.set_field(this, "createdGameLayer", jr.get(l__bullet_g_d_game_layer))
    jr.JBool(False)
}

fn c45_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c45_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l__bullet = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BulletGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")])
                jr.call(l__bullet, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.sub(jr.add(jr.call(l__ship, "X_0", []), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2))), jr.JInt(4)), jr.call(l__ship, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bullet])
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c45_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l__bullet = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BulletGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BulletHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BULLET_OBJECT_NAME")])
                jr.call(l__bullet, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.sub(jr.add(jr.call(l__ship, "X_0", []), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2))), jr.JInt(4)), jr.call(l__ship, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bullet])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20072GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20072GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20072")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20072GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c45_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c45_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c45_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processEndStats_0", [])
            case jr.truth(jr.ne(jr.get_field(this, "createdGameLayer"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                True -> {
                let l__bullet_g_d_game_layer = jr.get_field(this, "createdGameLayer")
                jr.call(l__bullet_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__bullet_g_d_game_layer])
                Nil
            }
                False -> {
                Nil
            }
            }
    jr.JNull
}

fn c45_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20072)])
            c45_jfields(this)
    this
}

fn c45_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20072GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20072GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20072", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c45_m25__process), 
            jr.Method("processCreate_0", [], False, c45_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c45_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c45_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c45_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c45_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c45_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c45_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c45_m34__processend), 
            jr.Method("jinit_0", [], False, c45_jinit23)],
        c45_jfields,
        c45_jclinit,
    )
}

// class GD0Action0GDNodes$GD20094GDNode

fn c46_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20094", jr.JStr("B: Action nodeId=N85630 - 20094 type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,"))
    jr.JNull
}

fn c46_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c46_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_sound = jr.call_static("GDLaserretro004Sound", "getInstance_0", [])
                let l_player = jr.call(l_sound, "getPlayerP_0", [])
                let l_left_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_right_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_volume = jr.as_i(jr.JInt(100))
                jr.set(l_left_volume, jr.as_i(l_volume))
                jr.set(l_right_volume, jr.as_i(l_volume))
                jr.call(l_player, "setVolume_2", [jr.get(l_left_volume), jr.get(l_right_volume)])
                case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(1)), "contains_1", [l_sound]))) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(1)), "add_1", [l_sound])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_player, "start_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20094GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_20094"), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20094GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c46_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c46_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c46_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20094GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20094GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20094")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20094GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c46_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c46_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c46_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20094)])
            c46_jfields(this)
    this
}

fn c46_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20094GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20094GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20094", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c46_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c46_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c46_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c46_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c46_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c46_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c46_jinit23)],
        c46_jfields,
        c46_jclinit,
    )
}

// class GD0Action0GDNodes$GD20182GDNode

fn c47_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20182", jr.JStr("B: Action nodeId=N85718 - 20182 type=Delete parameters=Enemy,,"))
    jr.JNull
}

fn c47_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c47_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_size3 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
            {
                let l_index3 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index3), l_size3) }, fn() { jr.incr(fn() { jr.get(l_index3) }, fn(jv) { jr.set(l_index3, jv) }, 1, True) Nil }, fn() {
                let l_gd_game_layer_remove_list = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerRemoveListOfList"), "get_1", [jr.get(l_index3)])
                let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
                let l__enemy_g_d_game_layer = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__enemy_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), jr.get(l__enemy_g_d_game_layer))
                    jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                    Nil
                })
                    Nil
                }
                jr.call(l_gd_game_layer_remove_list, "clear_0", [])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c47_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c47_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(25))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.call(l__enemy_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20182GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20182GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20182")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20182GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c47_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(25))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.call(l__enemy_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20182GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20182GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20182")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20182GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c47_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c47_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c47_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20182)])
            c47_jfields(this)
    this
}

fn c47_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20182GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20182GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20182", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c47_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c47_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c47_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c47_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c47_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c47_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c47_jinit23)],
        c47_jfields,
        c47_jclinit,
    )
}

// class GD0Action0GDNodes$GD20214GDNode

fn c48_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20214", jr.JStr("B: Action nodeId=N85750 - 20214 type=ModVarGlobal parameters=scoreLong,+,10000 * this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"))
    jr.JNull
}

fn c48_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c48_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
            let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
            let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(25))
            let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
            jr.compound(fn() { jr.get_field(jr.get_field(this, "gameGlobals"), "scoreLong") }, fn(jv) { jr.add(jv, jr.div(jr.mul(jr.JInt(10000), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "delayNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))) }, fn(jv) { jr.set_field(jr.get_field(this, "gameGlobals"), "scoreLong", jv) })
    jr.JBool(True)
}

fn c48_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c48_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(25))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "gameGlobals"), "scoreLong") }, fn(jv) { jr.add(jv, jr.div(jr.mul(jr.JInt(10000), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "delayNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))) }, fn(jv) { jr.set_field(jr.get_field(this, "gameGlobals"), "scoreLong", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20214GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20214GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20214")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20214GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c48_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c48_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c48_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20214)])
            c48_jfields(this)
    this
}

fn c48_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20214GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20214GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20214", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c48_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c48_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c48_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c48_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c48_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c48_jinit23)],
        c48_jfields,
        c48_jclinit,
    )
}

// class GD0Action0GDNodes$GD20232GDNode

fn c49_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20232", jr.JStr("B: Action nodeId=N85768 - 20232 type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,"))
    jr.JNull
}

fn c49_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c49_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_sound = jr.call_static("GDRetroExplosionShort08Sound", "getInstance_0", [])
                let l_player = jr.call(l_sound, "getPlayerP_0", [])
                let l_left_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_right_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_volume = jr.as_i(jr.JInt(100))
                jr.set(l_left_volume, jr.as_i(l_volume))
                jr.set(l_right_volume, jr.as_i(l_volume))
                jr.call(l_player, "setVolume_2", [jr.get(l_left_volume), jr.get(l_right_volume)])
                case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(2)), "contains_1", [l_sound]))) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(2)), "add_1", [l_sound])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_player, "start_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20232GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_20232"), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20232GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c49_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c49_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c49_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20232GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20232GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20232")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20232GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c49_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c49_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c49_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20232)])
            c49_jfields(this)
    this
}

fn c49_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20232GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20232GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20232", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c49_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c49_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c49_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c49_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c49_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c49_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c49_jinit23)],
        c49_jfields,
        c49_jclinit,
    )
}

// class GD0Action0GDNodes$GD20282GDNode

fn c50_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20282", jr.JStr("B: Action nodeId=N85818 - 20282 type=Delete parameters=Bullet,,"))
    jr.JNull
}

fn c50_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c50_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "BulletRemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__bullet_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__bullet_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), jr.get(l__bullet_g_d_game_layer))
                jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            })
                Nil
            }
            jr.call(l_gd_game_layer_remove_list, "clear_0", [])
    jr.JBool(True)
}

fn c50_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c50_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(41))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20282GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20282GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20282")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20282GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c50_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(41))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20282GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20282GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20282")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20282GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c50_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c50_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c50_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20282)])
            c50_jfields(this)
    this
}

fn c50_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20282GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20282GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20282", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c50_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c50_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c50_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c50_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c50_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c50_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c50_jinit23)],
        c50_jfields,
        c50_jclinit,
    )
}

// class GD0Action0GDNodes$GD20310GDNode

fn c51_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20310", jr.JStr("B: Action nodeId=N85846 - 20310 type=ModVarScene parameters=bombCount,-,1,"))
    jr.JNull
}

fn c51_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c51_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.sub(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20310GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20310GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20310")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20310GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c51_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c51_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(41))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.sub(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20310GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20310GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20310")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20310GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c51_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c51_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c51_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20310)])
            c51_jfields(this)
    this
}

fn c51_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20310GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20310GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20310", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c51_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c51_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c51_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c51_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c51_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c51_jinit23)],
        c51_jfields,
        c51_jclinit,
    )
}

// class GD0Action0GDNodes$GD20392GDNode

fn c52_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20392", jr.JStr("B: Action nodeId=N85928 - 20392 type=Delete parameters=Base,,"))
    jr.JNull
}

fn c52_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c52_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "BaseRemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__base_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__base_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(19), jr.get(l__base_g_d_game_layer))
                jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            })
                Nil
            }
            jr.call(l_gd_game_layer_remove_list, "clear_0", [])
    jr.JBool(True)
}

fn c52_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c52_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20392GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20392GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20392")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20392GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c52_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20392GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20392GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20392")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20392GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c52_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c52_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c52_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20392)])
            c52_jfields(this)
    this
}

fn c52_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20392GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20392GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20392", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c52_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c52_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c52_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c52_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c52_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c52_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c52_jinit23)],
        c52_jfields,
        c52_jclinit,
    )
}

// class GD0Action0GDNodes$GD20580GDNode

fn c53_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20580", jr.JStr("B: Action nodeId=N86116 - 20580 type=ModVarScene parameters=bombCount,-,1,"))
    jr.JNull
}

fn c53_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c53_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.sub(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20580GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20580GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20580")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20580GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c53_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c53_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.sub(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20580GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20580GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20580")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20580GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c53_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c53_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c53_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20580)])
            c53_jfields(this)
    this
}

fn c53_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20580GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20580GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20580", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c53_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c53_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c53_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c53_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c53_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c53_jinit23)],
        c53_jfields,
        c53_jclinit,
    )
}

// class GD0Action0GDNodes$GD20641GDNode

fn c54_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20641", jr.JStr("B: Action nodeId=N86177 - 20641 type=Delete parameters=Base,,"))
    jr.JNull
}

fn c54_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c54_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "BaseRemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__base_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__base_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(19), jr.get(l__base_g_d_game_layer))
                jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            })
                Nil
            }
            jr.call(l_gd_game_layer_remove_list, "clear_0", [])
    jr.JBool(True)
}

fn c54_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c54_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20641GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20641GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20641")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20641GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c54_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20641GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20641GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20641")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20641GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c54_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c54_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c54_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20641)])
            c54_jfields(this)
    this
}

fn c54_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20641GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20641GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20641", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c54_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c54_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c54_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c54_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c54_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c54_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c54_jinit23)],
        c54_jfields,
        c54_jclinit,
    )
}

// class GD0Action0GDNodes$GD20673GDNode

fn c55_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20673", jr.JStr("B: Action nodeId=N86209 - 20673 type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,"))
    jr.JNull
}

fn c55_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c55_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_sound = jr.call_static("GDRetroExplosionShort10Sound", "getInstance_0", [])
                let l_player = jr.call(l_sound, "getPlayerP_0", [])
                let l_left_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_right_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_volume = jr.as_i(jr.JInt(100))
                jr.set(l_left_volume, jr.as_i(l_volume))
                jr.set(l_right_volume, jr.as_i(l_volume))
                jr.call(l_player, "setVolume_2", [jr.get(l_left_volume), jr.get(l_right_volume)])
                case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(2)), "contains_1", [l_sound]))) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(2)), "add_1", [l_sound])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_player, "start_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20673GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_20673"), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20673GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c55_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c55_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c55_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20673GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20673GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20673")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20673GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c55_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c55_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c55_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20673)])
            c55_jfields(this)
    this
}

fn c55_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20673GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20673GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20673", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c55_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c55_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c55_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c55_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c55_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c55_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c55_jinit23)],
        c55_jfields,
        c55_jclinit,
    )
}

// class GD0Action0GDNodes$GD20810GDNode

fn c56_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20810", jr.JStr("B: Action nodeId=N86346 - 20810 type=MettreX parameters=UFO,+,90 * this.gdUtil.TimeDelta() * this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator) / this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator),"))
    jr.JNull
}

fn c56_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c56_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__u_f_o_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__u_f_o_g_d_game_layer_list, "size_0", []))
                let l__u_f_o_g_d_game_layer = jr.cell(jr.JNull)
                let l__u_f_o = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__u_f_o_g_d_game_layer, jr.call(l__u_f_o_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__u_f_o, jr.get_field(jr.get(l__u_f_o_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__u_f_o), "setX_1", [jr.add(jr.get_field(jr.get(l__u_f_o), "xP"), jr.div(jr.mul(jr.mul(jr.JDouble(90.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])))])
                    jr.call(jr.get(l__u_f_o_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20810GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20810GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20810")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20810GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c56_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c56_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__u_f_o_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(15))
                let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
                jr.call(l__u_f_o, "setX_1", [jr.add(jr.get_field(l__u_f_o, "xP"), jr.div(jr.mul(jr.mul(jr.JDouble(90.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])))])
                jr.call(l__u_f_o_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20810GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20810GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20810")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20810GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c56_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c56_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c56_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20810)])
            c56_jfields(this)
    this
}

fn c56_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20810GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20810GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20810", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c56_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c56_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c56_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c56_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c56_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c56_jinit23)],
        c56_jfields,
        c56_jclinit,
    )
}

// class GD0Action0GDNodes$GD20901GDNode

fn c57_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_20901", jr.JStr("B: Action nodeId=N86437 - 20901 type=Delete parameters=Bullet,,"))
    jr.JNull
}

fn c57_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c57_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "BulletRemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__bullet_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__bullet_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), jr.get(l__bullet_g_d_game_layer))
                jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            })
                Nil
            }
            jr.call(l_gd_game_layer_remove_list, "clear_0", [])
    jr.JBool(True)
}

fn c57_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c57_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__u_f_o_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(15))
                let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(34))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20901GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20901GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20901")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20901GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c57_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__u_f_o_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(15))
                let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(34))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD20901GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20901GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20901")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD20901GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c57_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c57_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c57_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20901)])
            c57_jfields(this)
    this
}

fn c57_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD20901GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD20901GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20901", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c57_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c57_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c57_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c57_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c57_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c57_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c57_jinit23)],
        c57_jfields,
        c57_jclinit,
    )
}

// class GD0Action0GDNodes$GD21053GDNode

fn c58_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_21053", jr.JStr("B: Action nodeId=N86589 - 21053 type=SetNumberVariable parameters=difficultyNominator,-,50,"))
    jr.JNull
}

fn c58_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c58_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            jr.compound(fn() { jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator") }, fn(jv) { jr.sub(jv, jr.JInt(50)) }, fn(jv) { jr.set_field(jr.get_field(this, "gameGlobals"), "difficultyNominator", jv) })
    jr.JBool(True)
}

fn c58_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c58_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator") }, fn(jv) { jr.sub(jv, jr.JInt(50)) }, fn(jv) { jr.set_field(jr.get_field(this, "gameGlobals"), "difficultyNominator", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD21053GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21053GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_21053")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21053GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c58_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c58_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c58_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21053)])
            c58_jfields(this)
    this
}

fn c58_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD21053GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD21053GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_21053", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c58_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c58_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c58_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c58_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c58_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c58_jinit23)],
        c58_jfields,
        c58_jclinit,
    )
}

// class GD0Action0GDNodes$GD21100GDNode

fn c59_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_21100", jr.JStr("B: Action nodeId=N86636 - 21100 type=TextObject::String parameters=ScoreNUM,=,this.gdUtil.LargeNumberToString(this.gdUtil.floor(this.gdUtil.GlobalVariable(this.gameGlobals.scoreLong) / 1000)),"))
    jr.JNull
}

fn c59_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c59_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerList"), "size_0", []))
            let l_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerList"), "get_1", [jr.get(l_index)]))
                jr.call(jr.get(l_game_layer), "setText_1", [jr.call(jr.get_field(this, "gdUtil"), "LargeNumberToString_1", [jr.call(jr.get_field(this, "gdUtil"), "floor_1", [jr.div(jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "scoreLong")]), jr.JInt(1000))])])])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c59_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c59_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                let l__score_n_u_m_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__score_n_u_m_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__score_n_u_m_g_d_game_layer = jr.call(l__score_n_u_m_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__score_n_u_m = jr.get_field(l__score_n_u_m_g_d_game_layer, "gdObject")
                jr.call(l__score_n_u_m_g_d_game_layer, "setText_1", [jr.call(jr.get_field(this, "gdUtil"), "LargeNumberToString_1", [jr.call(jr.get_field(this, "gdUtil"), "floor_1", [jr.div(jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "scoreLong")]), jr.JInt(1000))])])])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c59_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c59_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c59_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21100)])
            c59_jfields(this)
    this
}

fn c59_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD21100GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD21100GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_21100", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c59_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c59_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c59_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c59_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c59_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c59_jinit23)],
        c59_jfields,
        c59_jclinit,
    )
}

// class GD0Action0GDNodes$GD21224GDNode

fn c60_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_21224", jr.JStr("B: Action nodeId=N86760 - 21224 type=Scene parameters=,Title,,"))
    jr.JNull
}

fn c60_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c60_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_input_on_new_scene = jr.gt(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newDisplaybleTime"), jr.sub(jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime"), jr.JInt(250)))
                case jr.truth(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas")) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "logUtil"), "putF_3", [jr.concat(jr.get_field(jr.get_field(this, "gdStrings"), "CANVAS_NEW"), jr.get_field(this, "ACTION_AS_STRING_21224")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -> case jr.truth(l_input_on_new_scene) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "logUtil"), "putF_3", [jr.concat(jr.get_field(jr.get_field(this, "gdStrings"), "SCENE_NEW"), jr.get_field(this, "ACTION_AS_STRING_21224")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "logUtil"), "putF_3", [jr.get_field(this, "ACTION_AS_STRING_21224"), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "commonStrings"), "PROCESS")])
                    jr.call(jr.call_static("PathFindingThreadPool", "getInstance_0", []), "clear_0", [])
                    let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                    let l_ab_canvas = jr.get_field(l_ab_to_g_b_util, "abCanvas")
                    jr.call(jr.call(l_ab_canvas, "getCustomCommandListener_0", []), "commandAction_2", [jr.get_field(jr.call_static("GDGameCommandFactory", "getInstance_0", []), "TITLE_GD_LAYOUT"), jr.call_static("ProgressCanvasFactory", "getInstance_0", [])])
                    Nil
                }
                }
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_21224")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c60_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c60_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_21224")), this, jr.get_field(jr.get_inherited(this, "GD0Action0GDNodes$GD21224GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c60_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c60_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c60_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21224)])
            c60_jfields(this)
    this
}

fn c60_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD21224GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD21224GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_21224", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c60_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c60_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c60_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c60_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c60_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c60_jinit23)],
        c60_jfields,
        c60_jclinit,
    )
}

// class GD0Action0GDNodes$GD21272GDNode

fn c61_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_21272", jr.JStr("B: Action nodeId=N86808 - 21272 type=TextObject::String parameters=Count,=,this.gdUtil.VariableString(this.globals.enemyCount),"))
    jr.JNull
}

fn c61_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c61_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerList"), "size_0", []))
            let l_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerList"), "get_1", [jr.get(l_index)]))
                jr.call(jr.get(l_game_layer), "setText_1", [jr.call(jr.get_field(this, "gdUtil"), "VariableString_1", [jr.get_field(jr.get_field(this, "globals"), "enemyCount")])])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c61_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c61_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                let l__count_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__count_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__count_g_d_game_layer = jr.call(l__count_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__count = jr.get_field(l__count_g_d_game_layer, "gdObject")
                jr.call(l__count_g_d_game_layer, "setText_1", [jr.call(jr.get_field(this, "gdUtil"), "VariableString_1", [jr.get_field(jr.get_field(this, "globals"), "enemyCount")])])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c61_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c61_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c61_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21272)])
            c61_jfields(this)
    this
}

fn c61_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD21272GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD21272GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_21272", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c61_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c61_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c61_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c61_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c61_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c61_jinit23)],
        c61_jfields,
        c61_jclinit,
    )
}

// class GD0Action0GDNodes$GD21290GDNode

fn c62_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "ACTION_AS_STRING_21290", jr.JStr("B: Action nodeId=N86826 - 21290 type=TextObject::String parameters=BombTextNUM,=,this.gdUtil.VariableString(this.globals.bombCount),"))
    jr.JNull
}

fn c62_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c62_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerList"), "size_0", []))
            let l_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerList"), "get_1", [jr.get(l_index)]))
                jr.call(jr.get(l_game_layer), "setText_1", [jr.call(jr.get_field(this, "gdUtil"), "VariableString_1", [jr.get_field(jr.get_field(this, "globals"), "bombCount")])])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c62_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c62_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                let l__bomb_text_n_u_m_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerList")
                case jr.truth(jr.eq(jr.call(l__bomb_text_n_u_m_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l__bomb_text_n_u_m_g_d_game_layer = jr.call(l__bomb_text_n_u_m_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                let l__bomb_text_n_u_m = jr.get_field(l__bomb_text_n_u_m_g_d_game_layer, "gdObject")
                jr.call(l__bomb_text_n_u_m_g_d_game_layer, "setText_1", [jr.call(jr.get_field(this, "gdUtil"), "VariableString_1", [jr.get_field(jr.get_field(this, "globals"), "bombCount")])])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c62_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c62_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c62_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21290)])
            c62_jfields(this)
    this
}

fn c62_class() -> jr.Class {
    jr.Class(
        "GD0Action0GDNodes$GD21290GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action0GDNodes$GD21290GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_21290", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c62_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c62_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c62_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c62_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c62_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c62_jinit23)],
        c62_jfields,
        c62_jclinit,
    )
}


