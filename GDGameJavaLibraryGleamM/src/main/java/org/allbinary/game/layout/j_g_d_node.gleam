// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDNode

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "nodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "currentRunnable", jr.call_static("NullRunnable", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m9__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "currentRunnable", jr.call_static("NullRunnable", "getInstance_0", []))
    jr.JNull
}

fn c1_m10__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m11__processextensionparams(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_objec_array, l_int_array, l_long_array, l_float_array] = jargs
    jr.JBool(True)
}

fn c1_m12__processstats(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(2), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m13__processstatse(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(3), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m14__processreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c1_m15__processreleasedstats(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(4), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m16__processgamekey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_event] = jargs
    jr.JBool(False)
}

fn c1_m17__processreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_event] = jargs
    jr.JBool(False)
}

fn c1_m18__processkeyasinteger(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_as_integer] = jargs
    jr.JBool(False)
}

fn c1_m19__processreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_as_integer] = jargs
    jr.JBool(False)
}

fn c1_m20__processmotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.JBool(False)
}

fn c1_m21__processscrolling(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.JBool(False)
}

fn c1_m22__processmotionstats(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(5), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m23__processindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.JBool(False)
}

fn c1_m24__processindexstats(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(6), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m25__processend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m26__processindexend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_create_index] = jargs
    let l_index = jr.as_i(l_index)
    let l_create_index = jr.as_i(l_create_index)
    jr.JNull
}

fn c1_m27__processendstats(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(7), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m28__processcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.JBool(True)) {
            True -> {
            jr.throw(jr.new("RuntimeException", []))
            Nil
        }
            False -> Nil
        }
    jr.JBool(True)
}

fn c1_m29__processcreatewithgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
        case jr.truth(jr.JBool(True)) {
            True -> {
            jr.throw(jr.new("RuntimeException", []))
            Nil
        }
            False -> Nil
        }
    jr.JBool(True)
}

fn c1_m30__processcreatebyname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_create_string, l_create_index] = jargs
    let l_create_index = jr.as_i(l_create_index)
        case jr.truth(jr.JBool(True)) {
            True -> {
            jr.throw(jr.new("RuntimeException", []))
            Nil
        }
            False -> Nil
        }
    jr.JBool(True)
}

fn c1_m31__processcreategd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
        case jr.truth(jr.JBool(True)) {
            True -> {
            jr.throw(jr.new("RuntimeException", []))
            Nil
        }
            False -> Nil
        }
    jr.JBool(True)
}

fn c1_m32__processcreatestats(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(10), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m33__processreleasedstats(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(11), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m34__processgd(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
        jr.call(this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(False)
}

fn c1_m35__processgdstats(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
        jr.call(jr.get_field(this, "nodeStatsFactory"), "push_2", [jr.JInt(14), jr.get_field(this, "name")])
    jr.JNull
}

fn c1_m36__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m37__processgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m38__processsub(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m39__processmotionsub(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m40__processarraysub(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_array] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m41__processc(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m42__getreturnvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT")
}

fn c1_m43__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.to_j(jr.get_field(this, "name")))
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    let l_name = jr.as_i(l_name)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "name", jr.as_i(l_name))
        jr.call(this, "init_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDNode",
        "org.allbinary.game.layout.GDNode",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("nodeStatsFactory", jr.JNull), #("currentRunnable", jr.JNull), #("matchedForElse", jr.JBool(False)), #("name", jr.JInt(0))],
        [],
        [
            jr.Method("init_0", [], False, c1_m8__init), 
            jr.Method("reset_0", [], False, c1_m9__reset), 
            jr.Method("process_0", [], False, c1_m10__process), 
            jr.Method("processExtensionParams_4", ["ObjectArr", "intArr", "longArr", "floatArr"], False, c1_m11__processextensionparams), 
            jr.Method("processStats_0", [], False, c1_m12__processstats), 
            jr.Method("processStatsE_0", [], False, c1_m13__processstatse), 
            jr.Method("processReleased_0", [], False, c1_m14__processreleased), 
            jr.Method("processReleasedStats_0", [], False, c1_m15__processreleasedstats), 
            jr.Method("processGameKey_1", ["GameKeyEvent"], False, c1_m16__processgamekey), 
            jr.Method("processReleased_1", ["GameKeyEvent"], False, c1_m17__processreleased), 
            jr.Method("processKeyAsInteger_1", ["Integer"], False, c1_m18__processkeyasinteger), 
            jr.Method("processReleased_1", ["Integer"], False, c1_m19__processreleased), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c1_m20__processmotion), 
            jr.Method("processScrolling_2", ["MotionGestureEvent", "MotionGestureInput"], False, c1_m21__processscrolling), 
            jr.Method("processMotionStats_1", ["MotionGestureEvent"], False, c1_m22__processmotionstats), 
            jr.Method("processIndex_1", ["int"], False, c1_m23__processindex), 
            jr.Method("processIndexStats_1", ["int"], False, c1_m24__processindexstats), 
            jr.Method("processEnd_0", [], False, c1_m25__processend), 
            jr.Method("processIndexEnd_2", ["int", "int"], False, c1_m26__processindexend), 
            jr.Method("processEndStats_0", [], False, c1_m27__processendstats), 
            jr.Method("processCreate_0", [], False, c1_m28__processcreate), 
            jr.Method("processCreateWithGDObject_1", ["GDObject"], False, c1_m29__processcreatewithgdobject), 
            jr.Method("processCreateByName_3", ["GDObject", "String", "int"], False, c1_m30__processcreatebyname), 
            jr.Method("processCreateGD_1", ["GDGameLayerArr"], False, c1_m31__processcreategd), 
            jr.Method("processCreateStats_1", ["GDObject"], False, c1_m32__processcreatestats), 
            jr.Method("processReleasedStats_1", ["GDObject"], False, c1_m33__processreleasedstats), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c1_m34__processgd), 
            jr.Method("processGDStats_1", ["GDGameLayerArr"], False, c1_m35__processgdstats), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c1_m36__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c1_m37__processgdobject), 
            jr.Method("processSub_0", [], False, c1_m38__processsub), 
            jr.Method("processMotionSub_2", ["MotionGestureEvent", "MotionGestureInput"], False, c1_m39__processmotionsub), 
            jr.Method("processArraySub_1", ["GDGameLayerArr"], False, c1_m40__processarraysub), 
            jr.Method("processC_0", [], False, c1_m41__processc), 
            jr.Method("getReturnValue_0", [], False, c1_m42__getreturnvalue), 
            jr.Method("getName_0", [], False, c1_m43__getname), 
            jr.Method("jinit_1", ["int"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

