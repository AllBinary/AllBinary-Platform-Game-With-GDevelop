// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class(), c13_class(), c14_class(), c15_class(), c16_class(), c17_class(), c18_class(), c19_class(), c20_class(), c21_class(), c22_class(), c23_class(), c24_class(), c25_class(), c26_class(), c27_class(), c28_class(), c29_class(), c30_class(), c31_class(), c32_class(), c33_class(), c34_class(), c35_class(), c36_class(), c37_class(), c38_class(), c39_class(), c40_class(), c41_class(), c42_class(), c43_class(), c44_class(), c45_class(), c46_class(), c47_class(), c48_class(), c49_class(), c50_class(), c51_class(), c52_class(), c53_class(), c54_class(), c55_class(), c56_class(), c57_class(), c58_class(), c59_class(), c60_class(), c61_class(), c62_class(), c63_class(), c64_class(), c65_class(), c66_class(), c67_class(), c68_class(), c69_class()]
}

// class GD0Action1GDNodes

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
    jr.set_field(this, "NODE_17158", jr.new_with("GD0Action1GDNodes$GD17158GDNode", this, [], []))
    jr.set_field(this, "NODE_17176", jr.new_with("GD0Action1GDNodes$GD17176GDNode", this, [], []))
    jr.set_field(this, "NODE_17248", jr.new_with("GD0Action1GDNodes$GD17248GDNode", this, [], []))
    jr.set_field(this, "NODE_17266", jr.new_with("GD0Action1GDNodes$GD17266GDNode", this, [], []))
    jr.set_field(this, "NODE_17338", jr.new_with("GD0Action1GDNodes$GD17338GDNode", this, [], []))
    jr.set_field(this, "NODE_17439", jr.new_with("GD0Action1GDNodes$GD17439GDNode", this, [], []))
    jr.set_field(this, "NODE_17466", jr.new_with("GD0Action1GDNodes$GD17466GDNode", this, [], []))
    jr.set_field(this, "NODE_17529", jr.new_with("GD0Action1GDNodes$GD17529GDNode", this, [], []))
    jr.set_field(this, "NODE_17556", jr.new_with("GD0Action1GDNodes$GD17556GDNode", this, [], []))
    jr.set_field(this, "NODE_17699", jr.new_with("GD0Action1GDNodes$GD17699GDNode", this, [], []))
    jr.set_field(this, "NODE_17727", jr.new_with("GD0Action1GDNodes$GD17727GDNode", this, [], []))
    jr.set_field(this, "NODE_17748", jr.new_with("GD0Action1GDNodes$GD17748GDNode", this, [], []))
    jr.set_field(this, "NODE_17778", jr.new_with("GD0Action1GDNodes$GD17778GDNode", this, [], []))
    jr.set_field(this, "NODE_17836", jr.new_with("GD0Action1GDNodes$GD17836GDNode", this, [], []))
    jr.set_field(this, "NODE_17885", jr.new_with("GD0Action1GDNodes$GD17885GDNode", this, [], []))
    jr.set_field(this, "NODE_17915", jr.new_with("GD0Action1GDNodes$GD17915GDNode", this, [], []))
    jr.set_field(this, "NODE_18005", jr.new_with("GD0Action1GDNodes$GD18005GDNode", this, [], []))
    jr.set_field(this, "NODE_18027", jr.new_with("GD0Action1GDNodes$GD18027GDNode", this, [], []))
    jr.set_field(this, "NODE_18045", jr.new_with("GD0Action1GDNodes$GD18045GDNode", this, [], []))
    jr.set_field(this, "NODE_18067", jr.new_with("GD0Action1GDNodes$GD18067GDNode", this, [], []))
    jr.set_field(this, "NODE_18085", jr.new_with("GD0Action1GDNodes$GD18085GDNode", this, [], []))
    jr.set_field(this, "NODE_18107", jr.new_with("GD0Action1GDNodes$GD18107GDNode", this, [], []))
    jr.set_field(this, "NODE_18168", jr.new_with("GD0Action1GDNodes$GD18168GDNode", this, [], []))
    jr.set_field(this, "NODE_18338", jr.new_with("GD0Action1GDNodes$GD18338GDNode", this, [], []))
    jr.set_field(this, "NODE_18438", jr.new_with("GD0Action1GDNodes$GD18438GDNode", this, [], []))
    jr.set_field(this, "NODE_18506", jr.new_with("GD0Action1GDNodes$GD18506GDNode", this, [], []))
    jr.set_field(this, "NODE_18528", jr.new_with("GD0Action1GDNodes$GD18528GDNode", this, [], []))
    jr.set_field(this, "NODE_18556", jr.new_with("GD0Action1GDNodes$GD18556GDNode", this, [], []))
    jr.set_field(this, "NODE_18716", jr.new_with("GD0Action1GDNodes$GD18716GDNode", this, [], []))
    jr.set_field(this, "NODE_18895", jr.new_with("GD0Action1GDNodes$GD18895GDNode", this, [], []))
    jr.set_field(this, "NODE_18909", jr.new_with("GD0Action1GDNodes$GD18909GDNode", this, [], []))
    jr.set_field(this, "NODE_19095", jr.new_with("GD0Action1GDNodes$GD19095GDNode", this, [], []))
    jr.set_field(this, "NODE_19259", jr.new_with("GD0Action1GDNodes$GD19259GDNode", this, [], []))
    jr.set_field(this, "NODE_19277", jr.new_with("GD0Action1GDNodes$GD19277GDNode", this, [], []))
    jr.set_field(this, "NODE_19319", jr.new_with("GD0Action1GDNodes$GD19319GDNode", this, [], []))
    jr.set_field(this, "NODE_19337", jr.new_with("GD0Action1GDNodes$GD19337GDNode", this, [], []))
    jr.set_field(this, "NODE_19379", jr.new_with("GD0Action1GDNodes$GD19379GDNode", this, [], []))
    jr.set_field(this, "NODE_19397", jr.new_with("GD0Action1GDNodes$GD19397GDNode", this, [], []))
    jr.set_field(this, "NODE_19439", jr.new_with("GD0Action1GDNodes$GD19439GDNode", this, [], []))
    jr.set_field(this, "NODE_19457", jr.new_with("GD0Action1GDNodes$GD19457GDNode", this, [], []))
    jr.set_field(this, "NODE_19499", jr.new_with("GD0Action1GDNodes$GD19499GDNode", this, [], []))
    jr.set_field(this, "NODE_19517", jr.new_with("GD0Action1GDNodes$GD19517GDNode", this, [], []))
    jr.set_field(this, "NODE_19578", jr.new_with("GD0Action1GDNodes$GD19578GDNode", this, [], []))
    jr.set_field(this, "NODE_19606", jr.new_with("GD0Action1GDNodes$GD19606GDNode", this, [], []))
    jr.set_field(this, "NODE_19699", jr.new_with("GD0Action1GDNodes$GD19699GDNode", this, [], []))
    jr.set_field(this, "NODE_19766", jr.new_with("GD0Action1GDNodes$GD19766GDNode", this, [], []))
    jr.set_field(this, "NODE_19855", jr.new_with("GD0Action1GDNodes$GD19855GDNode", this, [], []))
    jr.set_field(this, "NODE_19948", jr.new_with("GD0Action1GDNodes$GD19948GDNode", this, [], []))
    jr.set_field(this, "NODE_20168", jr.new_with("GD0Action1GDNodes$GD20168GDNode", this, [], []))
    jr.set_field(this, "NODE_20196", jr.new_with("GD0Action1GDNodes$GD20196GDNode", this, [], []))
    jr.set_field(this, "NODE_20296", jr.new_with("GD0Action1GDNodes$GD20296GDNode", this, [], []))
    jr.set_field(this, "NODE_20328", jr.new_with("GD0Action1GDNodes$GD20328GDNode", this, [], []))
    jr.set_field(this, "NODE_20378", jr.new_with("GD0Action1GDNodes$GD20378GDNode", this, [], []))
    jr.set_field(this, "NODE_20406", jr.new_with("GD0Action1GDNodes$GD20406GDNode", this, [], []))
    jr.set_field(this, "NODE_20437", jr.new_with("GD0Action1GDNodes$GD20437GDNode", this, [], []))
    jr.set_field(this, "NODE_20478", jr.new_with("GD0Action1GDNodes$GD20478GDNode", this, [], []))
    jr.set_field(this, "NODE_20525", jr.new_with("GD0Action1GDNodes$GD20525GDNode", this, [], []))
    jr.set_field(this, "NODE_20566", jr.new_with("GD0Action1GDNodes$GD20566GDNode", this, [], []))
    jr.set_field(this, "NODE_20627", jr.new_with("GD0Action1GDNodes$GD20627GDNode", this, [], []))
    jr.set_field(this, "NODE_20655", jr.new_with("GD0Action1GDNodes$GD20655GDNode", this, [], []))
    jr.set_field(this, "NODE_20767", jr.new_with("GD0Action1GDNodes$GD20767GDNode", this, [], []))
    jr.set_field(this, "NODE_20789", jr.new_with("GD0Action1GDNodes$GD20789GDNode", this, [], []))
    jr.set_field(this, "NODE_20847", jr.new_with("GD0Action1GDNodes$GD20847GDNode", this, [], []))
    jr.set_field(this, "NODE_20915", jr.new_with("GD0Action1GDNodes$GD20915GDNode", this, [], []))
    jr.set_field(this, "NODE_20929", jr.new_with("GD0Action1GDNodes$GD20929GDNode", this, [], []))
    jr.set_field(this, "NODE_20947", jr.new_with("GD0Action1GDNodes$GD20947GDNode", this, [], []))
    jr.set_field(this, "NODE_20965", jr.new_with("GD0Action1GDNodes$GD20965GDNode", this, [], []))
    jr.set_field(this, "NODE_21037", jr.new_with("GD0Action1GDNodes$GD21037GDNode", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD0Action1GDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Action1GDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD0Action1GDNodes", "instance", jr.new("GD0Action1GDNodes", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD0Action1GDNodes", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes",
        "Object",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("pointFactory", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("abeClientInformation", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("NODE_17158", jr.JNull), #("NODE_17176", jr.JNull), #("NODE_17248", jr.JNull), #("NODE_17266", jr.JNull), #("NODE_17338", jr.JNull), #("NODE_17439", jr.JNull), #("NODE_17466", jr.JNull), #("NODE_17529", jr.JNull), #("NODE_17556", jr.JNull), #("NODE_17699", jr.JNull), #("NODE_17727", jr.JNull), #("NODE_17748", jr.JNull), #("NODE_17778", jr.JNull), #("NODE_17836", jr.JNull), #("NODE_17885", jr.JNull), #("NODE_17915", jr.JNull), #("NODE_18005", jr.JNull), #("NODE_18027", jr.JNull), #("NODE_18045", jr.JNull), #("NODE_18067", jr.JNull), #("NODE_18085", jr.JNull), #("NODE_18107", jr.JNull), #("NODE_18168", jr.JNull), #("NODE_18338", jr.JNull), #("NODE_18438", jr.JNull), #("NODE_18506", jr.JNull), #("NODE_18528", jr.JNull), #("NODE_18556", jr.JNull), #("NODE_18716", jr.JNull), #("NODE_18895", jr.JNull), #("NODE_18909", jr.JNull), #("NODE_19095", jr.JNull), #("NODE_19259", jr.JNull), #("NODE_19277", jr.JNull), #("NODE_19319", jr.JNull), #("NODE_19337", jr.JNull), #("NODE_19379", jr.JNull), #("NODE_19397", jr.JNull), #("NODE_19439", jr.JNull), #("NODE_19457", jr.JNull), #("NODE_19499", jr.JNull), #("NODE_19517", jr.JNull), #("NODE_19578", jr.JNull), #("NODE_19606", jr.JNull), #("NODE_19699", jr.JNull), #("NODE_19766", jr.JNull), #("NODE_19855", jr.JNull), #("NODE_19948", jr.JNull), #("NODE_20168", jr.JNull), #("NODE_20196", jr.JNull), #("NODE_20296", jr.JNull), #("NODE_20328", jr.JNull), #("NODE_20378", jr.JNull), #("NODE_20406", jr.JNull), #("NODE_20437", jr.JNull), #("NODE_20478", jr.JNull), #("NODE_20525", jr.JNull), #("NODE_20566", jr.JNull), #("NODE_20627", jr.JNull), #("NODE_20655", jr.JNull), #("NODE_20767", jr.JNull), #("NODE_20789", jr.JNull), #("NODE_20847", jr.JNull), #("NODE_20915", jr.JNull), #("NODE_20929", jr.JNull), #("NODE_20947", jr.JNull), #("NODE_20965", jr.JNull), #("NODE_21037", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0Action1GDNodes$GD17158GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17158", jr.JStr("B: Action nodeId=N82694 - 17158 type=ModVarScene parameters=enemyDirection,=,1,"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "enemyDirection", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17158GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17158GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17158")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17158GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c2_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c2_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "enemyDirection", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17158GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17158GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17158")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17158GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(17158)])
            c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17158GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17158GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17158", jr.JNull)],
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

// class GD0Action1GDNodes$GD17176GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17176", jr.JStr("B: Action nodeId=N82712 - 17176 type=ModVarScene parameters=enemyRow,=,1,"))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "enemyRow", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17176GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17176GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17176")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17176GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c3_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c3_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "enemyRow", jr.as_i(jr.JInt(1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17176GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17176GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17176")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17176GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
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
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c3_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17176)])
            c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17176GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17176GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17176", jr.JNull)],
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

// class GD0Action1GDNodes$GD17248GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17248", jr.JStr("B: Action nodeId=N82784 - 17248 type=ModVarScene parameters=UFOTime,=,0,"))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "UFOTime", jr.as_j(jr.JLong(0)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17248GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17248GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17248")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17248GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.set_field(jr.get_field(this, "globals"), "UFOTime", jr.as_j(jr.JLong(0)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17248GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17248GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17248")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17248GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(17248)])
            c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17248GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17248GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17248", jr.JNull)],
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

// class GD0Action1GDNodes$GD17266GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17266", jr.JStr("B: Action nodeId=N82802 - 17266 type=ModVarScene parameters=delayNominator,=,600,"))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.JInt(600)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17266GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17266GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17266")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17266GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.JInt(600)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17266GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17266GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17266")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17266GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(17266)])
            c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17266GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17266GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17266", jr.JNull)],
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

// class GD0Action1GDNodes$GD17338GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17338", jr.JStr("B: Action nodeId=N82874 - 17338 type=ModVarScene parameters=bombFrequency,=,2,"))
    jr.JNull
}

