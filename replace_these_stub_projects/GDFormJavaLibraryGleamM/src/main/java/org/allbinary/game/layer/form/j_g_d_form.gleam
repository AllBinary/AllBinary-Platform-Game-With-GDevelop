// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDForm

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__oneventraw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code, l_device_id, l_repeated] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_device_id = jr.as_i(l_device_id)
    jr.JNull
}

fn c1_m3__submit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m4__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m5__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m6__onmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_m7__onpressgamekeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_event] = jargs
    jr.JNull
}

fn c1_m8__ondowngamekeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_event] = jargs
    jr.JNull
}

fn c1_m9__ondownkeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
    jr.JNull
}

fn c1_m10__ondownkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_integer] = jargs
    jr.JNull
}

fn c1_m11__onupgamekeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_key_event] = jargs
    jr.JNull
}

fn c1_m12__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
    jr.JNull
}

fn c1_m13__append(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_as_item] = jargs
    jr.as_i(jr.JInt(-1))
}

fn c1_m14__delete(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item_num] = jargs
    let l_item_num = jr.as_i(l_item_num)
    jr.JNull
}

fn c1_m15__deleteall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m16__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item_num] = jargs
    let l_item_num = jr.as_i(l_item_num)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m17__getheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(-1))
}

fn c1_m18__getwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(-1))
}

fn c1_m19__insert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item_num, l_game_layer_as_item] = jargs
    let l_item_num = jr.as_i(l_item_num)
    jr.JNull
}

fn c1_m20__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item_num, l_game_layer_as_item] = jargs
    let l_item_num = jr.as_i(l_item_num)
    jr.JNull
}

fn c1_m21__setitemstatelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_i_listener] = jargs
    jr.JNull
}

fn c1_m22__size(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m23__fireitemstatelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_as_item] = jargs
    jr.JNull
}

fn c1_m24__fireitemstatelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m25__hidenotify(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m26__keypressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code] = jargs
    let l_key_code = jr.as_i(l_key_code)
    jr.JNull
}

fn c1_m27__keyreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code] = jargs
    let l_key_code = jr.as_i(l_key_code)
    jr.JNull
}

fn c1_m28__keyrepeated(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code] = jargs
    let l_key_code = jr.as_i(l_key_code)
    jr.JNull
}

fn c1_m29__keypressedbydevice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code, l_device_id] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_device_id = jr.as_i(l_device_id)
    jr.JNull
}

fn c1_m30__keyreleasedbydevice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code, l_device_id] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_device_id = jr.as_i(l_device_id)
    jr.JNull
}

fn c1_m31__shownotify(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m32__traverse(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code, l_top, l_bottom] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_top = jr.as_i(l_top)
    let l_bottom = jr.as_i(l_bottom)
    jr.as_i(jr.JInt(-1))
}

fn c1_m33__gettopvisibleindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_top] = jargs
    let l_top = jr.as_i(l_top)
    jr.as_i(jr.JInt(-1))
}

fn c1_m34__getbottomvisibleindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_bottom] = jargs
    let l_bottom = jr.as_i(l_bottom)
    jr.as_i(jr.JInt(-1))
}

fn c1_m35__getheighttoitem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item_index] = jargs
    let l_item_index = jr.as_i(l_item_index)
    jr.as_i(jr.JInt(-1))
}

fn c1_m36__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDForm",
        "org.allbinary.game.layer.form.GDForm",
        "Object",
        ["RawKeyEventListener", "DownKeyEventListenerInterface"],
        False,
        [],
        [],
        [
            jr.Method("onEventRaw_3", ["int", "int", "boolean"], False, c1_m2__oneventraw), 
            jr.Method("submit_0", [], False, c1_m3__submit), 
            jr.Method("open_0", [], False, c1_m4__open), 
            jr.Method("close_0", [], False, c1_m5__close), 
            jr.Method("onMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m6__onmotiongestureevent), 
            jr.Method("onPressGameKeyEvent_1", ["GameKeyEvent"], False, c1_m7__onpressgamekeyevent), 
            jr.Method("onDownGameKeyEvent_1", ["GameKeyEvent"], False, c1_m8__ondowngamekeyevent), 
            jr.Method("onDownKeyEvent_1", ["GameKeyEvent"], False, c1_m9__ondownkeyevent), 
            jr.Method("onDownKey_1", ["Integer"], False, c1_m10__ondownkey), 
            jr.Method("onUpGameKeyEvent_1", ["GameKeyEvent"], False, c1_m11__onupgamekeyevent), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m12__onevent), 
            jr.Method("append_1", ["GDGameLayer"], False, c1_m13__append), 
            jr.Method("delete_1", ["int"], False, c1_m14__delete), 
            jr.Method("deleteAll_0", [], False, c1_m15__deleteall), 
            jr.Method("get_1", ["int"], False, c1_m16__get), 
            jr.Method("getHeight_0", [], False, c1_m17__getheight), 
            jr.Method("getWidth_0", [], False, c1_m18__getwidth), 
            jr.Method("insert_2", ["int", "GDGameLayer"], False, c1_m19__insert), 
            jr.Method("set_2", ["int", "GDGameLayer"], False, c1_m20__set), 
            jr.Method("setItemStateListener_1", ["GDGameLayerItemStateListener"], False, c1_m21__setitemstatelistener), 
            jr.Method("size_0", [], False, c1_m22__size), 
            jr.Method("fireItemStateListener_1", ["GDGameLayer"], False, c1_m23__fireitemstatelistener), 
            jr.Method("fireItemStateListener_0", [], False, c1_m24__fireitemstatelistener), 
            jr.Method("hideNotify_0", [], False, c1_m25__hidenotify), 
            jr.Method("keyPressed_1", ["int"], False, c1_m26__keypressed), 
            jr.Method("keyReleased_1", ["int"], False, c1_m27__keyreleased), 
            jr.Method("keyRepeated_1", ["int"], False, c1_m28__keyrepeated), 
            jr.Method("keyPressedByDevice_2", ["int", "int"], False, c1_m29__keypressedbydevice), 
            jr.Method("keyReleasedByDevice_2", ["int", "int"], False, c1_m30__keyreleasedbydevice), 
            jr.Method("showNotify_0", [], False, c1_m31__shownotify), 
            jr.Method("traverse_3", ["int", "int", "int"], False, c1_m32__traverse), 
            jr.Method("getTopVisibleIndex_1", ["int"], False, c1_m33__gettopvisibleindex), 
            jr.Method("getBottomVisibleIndex_1", ["int"], False, c1_m34__getbottomvisibleindex), 
            jr.Method("getHeightToItem_1", ["int"], False, c1_m35__getheighttoitem), 
            jr.Method("reset_0", [], False, c1_m36__reset), 
            jr.Method("jinit_0", [], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

