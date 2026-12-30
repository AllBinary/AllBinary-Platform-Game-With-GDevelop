// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GD1SpecialAnimationGlobals

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "EMPTY_STRING", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "groupFactory", jr.call_static("GroupFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "gdNodeUtil", jr.call_static("GDNodeUtil", "getInstance_0", []))
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "PROCESS_RELEASE", jr.JStr("processReleased"))
    jr.set_field(this, "highscoreSubmissionComplete", jr.JBool(False))
    jr.set_field(this, "graphics", jr.new("Graphics", []))
    jr.set_field(this, "BackgroundGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BackgroundRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BackgroundRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "TitleGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "TitleRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "TitleRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1GDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1RemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1RectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction2GDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction2RemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction2RectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1bGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1bRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1bRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BackgroundGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "TitleGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1GDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction2GDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1bGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BackgroundCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "TitleCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1CacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction2CacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1bCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BACKGROUND_OBJECT_NAME", jr.JStr("Background"))
    jr.set_field(this, "TITLE_OBJECT_NAME", jr.JStr("Title"))
    jr.set_field(this, "INSTRUCTION1_OBJECT_NAME", jr.JStr("Instruction1"))
    jr.set_field(this, "INSTRUCTION2_OBJECT_NAME", jr.JStr("Instruction2"))
    jr.set_field(this, "INSTRUCTION1B_OBJECT_NAME", jr.JStr("Instruction1b"))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "SPRITE", jr.get_field(jr.get_field(this, "gameGlobals"), "SPRITE"))
    jr.set_field(this, "TEXTOBJECT__TEXT", jr.get_field(jr.get_field(this, "gameGlobals"), "TEXTOBJECT__TEXT"))
    jr.set_field(this, "mouseButtonGDNode_22392", jr.get_field(jr.get_field(this, "gdNodeUtil"), "NULL_GDNODE"))
    jr.set_field(this, "eventListenerInterfaceLastPoint", jr.get_static("GDMotionGestureEventListener", "NULL_GD_MOTION_GESTURE_EVENT_LISTENER"))
    jr.set_field(this, "lastPointGDNode", jr.get_field(jr.get_field(this, "gdNodeUtil"), "NULL_GDNODE"))
    jr.set_field(this, "inUseMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "processingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "motionEventListOfList", jr.array_of("L", [jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", [])]))
    jr.set_field(this, "inUseScrollingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "processingScrollingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "scrollingMotionEventListOfList", jr.array_of("L", [jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", [])]))
    jr.set_field(this, "lastMotionGestureInput", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "NO_MOTION"))
    jr.set_field(this, "lastScrollingMotionGestureInput", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "NO_MOTION"))
    jr.set_field(this, "BackgroundGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "TitleGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1GDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction2GDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1bGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1SpecialAnimationGlobals", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationGlobals", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1SpecialAnimationGlobals", "instance", jr.new("GD1SpecialAnimationGlobals", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1SpecialAnimationGlobals", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD1SpecialAnimationGlobals", "instance")
}

fn c1_m54__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m78__layermanagereventlistenerremove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
        case jr.truth(jr.call(jr.get_field(this, "BackgroundGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -> {
            jr.call(jr.get_field(this, "BackgroundGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "BackgroundCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -> {
                jr.call(jr.get_field(this, "BackgroundCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -> {
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit77(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDSceneGlobals", this, [])
    c1_jfields(this)
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        jr.set_field(this, "BackgroundGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "BACKGROUND_OBJECT_NAME")]))
        jr.set_field(this, "TitleGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "TITLE_OBJECT_NAME")]))
        jr.set_field(this, "Instruction1GroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INSTRUCTION1_OBJECT_NAME")]))
        jr.set_field(this, "Instruction2GroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INSTRUCTION2_OBJECT_NAME")]))
        jr.set_field(this, "Instruction1bGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INSTRUCTION1B_OBJECT_NAME")]))
        let l_layer_manager_event_handler = jr.call_static("LayerManagerEventHandler", "getInstance_0", [])
        Nil
        jr.set_field(this, "layerManagerEventListener", jr.new_with("GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener", this, [], [this]))
        jr.call(l_layer_manager_event_handler, "addListener_1", [jr.get_field(this, "layerManagerEventListener")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationGlobals",
        "org.allbinary.game.canvas.GD1SpecialAnimationGlobals",
        "GDSceneGlobals",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("groupFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("pointFactory", jr.JNull), #("gdNodeUtil", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("PROCESS_RELEASE", jr.JNull), #("highscoreSubmissionComplete", jr.JBool(False)), #("graphics", jr.JNull), #("BackgroundGDGameLayerList", jr.JNull), #("BackgroundRemoveList", jr.JNull), #("BackgroundRectangleList", jr.JNull), #("TitleGDGameLayerList", jr.JNull), #("TitleRemoveList", jr.JNull), #("TitleRectangleList", jr.JNull), #("Instruction1GDGameLayerList", jr.JNull), #("Instruction1RemoveList", jr.JNull), #("Instruction1RectangleList", jr.JNull), #("Instruction2GDGameLayerList", jr.JNull), #("Instruction2RemoveList", jr.JNull), #("Instruction2RectangleList", jr.JNull), #("Instruction1bGDGameLayerList", jr.JNull), #("Instruction1bRemoveList", jr.JNull), #("Instruction1bRectangleList", jr.JNull), #("BackgroundGDInstanceGDGameLayerList", jr.JNull), #("TitleGDInstanceGDGameLayerList", jr.JNull), #("Instruction1GDInstanceGDGameLayerList", jr.JNull), #("Instruction2GDInstanceGDGameLayerList", jr.JNull), #("Instruction1bGDInstanceGDGameLayerList", jr.JNull), #("BackgroundCacheGDGameLayerList", jr.JNull), #("TitleCacheGDGameLayerList", jr.JNull), #("Instruction1CacheGDGameLayerList", jr.JNull), #("Instruction2CacheGDGameLayerList", jr.JNull), #("Instruction1bCacheGDGameLayerList", jr.JNull), #("BACKGROUND_OBJECT_NAME", jr.JNull), #("TITLE_OBJECT_NAME", jr.JNull), #("INSTRUCTION1_OBJECT_NAME", jr.JNull), #("INSTRUCTION2_OBJECT_NAME", jr.JNull), #("INSTRUCTION1B_OBJECT_NAME", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("SPRITE", jr.JNull), #("TEXTOBJECT__TEXT", jr.JNull), #("mouseButtonGDNode_22392", jr.JNull), #("eventListenerInterfaceLastPoint", jr.JNull), #("lastPointGDNode", jr.JNull), #("inUseMotionEventListIndex", jr.JInt(0)), #("processingMotionEventListIndex", jr.JInt(0)), #("motionEventListOfList", jr.JNull), #("inUseScrollingMotionEventListIndex", jr.JInt(0)), #("processingScrollingMotionEventListIndex", jr.JInt(0)), #("scrollingMotionEventListOfList", jr.JNull), #("lastMotionGestureInput", jr.JNull), #("lastScrollingMotionGestureInput", jr.JNull), #("BackgroundGroupInterface", jr.JNull), #("TitleGroupInterface", jr.JNull), #("Instruction1GroupInterface", jr.JNull), #("Instruction2GroupInterface", jr.JNull), #("Instruction1bGroupInterface", jr.JNull), #("BackgroundGDGameLayerDestroyedList", jr.JNull), #("TitleGDGameLayerDestroyedList", jr.JNull), #("Instruction1GDGameLayerDestroyedList", jr.JNull), #("Instruction2GDGameLayerDestroyedList", jr.JNull), #("Instruction1bGDGameLayerDestroyedList", jr.JNull), #("layerManagerEventListener", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("reset_0", [], False, c1_m54__reset), 
            jr.Method("layerManagerEventListenerRemove_1", ["AllBinaryLayer"], False, c1_m78__layermanagereventlistenerremove), 
            jr.Method("jinit_0", [], False, c1_jinit77)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m3__ondeletelayermanagerevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager_event] = jargs
                let l_layer_interface = jr.call(l_layer_manager_event, "getLayerInterface_0", [])
                jr.call(jr.get_field(this, "gdGameGlobals"), "layerManagerEventListenerRemove_1", [l_layer_interface])
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_game_globals] = jargs
    jr.super_init("LayerManagerEventListener", this, [])
    c2_jfields(this)
                jr.set_field(this, "gdGameGlobals", l_gd_game_globals)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener",
        "org.allbinary.game.canvas.GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener",
        "LayerManagerEventListener",
        [],
        False,
        [#("jouter", jr.JNull), #("gdGameGlobals", jr.JNull)],
        [],
        [
            jr.Method("onDeleteLayerManagerEvent_1", ["LayerManagerEvent"], False, c2_m3__ondeletelayermanagerevent), 
            jr.Method("jinit_1", ["GD1SpecialAnimationGlobals"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}