fn c6_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c6_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "bombFrequency", jr.as_i(jr.JInt(2)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17338GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17338GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17338")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17338GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.set_field(jr.get_field(this, "globals"), "bombFrequency", jr.as_i(jr.JInt(2)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17338GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17338GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17338")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17338GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(17338)])
            c6_jfields(this)
    this
}

fn c6_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17338GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17338GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17338", jr.JNull)],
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

// class GD0Action1GDNodes$GD17439GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17439", jr.JStr("B: Action nodeId=N82975 - 17439 type=SetY parameters=Left,=,this.gdUtil.SceneWindowHeight() - Left.Height(null),"))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c7_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__left), "setY_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.call(jr.get(l__left), "Height_1", [jr.JNull]))])
                    jr.call(jr.get(l__left_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17439GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17439GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17439")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17439GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c7_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c7_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__left_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(10))
                let l__left = jr.get_field(l__left_g_d_game_layer, "gdObject")
                jr.call(l__left, "setY_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.call(l__left, "Height_1", [jr.JNull]))])
                jr.call(l__left_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17439GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17439GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17439")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17439GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c7_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17439)])
            c7_jfields(this)
    this
}

fn c7_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17439GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17439GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17439", jr.JNull)],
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

// class GD0Action1GDNodes$GD17466GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17466", jr.JStr("B: Action nodeId=N83002 - 17466 type=SetX parameters=Right,=,Right.Width(null),"))
    jr.JNull
}

fn c8_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c8_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__right), "setX_1", [jr.call(jr.get(l__right), "Width_1", [jr.JNull])])
                    jr.call(jr.get(l__right_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17466GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17466GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17466")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17466GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c8_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c8_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__right_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(11))
                let l__right = jr.get_field(l__right_g_d_game_layer, "gdObject")
                jr.call(l__right, "setX_1", [jr.call(l__right, "Width_1", [jr.JNull])])
                jr.call(l__right_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17466GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17466GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17466")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17466GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c8_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17466)])
            c8_jfields(this)
    this
}

fn c8_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17466GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17466GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17466", jr.JNull)],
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

// class GD0Action1GDNodes$GD17529GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17529", jr.JStr("B: Action nodeId=N83065 - 17529 type=SetY parameters=Fire,=,this.gdUtil.SceneWindowHeight() - Fire.Height(null),"))
    jr.JNull
}

fn c9_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c9_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__fire), "setY_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.call(jr.get(l__fire), "Height_1", [jr.JNull]))])
                    jr.call(jr.get(l__fire_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17529GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17529GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17529")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17529GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c9_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c9_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__fire_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(12))
                let l__fire = jr.get_field(l__fire_g_d_game_layer, "gdObject")
                jr.call(l__fire, "setY_1", [jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []), jr.call(l__fire, "Height_1", [jr.JNull]))])
                jr.call(l__fire_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17529GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17529GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17529")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17529GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c9_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17529)])
            c9_jfields(this)
    this
}

fn c9_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17529GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17529GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17529", jr.JNull)],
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

// class GD0Action1GDNodes$GD17556GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17556", jr.JStr("B: Action nodeId=N83092 - 17556 type=SetX parameters=Ship,=,(this.gdUtil.SceneWindowWidth() / 2) - (Ship.Width(null) / 2),"))
    jr.JNull
}

fn c10_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c10_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__ship), "setX_1", [jr.sub(jr.div(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.JInt(2)), jr.div(jr.call(jr.get(l__ship), "Width_1", [jr.JNull]), jr.JInt(2)))])
                    jr.call(jr.get(l__ship_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17556GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17556GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17556")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17556GDNode", "commonStrings"), "PROCESS"), l_e])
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
                let l__ship_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(7))
                let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                jr.call(l__ship, "setX_1", [jr.sub(jr.div(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.JInt(2)), jr.div(jr.call(l__ship, "Width_1", [jr.JNull]), jr.JInt(2)))])
                jr.call(l__ship_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17556GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17556GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17556")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17556GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(17556)])
            c10_jfields(this)
    this
}

fn c10_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17556GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17556GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17556", jr.JNull)],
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

// class GD0Action1GDNodes$GD17699GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17699", jr.JStr("B: Action nodeId=N83235 - 17699 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,PortraitBases,0,0,1,"))
    jr.JNull
}

fn c11_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c11_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_layout_g_d_nodes = jr.call_static("GD0SpecialAnimationExternalLayoutGDNodes", "getInstance_0", [])
            let l__l_a_y_o_u_t = jr.JStr("PortraitBases")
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

fn c11_m26__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.call(this, "process_0", [])
}

fn c11_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17699)])
            c11_jfields(this)
    this
}

fn c11_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17699GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17699GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17699", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c11_m25__process), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c11_m26__processgd), 
            jr.Method("jinit_0", [], False, c11_jinit23)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GD0Action1GDNodes$GD17727GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17727", jr.JStr("B: Action nodeId=N83263 - 17727 type=ResizableCapability::ResizableBehavior::SetSize parameters=Background,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,"))
    jr.JNull
}

fn c12_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c12_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17727")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c12_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17727")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c12_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c12_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17727")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17727GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c12_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c12_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c12_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17727)])
            c12_jfields(this)
    this
}

fn c12_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17727GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17727GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17727", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c12_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c12_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c12_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c12_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c12_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c12_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c12_jinit23)],
        c12_jfields,
        c12_jclinit,
    )
}

// class GD0Action1GDNodes$GD17748GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17748", jr.JStr("B: Action nodeId=N83284 - 17748 type=ScalableCapability::ScalableBehavior::SetValue parameters=Background,Scale,=,58 / 100,"))
    jr.JNull
}

