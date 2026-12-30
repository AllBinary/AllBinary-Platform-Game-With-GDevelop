// Generated Code Do Not Modify
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameDesktopMIDlet

fn c1_jinstanceinit0(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinstanceinit1(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "DEVICE_ID_GDGameDesktopMIDlet", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "motionRecognizer_GDGameDesktopMIDlet", jr.new("AllMotionRecognizer", []))
    c1_jinstanceinit0(this)
    c1_jinstanceinit1(this)
    jr.set_field(this, "dragged_GDGameDesktopMIDlet", jr.JBool(False))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
            jr.call(l_log_util, "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "INIT")])
            jr.call(jr.call_static("ResourceUtil", "getInstance_0", []), "setClassLoader_1", [jr.call(jr.call_inherited(this, "GDGameDesktopMIDlet", "getClass_0", []), "getClassLoader_0", [])])
            let l_features = jr.call_static("Features", "getInstance_0", [])
            let l_game_feature_factory = jr.call_static("GameFeatureFactory", "getInstance_0", [])
            let l_input_feature_factory = jr.call_static("InputFeatureFactory", "getInstance_0", [])
            let l_graphics_feature_factory = jr.call_static("GraphicsFeatureFactory", "getInstance_0", [])
            let l_sensor_feature_factory = jr.call_static("SensorFeatureFactory", "getInstance_0", [])
            jr.call(l_features, "removeDefault_1", [jr.get_field(l_sensor_feature_factory, "ORIENTATION_SENSORS")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_sensor_feature_factory, "NO_ORIENTATION")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_graphics_feature_factory, "IMAGE_GRAPHICS")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_graphics_feature_factory, "SPRITE_FULL_GRAPHICS")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_game_feature_factory, "HEALTH_BARS")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_game_feature_factory, "DAMAGE_FLOATERS")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_game_feature_factory, "DROPPED_ITEMS")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_game_feature_factory, "SOUND")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_input_feature_factory, "MULTI_KEY_PRESS")])
            jr.call(l_features, "addDefault_1", [jr.get_field(l_input_feature_factory, "REMOVE_DUPLICATE_KEY_PRESSES")])
            let l_game_configuration_central = jr.call_static("GameConfigurationCentral", "getInstance_0", [])
            let l_small_integer_singleton_factory = jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", [])
            jr.call(jr.get_field(l_game_configuration_central, "VIBRATION"), "setDefaultValue_1", [jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(0)])])
            jr.call(jr.get_field(l_game_configuration_central, "VIBRATION"), "setDefault_0", [])
            jr.call(jr.get_field(l_game_configuration_central, "SPEED_CHALLENGE_LEVEL"), "setDefaultValue_1", [jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(4)])])
            jr.call(jr.get_field(l_game_configuration_central, "SPEED_CHALLENGE_LEVEL"), "setDefault_0", [])
            jr.call(jr.get_field(l_game_configuration_central, "SPEED"), "setDefaultValue_1", [jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(9)])])
            jr.call(jr.get_field(l_game_configuration_central, "SPEED"), "setDefault_0", [])
            jr.call(jr.get_field(l_game_configuration_central, "PLAYER_INPUT_WAIT"), "setDefaultValue_1", [jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(0)])])
            jr.call(jr.get_field(l_game_configuration_central, "PLAYER_INPUT_WAIT"), "setDefault_0", [])
            jr.call(jr.get_field(l_game_configuration_central, "SCALE"), "setDefaultValue_1", [jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(3)])])
            jr.call(jr.get_field(l_game_configuration_central, "SCALE"), "setDefault_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameDesktopMIDlet", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m5__stopall(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            jr.call(jr.new("Sounds", [jr.call_static("EarlySoundsFactory", "getInstance_0", [])]), "stopAll_0", [])
            jr.call(jr.new("Sounds", [jr.call_static("GDGameSoundsFactory", "getInstance_0", [])]), "stopAll_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameDesktopMIDlet", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "EXCEPTION"), this, jr.JStr("stopAll"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m6__mouseclicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_button] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_button = jr.as_i(l_button)
    jr.JNull
}

fn c1_m7__mousepressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_button] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_button = jr.as_i(l_button)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "motionRecognizer_GDGameDesktopMIDlet"), "processStartMotionEvent_4", [l_x, l_y, jr.get_field(this, "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameDesktopMIDlet", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "EXCEPTION"), this, jr.JStr("mousePressed"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m8__mousereleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_button] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_button = jr.as_i(l_button)
        jr.try_catch(fn() {
            jr.set_field(this, "dragged_GDGameDesktopMIDlet", jr.JBool(False))
            jr.call(jr.get_field(this, "motionRecognizer_GDGameDesktopMIDlet"), "processEndMotionEvent_4", [l_x, l_y, jr.get_field(this, "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameDesktopMIDlet", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "EXCEPTION"), this, jr.JStr("mouseReleased"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m11__mousemoved(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_button] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_button = jr.as_i(l_button)
        jr.try_catch(fn() {
            case jr.truth(jr.get_field(this, "dragged_GDGameDesktopMIDlet")) {
                True -> {
                jr.call(jr.get_field(this, "motionRecognizer_GDGameDesktopMIDlet"), "processDraggedMotionEvent_4", [l_x, l_y, jr.get_field(this, "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "motionRecognizer_GDGameDesktopMIDlet"), "processMovedMotionEvent_4", [l_x, l_y, jr.get_field(this, "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameDesktopMIDlet", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "EXCEPTION"), this, jr.JStr("mouseMoved"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m13__mousedragged(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_button] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_button = jr.as_i(l_button)
        jr.try_catch(fn() {
            jr.set_field(this, "dragged_GDGameDesktopMIDlet", jr.JBool(True))
            jr.call(jr.get_field(this, "motionRecognizer_GDGameDesktopMIDlet"), "processDraggedMotionEvent_4", [l_x, l_y, jr.get_field(this, "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameDesktopMIDlet", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "EXCEPTION"), this, jr.JStr("mouseDragged"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m14__mousewheelmoved(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_button] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_button = jr.as_i(l_button)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "motionRecognizer_GDGameDesktopMIDlet"), "processScrolledMotionEvent_4", [l_x, l_y, jr.get_field(this, "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameDesktopMIDlet", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameDesktopMIDlet", "commonStrings"), "EXCEPTION"), this, jr.JStr("mouseWheelMoved"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("GDGameMIDlet", this, [jr.call_static("GDGameClientInformationInterfaceFactory", "getFactoryInstance_0", [])])
        c1_jfields(this)
        jr.call_static("GDGameSoftwareInfo", "setTempClientInformation_1", [jr.call(jr.call_static("GDGameClientInformationInterfaceFactory", "getFactoryInstance_0", []), "getInstance_0", [])])
        let l_motion_gestures_handler = jr.call(jr.call(jr.get_field(this, "motionRecognizer_GDGameDesktopMIDlet"), "getMotionGestureRecognizer_0", []), "getMotionGesturesHandler_0", [])
        jr.call(l_motion_gestures_handler, "addListenerInterface_1", [jr.new("GameMotionGestureListener", [jr.call_static("MotionGestureReceiveInterfaceFactory", "getInstance_0", [])])])
        jr.call(l_motion_gestures_handler, "addListenerInterface_1", [jr.new("GDGameMotionGestureListener", [])])
        jr.new("DefaultGameInitializationListener", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameDesktopMIDlet",
        "GDGameDesktopMIDlet",
        "GDGameMIDlet",
        ["MidletJOGLInterface"],
        False,
        [#("DEVICE_ID_GDGameDesktopMIDlet", jr.JInt(0)), #("motionRecognizer_GDGameDesktopMIDlet", jr.JNull), #("dragged_GDGameDesktopMIDlet", jr.JBool(False))],
        [],
        [
            jr.Method("init_0", [], False, c1_m4__init), 
            jr.Method("stopAll_0", [], False, c1_m5__stopall), 
            jr.Method("mouseClicked_3", ["int", "int", "int"], False, c1_m6__mouseclicked), 
            jr.Method("mousePressed_3", ["int", "int", "int"], False, c1_m7__mousepressed), 
            jr.Method("mouseReleased_3", ["int", "int", "int"], False, c1_m8__mousereleased), 
            jr.Method("mouseMoved_3", ["int", "int", "int"], False, c1_m11__mousemoved), 
            jr.Method("mouseDragged_3", ["int", "int", "int"], False, c1_m13__mousedragged), 
            jr.Method("mouseWheelMoved_3", ["int", "int", "int"], False, c1_m14__mousewheelmoved), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