fn c13_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c13_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "size_0", []))
                let l__background_g_d_game_layer = jr.cell(jr.JNull)
                let l__background = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__background_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "get_1", [jr.get(l_index)]))
                    jr.set(l__background, jr.get_field(jr.get(l__background_g_d_game_layer), "gdObject"))
                    jr.set_field(jr.get(l__background), "scaleY", jr.as_f(jr.to_f(jr.div(jr.JInt(58), jr.JInt(100)))))
                    jr.set_field(jr.get(l__background), "scaleX", jr.as_f(jr.get_field(jr.get(l__background), "scaleY")))
                    jr.call(jr.get(l__background_g_d_game_layer), "setScalable_0", [])
                    jr.call(jr.get(l__background_g_d_game_layer), "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17748")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c13_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l__background_g_d_game_layer = jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "get_1", [l_index])
                let l__background = jr.get_field(l__background_g_d_game_layer, "gdObject")
                jr.set_field(l__background, "scaleY", jr.to_f(jr.div(jr.JInt(58), jr.JInt(100))))
                jr.set_field(l__background, "scaleX", jr.get_field(l__background, "scaleY"))
                jr.call(l__background_g_d_game_layer, "setScalable_0", [])
                jr.call(l__background_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17748")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c13_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c13_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__background_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(8))
                let l__background = jr.get_field(l__background_g_d_game_layer, "gdObject")
                jr.set_field(l__background, "scaleY", jr.to_f(jr.div(jr.JInt(58), jr.JInt(100))))
                jr.set_field(l__background, "scaleX", jr.get_field(l__background, "scaleY"))
                jr.call(l__background_g_d_game_layer, "setScalable_0", [])
                jr.call(l__background_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17748")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17748GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c13_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c13_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c13_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17748)])
            c13_jfields(this)
    this
}

fn c13_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17748GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17748GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17748", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c13_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c13_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c13_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c13_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c13_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c13_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c13_jinit23)],
        c13_jfields,
        c13_jclinit,
    )
}

// class GD0Action1GDNodes$GD17778GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17778", jr.JStr("B: Action nodeId=N83314 - 17778 type=SetY parameters=Base,=,(Base.Y() - 362 - 156 - 444) + this.gdUtil.SceneWindowHeight(),"))
    jr.JNull
}

fn c14_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c14_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__base), "setY_1", [jr.add(jr.sub(jr.sub(jr.sub(jr.call(jr.get(l__base), "Y_0", []), jr.JInt(362)), jr.JInt(156)), jr.JInt(444)), jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []))])
                    jr.call(jr.get(l__base_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17778GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17778GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17778")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17778GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c14_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c14_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(19))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base, "setY_1", [jr.add(jr.sub(jr.sub(jr.sub(jr.call(l__base, "Y_0", []), jr.JInt(362)), jr.JInt(156)), jr.JInt(444)), jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []))])
                jr.call(l__base_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17778GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17778GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17778")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17778GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c14_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c14_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c14_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17778)])
            c14_jfields(this)
    this
}

fn c14_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17778GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17778GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17778", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c14_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c14_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c14_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c14_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c14_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c14_jinit23)],
        c14_jfields,
        c14_jclinit,
    )
}

// class GD0Action1GDNodes$GD17836GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17836", jr.JStr("B: Action nodeId=N83372 - 17836 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,LandscapeBases,0,0,1,"))
    jr.JNull
}

fn c15_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c15_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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

fn c15_m26__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.call(this, "process_0", [])
}

fn c15_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17836)])
            c15_jfields(this)
    this
}

fn c15_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17836GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17836GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17836", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c15_m25__process), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c15_m26__processgd), 
            jr.Method("jinit_0", [], False, c15_jinit23)],
        c15_jfields,
        c15_jclinit,
    )
}

// class GD0Action1GDNodes$GD17885GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17885", jr.JStr("B: Action nodeId=N83421 - 17885 type=ScalableCapability::ScalableBehavior::SetValue parameters=Background,Scale,=,116 / 100,"))
    jr.JNull
}

fn c16_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c16_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "size_0", []))
                let l__background_g_d_game_layer = jr.cell(jr.JNull)
                let l__background = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__background_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "get_1", [jr.get(l_index)]))
                    jr.set(l__background, jr.get_field(jr.get(l__background_g_d_game_layer), "gdObject"))
                    jr.set_field(jr.get(l__background), "scaleY", jr.as_f(jr.to_f(jr.div(jr.JInt(116), jr.JInt(100)))))
                    jr.set_field(jr.get(l__background), "scaleX", jr.as_f(jr.get_field(jr.get(l__background), "scaleY")))
                    jr.call(jr.get(l__background_g_d_game_layer), "setScalable_0", [])
                    jr.call(jr.get(l__background_g_d_game_layer), "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17885")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c16_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l__background_g_d_game_layer = jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "get_1", [l_index])
                let l__background = jr.get_field(l__background_g_d_game_layer, "gdObject")
                jr.set_field(l__background, "scaleY", jr.to_f(jr.div(jr.JInt(116), jr.JInt(100))))
                jr.set_field(l__background, "scaleX", jr.get_field(l__background, "scaleY"))
                jr.call(l__background_g_d_game_layer, "setScalable_0", [])
                jr.call(l__background_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17885")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c16_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c16_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__background_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(8))
                let l__background = jr.get_field(l__background_g_d_game_layer, "gdObject")
                jr.set_field(l__background, "scaleY", jr.to_f(jr.div(jr.JInt(116), jr.JInt(100))))
                jr.set_field(l__background, "scaleX", jr.get_field(l__background, "scaleY"))
                jr.call(l__background_g_d_game_layer, "setScalable_0", [])
                jr.call(l__background_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17885")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17885GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c16_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c16_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c16_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17885)])
            c16_jfields(this)
    this
}

fn c16_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17885GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17885GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17885", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c16_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c16_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c16_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c16_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c16_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c16_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c16_jinit23)],
        c16_jfields,
        c16_jclinit,
    )
}

// class GD0Action1GDNodes$GD17915GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_17915", jr.JStr("B: Action nodeId=N83451 - 17915 type=SetY parameters=Base,=,(Base.Y() - 362 - 156 - 30) + this.gdUtil.SceneWindowHeight(),"))
    jr.JNull
}

fn c17_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c17_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__base), "setY_1", [jr.add(jr.sub(jr.sub(jr.sub(jr.call(jr.get(l__base), "Y_0", []), jr.JInt(362)), jr.JInt(156)), jr.JInt(30)), jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []))])
                    jr.call(jr.get(l__base_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17915GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17915GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17915")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17915GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c17_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c17_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(19))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__base, "setY_1", [jr.add(jr.sub(jr.sub(jr.sub(jr.call(l__base, "Y_0", []), jr.JInt(362)), jr.JInt(156)), jr.JInt(30)), jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []))])
                jr.call(l__base_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD17915GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17915GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_17915")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD17915GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c17_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c17_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c17_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17915)])
            c17_jfields(this)
    this
}

fn c17_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD17915GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD17915GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_17915", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c17_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c17_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c17_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c17_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c17_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c17_jinit23)],
        c17_jfields,
        c17_jclinit,
    )
}

// class GD0Action1GDNodes$GD18005GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18005", jr.JStr("B: Action nodeId=N83541 - 18005 type=Create parameters=,Invader1,this.gdUtil.Variable(this.globals.invader1Count) * 64,24,,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c18_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c18_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader1_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList")
            let l__invader1 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader1GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader1Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader1Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME")])
            jr.call(l__invader1, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader1Count")]), jr.JInt(64)), jr.JInt(24), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader1])
            jr.call(this, "processEnd_0", [])
    jr.JBool(True)
}

fn c18_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader1_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList")
            let l__invader1 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader1GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader1Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader1Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME")])
            jr.call(l__invader1, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader1Count")]), jr.JInt(64)), jr.JInt(24), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader1])
    jr.JBool(True)
}

fn c18_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
            jr.call_super("GDNode", this, "processCreateStats_1", [l_gd_object])
            let l_string_builder = jr.new("StringMaker", [])
            let l__invader1_g_d_game_layer = jr.cell(jr.JNull)
            case jr.truth(jr.lt(jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader1CacheGDGameLayerList"), "size_0", []), jr.JInt(1))) {
                True -> {
                case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(4)), jr.get_static("Integer", "MAX_VALUE"))) {
                    True -> {
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(4), jr.JInt(0))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l__invader1_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "resources"), "Invader1GDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [jr.to_i(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(4)))]), "toString_0", []), l_gd_object, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(4), jr.add(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(4)), jr.JInt(1)))
                Nil
            }
                False -> {
                jr.set(l__invader1_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader1CacheGDGameLayerList"), "removeAt_1", [jr.JInt(0)]))
                jr.call(jr.get(l__invader1_g_d_game_layer), "setGDObject_1", [l_gd_object])
                Nil
            }
            }
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(4), jr.get(l__invader1_g_d_game_layer))
            jr.call(jr.get(l__invader1_g_d_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList"), "add_1", [jr.get(l__invader1_g_d_game_layer)])
            jr.set_field(this, "createdGameLayer", jr.get(l__invader1_g_d_game_layer))
    jr.JBool(False)
}

fn c18_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c18_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            let l__invader1_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList")
            let l__invader1 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader1GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader1Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader1Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME")])
            jr.call(l__invader1, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader1Count")]), jr.JInt(64)), jr.JInt(24), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader1])
    jr.JBool(False)
}

fn c18_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader1_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList")
                let l__invader1 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader1GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader1Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader1Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME")])
                jr.call(l__invader1, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader1Count")]), jr.JInt(64)), jr.JInt(24), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__invader1])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18005GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18005GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18005")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18005GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c18_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c18_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c18_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processEndStats_0", [])
            case jr.truth(jr.ne(jr.get_field(this, "createdGameLayer"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                True -> {
                let l__invader1_g_d_game_layer = jr.get_field(this, "createdGameLayer")
                jr.call(l__invader1_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__invader1_g_d_game_layer])
                Nil
            }
                False -> {
                Nil
            }
            }
    jr.JNull
}

fn c18_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18005)])
            c18_jfields(this)
    this
}

fn c18_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18005GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18005GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18005", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c18_m25__process), 
            jr.Method("processCreate_0", [], False, c18_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c18_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c18_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c18_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c18_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c18_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c18_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c18_m34__processend), 
            jr.Method("jinit_0", [], False, c18_jinit23)],
        c18_jfields,
        c18_jclinit,
    )
}

// class GD0Action1GDNodes$GD18027GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18027", jr.JStr("B: Action nodeId=N83563 - 18027 type=ModVarScene parameters=invader1Count,+,1,"))
    jr.JNull
}

fn c19_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c19_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "invader1Count") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "invader1Count", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18027GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18027GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18027")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18027GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c19_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c19_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "invader1Count") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "invader1Count", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18027GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18027GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18027")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18027GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(18027)])
            c19_jfields(this)
    this
}

fn c19_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18027GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18027GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18027", jr.JNull)],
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

// class GD0Action1GDNodes$GD18045GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18045", jr.JStr("B: Action nodeId=N83581 - 18045 type=Create parameters=,Invader2,this.gdUtil.Variable(this.globals.invader2Count) * 64,88,,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c20_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c20_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__invader2_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList")
            let l__invader2 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader2GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader2Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader2Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME")])
            jr.call(l__invader2, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader2Count")]), jr.JInt(64)), jr.JInt(88), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader2])
            jr.call(this, "processEnd_0", [])
    jr.JBool(True)
}

fn c20_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__invader2_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList")
            let l__invader2 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader2GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader2Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader2Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME")])
            jr.call(l__invader2, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader2Count")]), jr.JInt(64)), jr.JInt(88), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader2])
    jr.JBool(True)
}

fn c20_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
            jr.call_super("GDNode", this, "processCreateStats_1", [l_gd_object])
            let l_string_builder = jr.new("StringMaker", [])
            let l__invader2_g_d_game_layer = jr.cell(jr.JNull)
            case jr.truth(jr.lt(jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader2CacheGDGameLayerList"), "size_0", []), jr.JInt(1))) {
                True -> {
                case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(5)), jr.get_static("Integer", "MAX_VALUE"))) {
                    True -> {
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(5), jr.JInt(0))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l__invader2_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "resources"), "Invader2GDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [jr.to_i(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(5)))]), "toString_0", []), l_gd_object, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(5), jr.add(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(5)), jr.JInt(1)))
                Nil
            }
                False -> {
                jr.set(l__invader2_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader2CacheGDGameLayerList"), "removeAt_1", [jr.JInt(0)]))
                jr.call(jr.get(l__invader2_g_d_game_layer), "setGDObject_1", [l_gd_object])
                Nil
            }
            }
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(5), jr.get(l__invader2_g_d_game_layer))
            jr.call(jr.get(l__invader2_g_d_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList"), "add_1", [jr.get(l__invader2_g_d_game_layer)])
            jr.set_field(this, "createdGameLayer", jr.get(l__invader2_g_d_game_layer))
    jr.JBool(False)
}

fn c20_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c20_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__invader2_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList")
            let l__invader2 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader2GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader2Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader2Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME")])
            jr.call(l__invader2, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader2Count")]), jr.JInt(64)), jr.JInt(88), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader2])
    jr.JBool(False)
}

fn c20_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                let l__invader2_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList")
                let l__invader2 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader2GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader2Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader2Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME")])
                jr.call(l__invader2, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader2Count")]), jr.JInt(64)), jr.JInt(88), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__invader2])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18045GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18045GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18045")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18045GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c20_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c20_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c20_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processEndStats_0", [])
            case jr.truth(jr.ne(jr.get_field(this, "createdGameLayer"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                True -> {
                let l__invader2_g_d_game_layer = jr.get_field(this, "createdGameLayer")
                jr.call(l__invader2_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__invader2_g_d_game_layer])
                Nil
            }
                False -> {
                Nil
            }
            }
    jr.JNull
}

fn c20_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18045)])
            c20_jfields(this)
    this
}

fn c20_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18045GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18045GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18045", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c20_m25__process), 
            jr.Method("processCreate_0", [], False, c20_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c20_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c20_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c20_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c20_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c20_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c20_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c20_m34__processend), 
            jr.Method("jinit_0", [], False, c20_jinit23)],
        c20_jfields,
        c20_jclinit,
    )
}

// class GD0Action1GDNodes$GD18067GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18067", jr.JStr("B: Action nodeId=N83603 - 18067 type=ModVarScene parameters=invader2Count,+,1,"))
    jr.JNull
}

fn c21_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c21_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "invader2Count") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "invader2Count", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18067GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18067GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18067")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18067GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c21_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c21_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "invader2Count") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "invader2Count", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18067GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18067GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18067")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18067GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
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
            jr.super_init("GDNode", this, [jr.JInt(18067)])
            c21_jfields(this)
    this
}

fn c21_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18067GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18067GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18067", jr.JNull)],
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

// class GD0Action1GDNodes$GD18085GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18085", jr.JStr("B: Action nodeId=N83621 - 18085 type=Create parameters=,Invader3,this.gdUtil.Variable(this.globals.invader3Count) * 64,152,,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c22_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c22_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
            let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
            let l__invader3_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList")
            let l__invader3 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader3GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader3Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader3Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME")])
            jr.call(l__invader3, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader3Count")]), jr.JInt(64)), jr.JInt(152), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader3])
            jr.call(this, "processEnd_0", [])
    jr.JBool(True)
}

fn c22_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
            let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
            let l__invader3_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList")
            let l__invader3 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader3GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader3Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader3Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME")])
            jr.call(l__invader3, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader3Count")]), jr.JInt(64)), jr.JInt(152), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader3])
    jr.JBool(True)
}

fn c22_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
            jr.call_super("GDNode", this, "processCreateStats_1", [l_gd_object])
            let l_string_builder = jr.new("StringMaker", [])
            let l__invader3_g_d_game_layer = jr.cell(jr.JNull)
            case jr.truth(jr.lt(jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader3CacheGDGameLayerList"), "size_0", []), jr.JInt(1))) {
                True -> {
                case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(6)), jr.get_static("Integer", "MAX_VALUE"))) {
                    True -> {
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(6), jr.JInt(0))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l__invader3_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "resources"), "Invader3GDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [jr.to_i(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(6)))]), "toString_0", []), l_gd_object, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(6), jr.add(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(6)), jr.JInt(1)))
                Nil
            }
                False -> {
                jr.set(l__invader3_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader3CacheGDGameLayerList"), "removeAt_1", [jr.JInt(0)]))
                jr.call(jr.get(l__invader3_g_d_game_layer), "setGDObject_1", [l_gd_object])
                Nil
            }
            }
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(6), jr.get(l__invader3_g_d_game_layer))
            jr.call(jr.get(l__invader3_g_d_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList"), "add_1", [jr.get(l__invader3_g_d_game_layer)])
            jr.set_field(this, "createdGameLayer", jr.get(l__invader3_g_d_game_layer))
    jr.JBool(False)
}

fn c22_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c22_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
            let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
            let l__invader3_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList")
            let l__invader3 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader3GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader3Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader3Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME")])
            jr.call(l__invader3, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader3Count")]), jr.JInt(64)), jr.JInt(152), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__invader3])
    jr.JBool(False)
}

fn c22_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
                let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
                let l__invader3_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList")
                let l__invader3 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Invader3GDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "Invader3Height_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "Invader3Height_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME")])
                jr.call(l__invader3, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.mul(jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "invader3Count")]), jr.JInt(64)), jr.JInt(152), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__invader3])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18085GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18085GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18085")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18085GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c22_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c22_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c22_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processEndStats_0", [])
            case jr.truth(jr.ne(jr.get_field(this, "createdGameLayer"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                True -> {
                let l__invader3_g_d_game_layer = jr.get_field(this, "createdGameLayer")
                jr.call(l__invader3_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__invader3_g_d_game_layer])
                Nil
            }
                False -> {
                Nil
            }
            }
    jr.JNull
}

fn c22_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18085)])
            c22_jfields(this)
    this
}

fn c22_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18085GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18085GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18085", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c22_m25__process), 
            jr.Method("processCreate_0", [], False, c22_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c22_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c22_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c22_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c22_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c22_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c22_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c22_m34__processend), 
            jr.Method("jinit_0", [], False, c22_jinit23)],
        c22_jfields,
        c22_jclinit,
    )
}

// class GD0Action1GDNodes$GD18107GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18107", jr.JStr("B: Action nodeId=N83643 - 18107 type=ModVarScene parameters=invader3Count,+,1,"))
    jr.JNull
}

fn c23_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c23_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "invader3Count") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "invader3Count", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18107GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18107GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18107")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18107GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c23_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c23_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "invader3Count") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "invader3Count", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18107GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18107GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18107")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18107GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c23_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c23_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c23_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18107)])
            c23_jfields(this)
    this
}

fn c23_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18107GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18107GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18107", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c23_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c23_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c23_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c23_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c23_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c23_jinit23)],
        c23_jfields,
        c23_jclinit,
    )
}

// class GD0Action1GDNodes$GD18168GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18168", jr.JStr("B: Action nodeId=N83704 - 18168 type=ModVarGlobalTxt parameters=player_turnleft_key,=,a,"))
    jr.set_field(this, "__A", jr.JStr("a"))
    jr.JNull
}

fn c24_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c24_m26__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.set_field(jr.get_field(this, "gameGlobals"), "player_turnleft_key", jr.get_field(this, "__A"))
    jr.JBool(True)
}

fn c24_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c24_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "gameGlobals"), "player_turnleft_key", jr.JStr("a"))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18168GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18168GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18168")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18168GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c24_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c24_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c24_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18168)])
            c24_jfields(this)
    this
}

fn c24_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18168GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18168GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18168", jr.JNull), #("__A", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c24_m26__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c24_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c24_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c24_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c24_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c24_jinit23)],
        c24_jfields,
        c24_jclinit,
    )
}

// class GD0Action1GDNodes$GD18338GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18338", jr.JStr("B: Action nodeId=N83874 - 18338 type=Hide parameters=Left,"))
    jr.JNull
}

fn c25_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c25_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList")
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

fn c25_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processIndexStats_1", [l_index3])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList")
            let l_gd_game_layer = jr.call(l_gd_game_layer_list, "get_1", [l_index3])
            jr.call(l_gd_game_layer, "setVisible_1", [jr.JBool(False)])
    jr.JBool(True)
}

fn c25_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c25_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(l__left_g_d_game_layer, "setVisible_1", [jr.JBool(False)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18338GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18338GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18338")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18338GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c25_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c25_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c25_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18338)])
            c25_jfields(this)
    this
}

fn c25_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18338GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18338GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18338", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c25_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c25_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c25_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c25_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c25_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c25_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c25_jinit23)],
        c25_jfields,
        c25_jclinit,
    )
}

// class GD0Action1GDNodes$GD18438GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18438", jr.JStr("B: Action nodeId=N83974 - 18438 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),"))
    jr.JNull
}

fn c26_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c26_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "randomValue", jr.as_i(jr.call(jr.get_field(this, "gdUtil"), "Random_1", [jr.JInt(30)])))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18438GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18438GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18438")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18438GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c26_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c26_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                jr.set_field(jr.get_field(this, "globals"), "randomValue", jr.as_i(jr.call(jr.get_field(this, "gdUtil"), "Random_1", [jr.JInt(30)])))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18438GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18438GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18438")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18438GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c26_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18438)])
            c26_jfields(this)
    this
}

fn c26_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18438GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18438GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18438", jr.JNull)],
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

// class GD0Action1GDNodes$GD18506GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18506", jr.JStr("B: Action nodeId=N84042 - 18506 type=Create parameters=,Bomb,Invader1.X() + (Invader1.Width(null) / 2),Invader1.Y(),,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c27_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c27_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader1, "X_0", []), jr.div(jr.call(l__invader1, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader1, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
            jr.call(this, "processEnd_0", [])
    jr.JBool(True)
}

fn c27_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader1, "X_0", []), jr.div(jr.call(l__invader1, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader1, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
    jr.JBool(True)
}

fn c27_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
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

fn c27_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c27_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
            let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
            let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
            jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader1, "X_0", []), jr.div(jr.call(l__invader1, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader1, "Y_0", []), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__bomb])
    jr.JBool(False)
}

fn c27_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                let l__bomb = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "BombHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "BOMB_OBJECT_NAME")])
                jr.call(l__bomb, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.add(jr.call(l__invader1, "X_0", []), jr.div(jr.call(l__invader1, "Width_1", [jr.JNull]), jr.JInt(2))), jr.call(l__invader1, "Y_0", []), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__bomb])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18506GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18506GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18506")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18506GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c27_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c27_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c27_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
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

fn c27_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18506)])
            c27_jfields(this)
    this
}

fn c27_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18506GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18506GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18506", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c27_m25__process), 
            jr.Method("processCreate_0", [], False, c27_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c27_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c27_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c27_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c27_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c27_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c27_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c27_m34__processend), 
            jr.Method("jinit_0", [], False, c27_jinit23)],
        c27_jfields,
        c27_jclinit,
    )
}

// class GD0Action1GDNodes$GD18528GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18528", jr.JStr("B: Action nodeId=N84064 - 18528 type=ModVarScene parameters=bombCount,+,1,"))
    jr.JNull
}

fn c28_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c28_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18528GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18528GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18528")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18528GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c28_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c28_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.add(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18528GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18528GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18528")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18528GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c28_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c28_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c28_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18528)])
            c28_jfields(this)
    this
}

fn c28_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18528GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18528GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18528", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c28_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c28_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c28_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c28_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c28_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c28_jinit23)],
        c28_jfields,
        c28_jclinit,
    )
}

// class GD0Action1GDNodes$GD18556GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18556", jr.JStr("B: Action nodeId=N84092 - 18556 type=MettreX parameters=Invader2,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"))
    jr.JNull
}

fn c29_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c29_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__invader2), "setX_1", [jr.add(jr.get_field(jr.get(l__invader2), "xP"), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyDirection")])))])
                    jr.call(jr.get(l__invader2_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18556GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18556GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18556")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18556GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c29_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c29_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
                let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
                jr.call(l__invader2, "setX_1", [jr.add(jr.get_field(l__invader2, "xP"), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyDirection")])))])
                jr.call(l__invader2_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18556GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18556GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18556")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18556GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c29_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18556)])
            c29_jfields(this)
    this
}

fn c29_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18556GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18556GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18556", jr.JNull)],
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

// class GD0Action1GDNodes$GD18716GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18716", jr.JStr("B: Action nodeId=N84252 - 18716 type=MettreX parameters=Invader3,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"))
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
                    jr.call(jr.get(l__invader3), "setX_1", [jr.add(jr.get_field(jr.get(l__invader3), "xP"), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyDirection")])))])
                    jr.call(jr.get(l__invader3_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18716GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18716GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18716")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18716GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.call(l__invader3, "setX_1", [jr.add(jr.get_field(l__invader3, "xP"), jr.mul(jr.JInt(20), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "enemyDirection")])))])
                jr.call(l__invader3_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18716GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18716GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18716")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18716GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c30_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18716)])
            c30_jfields(this)
    this
}

fn c30_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18716GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18716GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18716", jr.JNull)],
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

// class GD0Action1GDNodes$GD18895GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18895", jr.JStr("B: Action nodeId=N84431 - 18895 type=ResetTimer parameters=,InvaderTimer,"))
    jr.JNull
}

fn c31_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c31_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "InvaderTimerTimeDelayHelper"), "setStartTime_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "lastStartTime")])
    jr.JBool(True)
}

fn c31_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c31_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c31_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18895GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18895GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18895")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18895GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c31_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c31_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c31_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18895)])
            c31_jfields(this)
    this
}

fn c31_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18895GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18895GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18895", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c31_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c31_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c31_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c31_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c31_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c31_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c31_jinit23)],
        c31_jfields,
        c31_jclinit,
    )
}

// class GD0Action1GDNodes$GD18909GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_18909", jr.JStr("B: Action nodeId=N84445 - 18909 type=PlaySoundOnChannel parameters=,lowrandom.ogg,0,30,100,,"))
    jr.JNull
}

fn c32_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c32_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_sound = jr.call_static("GDLowrandomSound", "getInstance_0", [])
                let l_player = jr.call(l_sound, "getPlayerP_0", [])
                let l_left_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_right_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_volume = jr.as_i(jr.JInt(100))
                jr.set(l_left_volume, jr.as_i(l_volume))
                jr.set(l_right_volume, jr.as_i(l_volume))
                jr.call(l_player, "setVolume_2", [jr.get(l_left_volume), jr.get(l_right_volume)])
                case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(0)), "contains_1", [l_sound]))) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(0)), "add_1", [l_sound])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_player, "start_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18909GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_18909"), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18909GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c32_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c32_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c32_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD18909GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18909GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_18909")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD18909GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c32_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c32_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c32_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18909)])
            c32_jfields(this)
    this
}

fn c32_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD18909GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD18909GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_18909", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c32_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c32_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c32_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c32_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c32_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c32_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c32_jinit23)],
        c32_jfields,
        c32_jclinit,
    )
}

// class GD0Action1GDNodes$GD19095GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19095", jr.JStr("B: Action nodeId=N84631 - 19095 type=ModVarScene parameters=enemyDirection,=,-1,"))
    jr.JNull
}

fn c33_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c33_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "enemyDirection", jr.as_i(jr.JInt(-1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19095GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19095GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19095")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19095GDNode", "commonStrings"), "PROCESS"), l_e])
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
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.set_field(jr.get_field(this, "globals"), "enemyDirection", jr.as_i(jr.JInt(-1)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19095GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19095GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19095")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19095GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(19095)])
            c33_jfields(this)
    this
}

fn c33_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19095GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19095GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19095", jr.JNull)],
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

// class GD0Action1GDNodes$GD19259GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19259", jr.JStr("B: Action nodeId=N84795 - 19259 type=ModVarScene parameters=delayNominator,=,125 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"))
    jr.JNull
}

fn c34_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c34_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(125), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19259GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19259GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19259")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19259GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c34_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c34_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(125), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19259GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19259GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19259")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19259GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c34_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c34_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c34_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19259)])
            c34_jfields(this)
    this
}

fn c34_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19259GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19259GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19259", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c34_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c34_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c34_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c34_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c34_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c34_jinit23)],
        c34_jfields,
        c34_jclinit,
    )
}

// class GD0Action1GDNodes$GD19277GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19277", jr.JStr("B: Action nodeId=N84813 - 19277 type=ModVarScene parameters=BOMB_MAX,=,9,"))
    jr.JNull
}

fn c35_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c35_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(9)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19277GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19277GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19277")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19277GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(9)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19277GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19277GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19277")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19277GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(19277)])
            c35_jfields(this)
    this
}

fn c35_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19277GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19277GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19277", jr.JNull)],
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

// class GD0Action1GDNodes$GD19319GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19319", jr.JStr("B: Action nodeId=N84855 - 19319 type=ModVarScene parameters=delayNominator,=,200 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"))
    jr.JNull
}

fn c36_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c36_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(200), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19319GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19319GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19319")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19319GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(200), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19319GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19319GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19319")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19319GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(19319)])
            c36_jfields(this)
    this
}

fn c36_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19319GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19319GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19319", jr.JNull)],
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

// class GD0Action1GDNodes$GD19337GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19337", jr.JStr("B: Action nodeId=N84873 - 19337 type=ModVarScene parameters=BOMB_MAX,=,8,"))
    jr.JNull
}

fn c37_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c37_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(8)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19337GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19337GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19337")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19337GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(8)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19337GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19337GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19337")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19337GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(19337)])
            c37_jfields(this)
    this
}

fn c37_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19337GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19337GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19337", jr.JNull)],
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

// class GD0Action1GDNodes$GD19379GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19379", jr.JStr("B: Action nodeId=N84915 - 19379 type=ModVarScene parameters=delayNominator,=,300 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"))
    jr.JNull
}

fn c38_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c38_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(300), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19379GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19379GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19379")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19379GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(300), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19379GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19379GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19379")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19379GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(19379)])
            c38_jfields(this)
    this
}

fn c38_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19379GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19379GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19379", jr.JNull)],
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

// class GD0Action1GDNodes$GD19397GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19397", jr.JStr("B: Action nodeId=N84933 - 19397 type=ModVarScene parameters=BOMB_MAX,=,7,"))
    jr.JNull
}

fn c39_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c39_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(7)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19397GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19397GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19397")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19397GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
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
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(7)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19397GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19397GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19397")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19397GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c39_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c39_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c39_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19397)])
            c39_jfields(this)
    this
}

fn c39_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19397GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19397GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19397", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c39_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c39_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c39_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c39_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c39_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c39_jinit23)],
        c39_jfields,
        c39_jclinit,
    )
}

// class GD0Action1GDNodes$GD19439GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19439", jr.JStr("B: Action nodeId=N84975 - 19439 type=ModVarScene parameters=delayNominator,=,400 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"))
    jr.JNull
}

fn c40_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c40_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(400), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19439GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19439GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19439")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19439GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c40_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c40_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(400), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19439GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19439GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19439")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19439GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c40_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c40_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c40_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19439)])
            c40_jfields(this)
    this
}

fn c40_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19439GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19439GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19439", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c40_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c40_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c40_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c40_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c40_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c40_jinit23)],
        c40_jfields,
        c40_jclinit,
    )
}

// class GD0Action1GDNodes$GD19457GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19457", jr.JStr("B: Action nodeId=N84993 - 19457 type=ModVarScene parameters=BOMB_MAX,=,6,"))
    jr.JNull
}

fn c41_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c41_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(6)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19457GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19457GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19457")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19457GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c41_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c41_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(6)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19457GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19457GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19457")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19457GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c41_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c41_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c41_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19457)])
            c41_jfields(this)
    this
}

fn c41_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19457GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19457GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19457", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c41_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c41_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c41_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c41_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c41_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c41_jinit23)],
        c41_jfields,
        c41_jclinit,
    )
}

// class GD0Action1GDNodes$GD19499GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19499", jr.JStr("B: Action nodeId=N85035 - 19499 type=ModVarScene parameters=delayNominator,=,500 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"))
    jr.JNull
}

fn c42_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c42_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(500), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19499GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19499GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19499")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19499GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c42_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c42_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "delayNominator", jr.as_i(jr.div(jr.mul(jr.JInt(500), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19499GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19499GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19499")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19499GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(19499)])
            c42_jfields(this)
    this
}

fn c42_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19499GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19499GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19499", jr.JNull)],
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

// class GD0Action1GDNodes$GD19517GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19517", jr.JStr("B: Action nodeId=N85053 - 19517 type=ModVarScene parameters=BOMB_MAX,=,6,"))
    jr.JNull
}

fn c43_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c43_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(6)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19517GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19517GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19517")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19517GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c43_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c43_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "BOMB_MAX", jr.as_i(jr.JInt(6)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19517GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19517GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19517")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19517GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c43_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c43_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c43_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19517)])
            c43_jfields(this)
    this
}

fn c43_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19517GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19517GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19517", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c43_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c43_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c43_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c43_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c43_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c43_jinit23)],
        c43_jfields,
        c43_jclinit,
    )
}

// class GD0Action1GDNodes$GD19578GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19578", jr.JStr("B: Action nodeId=N85114 - 19578 type=ShowLayer parameters=,Overlay,"))
    jr.JNull
}

fn c44_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c44_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c44_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c44_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19578GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19578GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19578")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19578GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c44_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19578)])
            c44_jfields(this)
    this
}

fn c44_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19578GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19578GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19578", jr.JNull)],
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

// class GD0Action1GDNodes$GD19606GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19606", jr.JStr("B: Action nodeId=N85142 - 19606 type=Show parameters=Right,,"))
    jr.JNull
}

fn c45_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c45_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList")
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

fn c45_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processIndexStats_1", [l_index3])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList")
            let l_gd_game_layer = jr.call(l_gd_game_layer_list, "get_1", [l_index3])
            jr.call(l_gd_game_layer, "setVisible_1", [jr.JBool(True)])
    jr.JBool(True)
}

fn c45_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c45_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(l__right_g_d_game_layer, "setVisible_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19606GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19606GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19606")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19606GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c45_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c45_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c45_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19606)])
            c45_jfields(this)
    this
}

fn c45_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19606GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19606GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19606", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c45_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c45_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c45_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c45_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c45_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c45_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c45_jinit23)],
        c45_jfields,
        c45_jclinit,
    )
}

// class GD0Action1GDNodes$GD19699GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19699", jr.JStr("B: Action nodeId=N85235 - 19699 type=MettreX parameters=Ship,-,180 * this.gdUtil.TimeDelta(),"))
    jr.JNull
}

fn c46_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c46_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__ship), "setX_1", [jr.sub(jr.to_d(jr.get_field(jr.get(l__ship), "xP")), jr.mul(jr.JDouble(180.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])))])
                    jr.call(jr.get(l__ship_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19699GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19699GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19699")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19699GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c46_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c46_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(l__ship, "setX_1", [jr.sub(jr.to_d(jr.get_field(l__ship, "xP")), jr.mul(jr.JDouble(180.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])))])
                jr.call(l__ship_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19699GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19699GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19699")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19699GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c46_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c46_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c46_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19699)])
            c46_jfields(this)
    this
}

fn c46_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19699GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19699GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19699", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c46_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c46_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c46_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c46_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c46_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c46_jinit23)],
        c46_jfields,
        c46_jclinit,
    )
}

// class GD0Action1GDNodes$GD19766GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19766", jr.JStr("B: Action nodeId=N85302 - 19766 type=MettreX parameters=Ship,+,180 * this.gdUtil.TimeDelta(),"))
    jr.JNull
}

fn c47_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c47_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19766GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19766GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19766")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19766GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c47_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c47_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19766GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19766GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19766")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19766GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c47_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c47_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c47_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19766)])
            c47_jfields(this)
    this
}

fn c47_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19766GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19766GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19766", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c47_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c47_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c47_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c47_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c47_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c47_jinit23)],
        c47_jfields,
        c47_jclinit,
    )
}

// class GD0Action1GDNodes$GD19855GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19855", jr.JStr("B: Action nodeId=N85391 - 19855 type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,"))
    jr.JNull
}

fn c48_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c48_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19855GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_19855"), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19855GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c48_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c48_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c48_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19855GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19855GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19855")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19855GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c48_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c48_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c48_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19855)])
            c48_jfields(this)
    this
}

fn c48_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19855GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19855GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19855", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c48_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c48_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c48_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c48_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c48_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c48_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c48_jinit23)],
        c48_jfields,
        c48_jclinit,
    )
}

// class GD0Action1GDNodes$GD19948GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_19948", jr.JStr("B: Action nodeId=N85484 - 19948 type=MettreX parameters=Ship,-,180 * this.gdUtil.TimeDelta(),"))
    jr.JNull
}

fn c49_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c49_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                    jr.call(jr.get(l__ship), "setX_1", [jr.sub(jr.to_d(jr.get_field(jr.get(l__ship), "xP")), jr.mul(jr.JDouble(180.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])))])
                    jr.call(jr.get(l__ship_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19948GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19948GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19948")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19948GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c49_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c49_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(l__ship, "setX_1", [jr.sub(jr.to_d(jr.get_field(l__ship, "xP")), jr.mul(jr.JDouble(180.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])))])
                jr.call(l__ship_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD19948GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19948GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_19948")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD19948GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c49_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c49_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.call(l_gd_object, "setX_1", [l_x])
    jr.JNull
}

fn c49_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19948)])
            c49_jfields(this)
    this
}

fn c49_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD19948GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD19948GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_19948", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c49_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c49_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c49_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c49_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c49_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c49_jinit23)],
        c49_jfields,
        c49_jclinit,
    )
}

// class GD0Action1GDNodes$GD20168GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20168", jr.JStr("B: Action nodeId=N85704 - 20168 type=Delete parameters=Bullet,,"))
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
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(25))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20168GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20168GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20168")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20168GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c50_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(25))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20168GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20168GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20168")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20168GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(20168)])
            c50_jfields(this)
    this
}

fn c50_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20168GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20168GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20168", jr.JNull)],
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

// class GD0Action1GDNodes$GD20196GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20196", jr.JStr("B: Action nodeId=N85732 - 20196 type=ModVarScene parameters=enemyCount,-,1,"))
    jr.JNull
}

fn c51_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c51_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "enemyCount") }, fn(jv) { jr.sub(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "enemyCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20196GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20196GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20196")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20196GDNode", "commonStrings"), "PROCESS"), l_e])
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
                let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(25))
                let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "enemyCount") }, fn(jv) { jr.sub(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "enemyCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20196GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20196GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20196")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20196GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(20196)])
            c51_jfields(this)
    this
}

fn c51_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20196GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20196GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20196", jr.JNull)],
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

// class GD0Action1GDNodes$GD20296GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20296", jr.JStr("B: Action nodeId=N85832 - 20296 type=Delete parameters=Bomb,,"))
    jr.JNull
}

fn c52_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c52_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "BombRemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__bomb_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__bomb_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(16), jr.get(l__bomb_g_d_game_layer))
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
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(41))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.call(l__bomb_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20296GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20296GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20296")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20296GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c52_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(41))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.call(l__bomb_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20296GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20296GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20296")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20296GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(20296)])
            c52_jfields(this)
    this
}

fn c52_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20296GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20296GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20296", jr.JNull)],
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

// class GD0Action1GDNodes$GD20328GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20328", jr.JStr("B: Action nodeId=N85864 - 20328 type=PlaySoundOnChannel parameters=,retro_explosion_short_07.ogg,2,30,100,,"))
    jr.JNull
}

fn c53_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c53_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_sound = jr.call_static("GDRetroExplosionShort07Sound", "getInstance_0", [])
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20328GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_20328"), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20328GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c53_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c53_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c53_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20328GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20328GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20328")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20328GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c53_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c53_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c53_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20328)])
            c53_jfields(this)
    this
}

fn c53_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20328GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20328GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20328", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c53_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c53_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c53_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c53_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c53_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c53_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c53_jinit23)],
        c53_jfields,
        c53_jclinit,
    )
}

// class GD0Action1GDNodes$GD20378GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20378", jr.JStr("B: Action nodeId=N85914 - 20378 type=Delete parameters=Bullet,,"))
    jr.JNull
}

fn c54_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c54_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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

fn c54_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c54_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20378GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20378GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20378")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20378GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c54_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20378GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20378GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20378")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20378GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(20378)])
            c54_jfields(this)
    this
}

fn c54_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20378GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20378GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20378", jr.JNull)],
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

// class GD0Action1GDNodes$GD20406GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20406", jr.JStr("B: Action nodeId=N85942 - 20406 type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,"))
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20406GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_20406"), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20406GDNode", "commonStrings"), "PROCESS"), l_e])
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20406GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20406GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20406")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20406GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(20406)])
            c55_jfields(this)
    this
}

fn c55_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20406GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20406GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20406", jr.JNull)],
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

// class GD0Action1GDNodes$GD20437GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20437", jr.JStr("B: Action nodeId=N85973 - 20437 type=MettreY parameters=Bullet,-,(340 * this.gdUtil.TimeDelta()) * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"))
    jr.JNull
}

fn c56_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c56_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__bullet_g_d_game_layer_list, "size_0", []))
                let l__bullet_g_d_game_layer = jr.cell(jr.JNull)
                let l__bullet = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__bullet_g_d_game_layer, jr.call(l__bullet_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__bullet, jr.get_field(jr.get(l__bullet_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__bullet), "setY_1", [jr.sub(jr.get_field(jr.get(l__bullet), "yP"), jr.div(jr.mul(jr.mul(jr.JDouble(340.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")])))])
                    jr.call(jr.get(l__bullet_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20437GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20437GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20437")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20437GDNode", "commonStrings"), "PROCESS"), l_e])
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
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.call(l__bullet, "setY_1", [jr.sub(jr.get_field(l__bullet, "yP"), jr.div(jr.mul(jr.mul(jr.JDouble(340.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "difficultyNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")])))])
                jr.call(l__bullet_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20437GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20437GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20437")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20437GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c56_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20437)])
            c56_jfields(this)
    this
}

fn c56_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20437GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20437GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20437", jr.JNull)],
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

// class GD0Action1GDNodes$GD20478GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20478", jr.JStr("B: Action nodeId=N86014 - 20478 type=Delete parameters=Bullet,,"))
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
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20478GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20478GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20478")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20478GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c57_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.call(l__bullet_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20478GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20478GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20478")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20478GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.super_init("GDNode", this, [jr.JInt(20478)])
            c57_jfields(this)
    this
}

fn c57_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20478GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20478GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20478", jr.JNull)],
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

// class GD0Action1GDNodes$GD20525GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20525", jr.JStr("B: Action nodeId=N86061 - 20525 type=MettreY parameters=Bomb,+,180 * this.gdUtil.TimeDelta(),"))
    jr.JNull
}

fn c58_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c58_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_result = jr.JBool(True)
            jr.try_catch(fn() {
                let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
                let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                let l_size2 = jr.as_i(jr.call(l__bomb_g_d_game_layer_list, "size_0", []))
                let l__bomb_g_d_game_layer = jr.cell(jr.JNull)
                let l__bomb = jr.cell(jr.JNull)
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l__bomb_g_d_game_layer, jr.call(l__bomb_g_d_game_layer_list, "get_1", [jr.get(l_index2)]))
                    jr.set(l__bomb, jr.get_field(jr.get(l__bomb_g_d_game_layer), "gdObject"))
                    jr.call(jr.get(l__bomb), "setY_1", [jr.add(jr.to_d(jr.get_field(jr.get(l__bomb), "yP")), jr.mul(jr.JDouble(180.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])))])
                    jr.call(jr.get(l__bomb_g_d_game_layer), "updatePosition_0", [])
                    Nil
                })
                    Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20525GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20525GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20525")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20525GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    l_result
}

fn c58_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c58_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.call(l__bomb, "setY_1", [jr.add(jr.to_d(jr.get_field(l__bomb, "yP")), jr.mul(jr.JDouble(180.0), jr.call(jr.get_field(this, "gdUtil"), "TimeDelta_0", [])))])
                jr.call(l__bomb_g_d_game_layer, "updatePosition_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20525GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20525GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20525")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20525GDNode", "commonStrings"), "PROCESS"), l_e])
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
            jr.call(l_gd_object, "setY_1", [l_y])
    jr.JNull
}

fn c58_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20525)])
            c58_jfields(this)
    this
}

fn c58_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20525GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20525GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20525", jr.JNull)],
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

// class GD0Action1GDNodes$GD20566GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20566", jr.JStr("B: Action nodeId=N86102 - 20566 type=Delete parameters=Bomb,,"))
    jr.JNull
}

fn c59_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c59_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "BombRemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__bomb_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__bomb_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(16), jr.get(l__bomb_g_d_game_layer))
                jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            })
                Nil
            }
            jr.call(l_gd_game_layer_remove_list, "clear_0", [])
    jr.JBool(True)
}

fn c59_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c59_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.call(l__bomb_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20566GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20566GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20566")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20566GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c59_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                jr.call(l__bomb_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20566GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20566GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20566")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20566GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c59_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c59_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c59_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20566)])
            c59_jfields(this)
    this
}

fn c59_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20566GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20566GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20566", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c59_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c59_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c59_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c59_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c59_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c59_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c59_jinit23)],
        c59_jfields,
        c59_jclinit,
    )
}

// class GD0Action1GDNodes$GD20627GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20627", jr.JStr("B: Action nodeId=N86163 - 20627 type=Delete parameters=Bomb,,"))
    jr.JNull
}

fn c60_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c60_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "BombRemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__bomb_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__bomb_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(16), jr.get(l__bomb_g_d_game_layer))
                jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            })
                Nil
            }
            jr.call(l_gd_game_layer_remove_list, "clear_0", [])
    jr.JBool(True)
}

fn c60_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c60_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__bomb_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20627GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20627GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20627")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20627GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c60_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.call(l__bomb_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20627GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20627GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20627")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20627GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c60_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c60_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c60_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20627)])
            c60_jfields(this)
    this
}

fn c60_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20627GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20627GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20627", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c60_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c60_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c60_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c60_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c60_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c60_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c60_jinit23)],
        c60_jfields,
        c60_jclinit,
    )
}

// class GD0Action1GDNodes$GD20655GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20655", jr.JStr("B: Action nodeId=N86191 - 20655 type=ModVarScene parameters=bombCount,-,1,"))
    jr.JNull
}

fn c61_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c61_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.sub(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20655GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20655GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20655")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20655GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c61_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c61_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                let l__base_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(44))
                let l__base = jr.get_field(l__base_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "globals"), "bombCount") }, fn(jv) { jr.sub(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(jr.get_field(this, "globals"), "bombCount", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20655GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20655GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20655")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20655GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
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
            jr.super_init("GDNode", this, [jr.JInt(20655)])
            c61_jfields(this)
    this
}

fn c61_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20655GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20655GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20655", jr.JNull)],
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

// class GD0Action1GDNodes$GD20767GDNode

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
    jr.set_field(this, "ACTION_AS_STRING_20767", jr.JStr("B: Action nodeId=N86303 - 20767 type=Create parameters=,UFO,0,30,,"))
    jr.set_field(this, "createdGameLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c62_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c62_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__u_f_o_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
            let l__u_f_o = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "UFOGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "UFOHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "UFOHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "UFO_OBJECT_NAME")])
            jr.call(l__u_f_o, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.JInt(0), jr.JInt(30), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__u_f_o])
            jr.call(this, "processEnd_0", [])
    jr.JBool(True)
}

fn c62_m27__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__u_f_o_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
            let l__u_f_o = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "UFOGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "UFOHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "UFOHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "UFO_OBJECT_NAME")])
            jr.call(l__u_f_o, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.JInt(0), jr.JInt(30), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__u_f_o])
    jr.JBool(True)
}

fn c62_m28__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
            jr.call_super("GDNode", this, "processCreateStats_1", [l_gd_object])
            let l_string_builder = jr.new("StringMaker", [])
            let l__u_f_o_g_d_game_layer = jr.cell(jr.JNull)
            case jr.truth(jr.lt(jr.call(jr.get_field(jr.get_field(this, "globals"), "UFOCacheGDGameLayerList"), "size_0", []), jr.JInt(1))) {
                True -> {
                case jr.truth(jr.eq(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(15)), jr.get_static("Integer", "MAX_VALUE"))) {
                    True -> {
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(15), jr.JInt(0))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l__u_f_o_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "resources"), "UFOGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "UFO_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [jr.to_i(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(15)))]), "toString_0", []), l_gd_object, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(15), jr.add(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "creationIndex"), jr.JInt(15)), jr.JInt(1)))
                Nil
            }
                False -> {
                jr.set(l__u_f_o_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "UFOCacheGDGameLayerList"), "removeAt_1", [jr.JInt(0)]))
                jr.call(jr.get(l__u_f_o_g_d_game_layer), "setGDObject_1", [l_gd_object])
                Nil
            }
            }
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(15), jr.get(l__u_f_o_g_d_game_layer))
            jr.call(jr.get(l__u_f_o_g_d_game_layer), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList"), "add_1", [jr.get(l__u_f_o_g_d_game_layer)])
            jr.set_field(this, "createdGameLayer", jr.get(l__u_f_o_g_d_game_layer))
    jr.JBool(False)
}

fn c62_m29__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c62_m30__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            let l__u_f_o_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
            let l__u_f_o = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "UFOGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "UFOHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "UFOHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "UFO_OBJECT_NAME")])
            jr.call(l__u_f_o, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.JInt(0), jr.JInt(30), jr.JInt(6)])
            jr.call(this, "processCreateWithGDObject_1", [l__u_f_o])
    jr.JBool(False)
}

fn c62_m31__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__u_f_o_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
                let l__u_f_o = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "UFOGDObjectFactory"), "get_3", [jr.call(jr.get_field(this, "imageResources"), "UFOHeight_1", [jr.JInt(0)]), jr.call(jr.get_field(this, "imageResources"), "UFOHeight_1", [jr.JInt(0)]), jr.get_field(jr.get_field(this, "globals"), "UFO_OBJECT_NAME")])
                jr.call(l__u_f_o, "set_4", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.JInt(0), jr.JInt(30), jr.JInt(6)])
                jr.call(this, "processCreateWithGDObject_1", [l__u_f_o])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20767GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20767GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20767")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20767GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c62_m32__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c62_m33__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c62_m34__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processEndStats_0", [])
            case jr.truth(jr.ne(jr.get_field(this, "createdGameLayer"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                True -> {
                let l__u_f_o_g_d_game_layer = jr.get_field(this, "createdGameLayer")
                jr.call(l__u_f_o_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
                let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__u_f_o_g_d_game_layer])
                Nil
            }
                False -> {
                Nil
            }
            }
    jr.JNull
}

fn c62_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20767)])
            c62_jfields(this)
    this
}

fn c62_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20767GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20767GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20767", jr.JNull), #("createdGameLayer", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c62_m25__process), 
            jr.Method("processCreate_0", [], False, c62_m27__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c62_m28__processcreatewithgdobject), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c62_m29__processmotion), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c62_m30__processcreategd), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c62_m31__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c62_m32__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c62_m33__processgdobject), 
            jr.Method("processEnd_0", [], False, c62_m34__processend), 
            jr.Method("jinit_0", [], False, c62_jinit23)],
        c62_jfields,
        c62_jclinit,
    )
}

// class GD0Action1GDNodes$GD20789GDNode

fn c63_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "ACTION_AS_STRING_20789", jr.JStr("B: Action nodeId=N86325 - 20789 type=ResetTimer parameters=,UFOTimer,"))
    jr.JNull
}

fn c63_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c63_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.get_field(jr.get_field(this, "globals"), "UFOTimerTimeDelayHelper"), "setStartTime_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "lastStartTime")])
    jr.JBool(True)
}

fn c63_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c63_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c63_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20789GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20789GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20789")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20789GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c63_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c63_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c63_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20789)])
            c63_jfields(this)
    this
}

fn c63_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20789GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20789GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20789", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c63_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c63_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c63_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c63_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c63_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c63_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c63_jinit23)],
        c63_jfields,
        c63_jclinit,
    )
}

// class GD0Action1GDNodes$GD20847GDNode

fn c64_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "ACTION_AS_STRING_20847", jr.JStr("B: Action nodeId=N86383 - 20847 type=PlaySoundOnChannel parameters=,twotone2.ogg,5,5,100,,"))
    jr.JNull
}

fn c64_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c64_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_sound = jr.call_static("GDTwotone2Sound", "getInstance_0", [])
                let l_player = jr.call(l_sound, "getPlayerP_0", [])
                let l_left_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_right_volume = jr.cell(jr.as_i(jr.JInt(100)))
                let l_volume = jr.as_i(jr.JInt(100))
                jr.set(l_left_volume, jr.as_i(l_volume))
                jr.set(l_right_volume, jr.as_i(l_volume))
                jr.call(l_player, "setVolume_2", [jr.get(l_left_volume), jr.get(l_right_volume)])
                case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(5)), "contains_1", [l_sound]))) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "channelSoundArray"), jr.JInt(5)), "add_1", [l_sound])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_player, "start_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20847GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_20847"), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20847GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c64_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c64_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c64_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20847GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20847GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20847")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20847GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c64_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c64_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c64_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20847)])
            c64_jfields(this)
    this
}

fn c64_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20847GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20847GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20847", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c64_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c64_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c64_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c64_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c64_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c64_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c64_jinit23)],
        c64_jfields,
        c64_jclinit,
    )
}

// class GD0Action1GDNodes$GD20915GDNode

fn c65_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "ACTION_AS_STRING_20915", jr.JStr("B: Action nodeId=N86451 - 20915 type=Delete parameters=UFO,,"))
    jr.JNull
}

fn c65_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c65_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_gd_game_layer_remove_list = jr.get_field(jr.get_field(this, "globals"), "UFORemoveList")
            let l_size = jr.as_i(jr.call(l_gd_game_layer_remove_list, "size_0", []))
            let l__u_f_o_g_d_game_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l__u_f_o_g_d_game_layer, jr.call(l_gd_game_layer_remove_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(15), jr.get(l__u_f_o_g_d_game_layer))
                jr.call(this, "processGD2_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            })
                Nil
            }
            jr.call(l_gd_game_layer_remove_list, "clear_0", [])
    jr.JBool(True)
}

fn c65_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c65_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__u_f_o_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(15))
                let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(34))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.call(l__u_f_o_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20915GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20915GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20915")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20915GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c65_m28__processgd2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__u_f_o_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(15))
                let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(34))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.call(l__u_f_o_g_d_game_layer, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20915GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20915GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20915")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20915GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c65_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c65_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c65_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20915)])
            c65_jfields(this)
    this
}

fn c65_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20915GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20915GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20915", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c65_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c65_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c65_m27__processgd), 
            jr.Method("processGD2_1", ["GDGameLayerArr"], False, c65_m28__processgd2), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c65_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c65_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c65_jinit23)],
        c65_jfields,
        c65_jclinit,
    )
}

// class GD0Action1GDNodes$GD20929GDNode

fn c66_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "ACTION_AS_STRING_20929", jr.JStr("B: Action nodeId=N86465 - 20929 type=ModVarGlobal parameters=scoreLong,+,200000,"))
    jr.JNull
}

fn c66_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c66_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_game_layer_array = jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")
            let l__u_f_o_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(15))
            let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
            let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(34))
            let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
            jr.compound(fn() { jr.get_field(jr.get_field(this, "gameGlobals"), "scoreLong") }, fn(jv) { jr.add(jv, jr.JLong(200000)) }, fn(jv) { jr.set_field(jr.get_field(this, "gameGlobals"), "scoreLong", jv) })
    jr.JBool(True)
}

fn c66_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c66_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.try_catch(fn() {
                let l__u_f_o_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(15))
                let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(34))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.compound(fn() { jr.get_field(jr.get_field(this, "gameGlobals"), "scoreLong") }, fn(jv) { jr.add(jv, jr.JLong(200000)) }, fn(jv) { jr.set_field(jr.get_field(this, "gameGlobals"), "scoreLong", jv) })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20929GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20929GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20929")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20929GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c66_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c66_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c66_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20929)])
            c66_jfields(this)
    this
}

fn c66_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20929GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20929GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20929", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c66_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c66_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c66_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c66_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c66_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c66_jinit23)],
        c66_jfields,
        c66_jclinit,
    )
}

// class GD0Action1GDNodes$GD20947GDNode

fn c67_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "ACTION_AS_STRING_20947", jr.JStr("B: Action nodeId=N86483 - 20947 type=ModVarScene parameters=UFOTime,=,0,"))
    jr.JNull
}

fn c67_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c67_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                jr.set_field(jr.get_field(this, "globals"), "UFOTime", jr.as_j(jr.JLong(0)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20947GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20947GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20947")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20947GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c67_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c67_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.try_catch(fn() {
                let l__u_f_o_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(15))
                let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
                let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(34))
                let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                jr.set_field(jr.get_field(this, "globals"), "UFOTime", jr.as_j(jr.JLong(0)))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20947GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20947GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20947")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20947GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c67_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c67_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c67_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20947)])
            c67_jfields(this)
    this
}

fn c67_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20947GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20947GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20947", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c67_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c67_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c67_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c67_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c67_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c67_jinit23)],
        c67_jfields,
        c67_jclinit,
    )
}

// class GD0Action1GDNodes$GD20965GDNode

fn c68_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "ACTION_AS_STRING_20965", jr.JStr("B: Action nodeId=N86501 - 20965 type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,"))
    jr.JNull
}

fn c68_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c68_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20965GDNode", "logUtil"), "put_4", [jr.get_field(this, "ACTION_AS_STRING_20965"), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20965GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c68_m26__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_0", [])
}

fn c68_m27__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c68_m28__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD20965GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20965GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_20965")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD20965GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c68_m29__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c68_m30__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c68_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20965)])
            c68_jfields(this)
    this
}

fn c68_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD20965GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD20965GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_20965", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c68_m25__process), 
            jr.Method("processIndex_1", ["int"], False, c68_m26__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c68_m27__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c68_m28__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c68_m29__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c68_m30__processgdobject), 
            jr.Method("jinit_0", [], False, c68_jinit23)],
        c68_jfields,
        c68_jclinit,
    )
}

// class GD0Action1GDNodes$GD21037GDNode

fn c69_jfields(this: jr.V) -> jr.V {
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
    jr.set_field(this, "ACTION_AS_STRING_21037", jr.JStr("B: Action nodeId=N86573 - 21037 type=Scene parameters=,Phase1,,"))
    jr.JNull
}

fn c69_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c69_m25__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.try_catch(fn() {
                let l_input_on_new_scene = jr.gt(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newDisplaybleTime"), jr.sub(jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime"), jr.JInt(250)))
                case jr.truth(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas")) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "logUtil"), "putF_3", [jr.concat(jr.get_field(jr.get_field(this, "gdStrings"), "CANVAS_NEW"), jr.get_field(this, "ACTION_AS_STRING_21037")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -> case jr.truth(l_input_on_new_scene) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "logUtil"), "putF_3", [jr.concat(jr.get_field(jr.get_field(this, "gdStrings"), "SCENE_NEW"), jr.get_field(this, "ACTION_AS_STRING_21037")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "logUtil"), "putF_3", [jr.get_field(this, "ACTION_AS_STRING_21037"), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "commonStrings"), "PROCESS")])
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
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_21037")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JBool(True)
}

fn c69_m26__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c69_m27__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                jr.try_catch(fn() {
                jr.ret(jr.call(this, "process_0", []))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "ACTION_AS_STRING_21037")), this, jr.get_field(jr.get_inherited(this, "GD0Action1GDNodes$GD21037GDNode", "commonStrings"), "PROCESS"), l_e])
                Nil
            } })], fn() { Nil })
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c69_m28__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c69_m29__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c69_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21037)])
            c69_jfields(this)
    this
}

fn c69_class() -> jr.Class {
    jr.Class(
        "GD0Action1GDNodes$GD21037GDNode",
        "org.allbinary.game.canvas.node.action.GD0Action1GDNodes$GD21037GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("virtualKeyboardEventHandler", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdStrings", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("abeClientInformation", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globalResources", jr.JNull), #("gdGlobalsObjectsFactory", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("scale", jr.JFloat(0.0)), #("ACTION_AS_STRING_21037", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c69_m25__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c69_m26__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c69_m27__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c69_m28__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c69_m29__processgdobject), 
            jr.Method("jinit_0", [], False, c69_jinit23)],
        c69_jfields,
        c69_jclinit,
    )
}


