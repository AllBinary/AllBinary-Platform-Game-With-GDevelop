// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDGameGameCanvas

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "WAIT", jr.as_i(jr.call(jr.call_static("GameSpeed", "getInstance_0", []), "getDelay_0", [])))
    jr.set_field(this, "portion", jr.as_i(jr.JInt(4)))
    jr.set_field(this, "gamePerformanceInitUpdatePaintable", jr.new("GamePerformanceInitUpdatePaintable", []))
    jr.set_field(this, "gyroOrientationSensor", jr.call_static("GyroSensorFactory", "getInstance_0", []))
    jr.set_field(this, "accelerometerOrientationSensor", jr.call_static("AccelerometerSensorFactory", "getInstance_0", []))
    jr.set_field(this, "playerTimeDelayHelper", jr.new("TimeDelayHelper", [jr.JInt(2000)]))
    jr.set_field(this, "primaryPlayerQueue_pGDGameGameCanvas", jr.call_static("PrimaryPlayerQueueFactory", "getInstance_0", []))
    jr.set_field(this, "secondaryPlayerQueue_pGDGameGameCanvas", jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []))
    jr.set_field(this, "features", jr.call_static("Features", "getInstance_0", []))
    jr.set_field(this, "soundGameFeature", jr.get_field(jr.call_static("GameFeatureFactory", "getInstance_0", []), "SOUND"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__initspecialpaint(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("AllBinaryGameCanvas", this, "initSpecialPaint_0", [])
        Nil
        jr.call_inherited(this, "GDGameGameCanvas", "setStartIntermissionPaintable_1", [jr.new_with("GDGameGameCanvas$1GDStartIntermissionPaintable", this, [], [this])])
    jr.JNull
}

fn c1_m6__mediainit(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_inherited(this, "GDGameGameCanvas", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameGameCanvas", "commonStrings"), "START"), this, jr.JStr("mediaInit")])
        jr.call_static("AllBinaryMediaManager", "init_1", [jr.call_static("GDGameSoundsFactory", "getInstance_0", [])])
    jr.JNull
}

fn c1_m7__updatetouch(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_game_info = jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameLayerManager"), "getGameInfo_0", [])
        case jr.truth(jr.ne(jr.call(l_game_info, "getGameType_0", []), jr.get_field(jr.call_static("GameTypeFactory", "getInstance_0", []), "BOT"))) {
            True -> {
            let l_next_touch_input_factory = jr.cell(jr.call_static("GDGameTouchButtonsBuilder", "getInstance_1", [jr.call_inherited(this, "GDGameGameCanvas", "getSensorGameUpdateProcessor_0", [])]))
            case jr.truth(jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("TouchFeatureFactory", "getInstance_0", []), "AUTO_HIDE_SHOW_SCREEN_BUTTONS")])) {
                True -> {
                case jr.truth(jr.ge(jr.sub(jr.call(l_game_info, "getCurrentLevel_0", []), jr.call_inherited(this, "GDGameGameCanvas", "getStartLevel_0", [])), jr.JInt(1))) {
                    True -> {
                    jr.set(l_next_touch_input_factory, jr.call_static("GDGameNeededTouchButtonsBuilder", "getInstance_1", [jr.call_inherited(this, "GDGameGameCanvas", "getSensorGameUpdateProcessor_0", [])]))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.call_inherited(this, "GDGameGameCanvas", "updateCurrentTouchInputFactory_1", [jr.get(l_next_touch_input_factory)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m8__initconfigurable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_abe_client_information] = jargs
    jr.method(fn() {
            jr.try_catch(fn() {
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            case jr.truth(jr.call(jr.call_static("ChangedGameFeatureListener", "getInstance_0", []), "isChanged_0", [])) {
                True -> {
                jr.call_super("AllBinaryGameCanvas", this, "initConfigurable_1", [l_abe_client_information])
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Group Manager")])
                jr.call(jr.call_static("GroupLayerManagerListener", "getInstance_0", []), "init_1", [jr.JInt(3)])
                jr.call_static("AllBinaryVibration", "init_0", [])
                jr.call(jr.call_static("ChangedGameFeatureListener", "getInstance_0", []), "setChanged_1", [jr.JBool(False)])
                case jr.truth(jr.not(jr.call_inherited(this, "GDGameGameCanvas", "isRunning_0", []))) {
                    True -> {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.JInt(4), jr.JStr("Skipping Configurable")])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameGameCanvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameGameCanvas", "commonStrings"), "EXCEPTION"), this, jr.JStr("initConfigurable"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m9__threadinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            let l_portion = jr.as_i(jr.JInt(60))
            jr.call_super("AllBinaryGameCanvas", this, "initApp_1", [jr.get_field(this, "abeClientInformation")])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGameGameCanvas", "isRunning_0", []))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.call_inherited(this, "GDGameGameCanvas", "isInitialized_0", []))) {
                True -> {
                case jr.truth(jr.not(jr.call_inherited(this, "GDGameGameCanvas", "isRunning_0", []))) {
                    True -> {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Main Processors")])
                jr.call_inherited(this, "GDGameGameCanvas", "setWait_1", [jr.get_field(this, "WAIT")])
                jr.call_inherited(this, "GDGameGameCanvas", "loadState_0", [])
                let l_list = jr.new("BasicArrayListD", [])
                let l_features = jr.call_static("Features", "getInstance_0", [])
                let l_game_feature_factory = jr.call_static("GameFeatureFactory", "getInstance_0", [])
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "ARTIFICIAL_INTELLEGENCE_PROCESSOR")])) {
                    True -> {
                    jr.call(l_list, "add_1", [jr.new("OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer", [])])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "GAME_INPUT_LAYER_PROCESSOR")])) {
                    True -> {
                    jr.call(l_list, "add_1", [jr.new("OptimizedGameInputLayerProcessorForCollidableLayer", [])])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "COLLIDABLE_INTERFACE_LAYER_PROCESSOR")])) {
                    True -> {
                    jr.call(l_list, "add_1", [jr.new("OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer", [])])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "TICKABLE_LAYER_PROCESSOR")])) {
                    True -> {
                    jr.call(l_list, "add_1", [jr.new("OptimizedTickableLayerProcessor", [])])
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameLayerManager"), "setLayerProcessorList_1", [l_list])
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Initializing Game")])
                Nil
            }
                False -> Nil
            }
            jr.call(this, "buildGameInit_1", [jr.JBool(False)])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameGameCanvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameGameCanvas", "commonStrings"), "EXCEPTION"), this, jr.JStr("_init"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m10__buildgameinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_is_progress] = jargs
    jr.method(fn() {
            jr.call_inherited(this, "GDGameGameCanvas", "loadResources_1", [jr.call(jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameLayerManager"), "getGameInfo_0", []), "getCurrentLevel_0", [])])
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            let l_portion = jr.cell(jr.as_i(jr.JInt(30)))
            case jr.truth(case jr.truth(l_is_progress) { True -> jr.call_inherited(this, "GDGameGameCanvas", "isMainCanvas_0", []) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_progress_canvas, "start_0", [])
            jr.call(jr.call_inherited(this, "GDGameGameCanvas", "getCustomCommandListener_0", []), "commandAction_2", [jr.get_field(jr.call_static("MyCommandsFactory", "getInstance_0", []), "SET_DISPLAYABLE"), l_progress_canvas])
            jr.set(l_portion, jr.as_i(jr.JInt(4)))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.call_static("PrimaryPlayerQueueFactory", "getInstance_0", []), "clear_0", [])
            jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "clear_0", [])
            jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameLayerManager"), "cleanup_0", [])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGameGameCanvas", "isRunning_0", []))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Building Game Level")])
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Set Background")])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGameGameCanvas", "isRunning_0", []))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameLayerManager"), "append_1", [jr.new("PlayerGameInputGameLayer", [jr.JInt(0)])])
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Ending Custom Build")])
            case jr.truth(jr.ne(jr.call(jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameLayerManager"), "getGameInfo_0", []), "getGameType_0", []), jr.get_field(jr.call_static("GameTypeFactory", "getInstance_0", []), "BOT"))) {
            True -> {
            Nil
        }
            False -> Nil
        }
            jr.call_super("AllBinaryGameCanvas", this, "buildGame_1", [jr.get_field(this, "portion")])
            jr.call(jr.call_inherited(this, "GDGameGameCanvas", "getStartIntermissionInterface_0", []), "setEnabled_1", [jr.JBool(True)])
            jr.call(jr.call_inherited(this, "GDGameGameCanvas", "getEndLevelIntermissionInterface_0", []), "setEnabled_1", [jr.JBool(False)])
            jr.call(this, "setGameState_1", [jr.get_field(jr.get_inherited(this, "GDGameGameCanvas", "gameStateFactory"), "PLAYING_GAME_STATE")])
        jr.JNull
    })
}

fn c1_m11__setgamestate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_state] = jargs
        jr.call_super("AllBinaryGameCanvas", this, "setGameState_1", [l_game_state])
        let l_intermission_factory = jr.call_static("IntermissionFactory", "getInstance_0", [])
        case jr.truth(jr.eq(jr.call_inherited(this, "GDGameGameCanvas", "getGameState_0", []), jr.get_field(jr.get_inherited(this, "GDGameGameCanvas", "gameStateFactory"), "PLAYING_GAME_STATE"))) {
            True -> {
            jr.call_inherited(this, "GDGameGameCanvas", "setMainStateProcessor_1", [jr.call_inherited(this, "GDGameGameCanvas", "getProcessGameProcessor_0", [])])
            Nil
        }
            False -> case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.call_inherited(this, "GDGameGameCanvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "WAIT_LEVEL_INTERMISSION_GAME_STATE"))) { True -> jr.JBool(True) False -> jr.eq(jr.call_inherited(this, "GDGameGameCanvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")) }) { True -> jr.JBool(True) False -> jr.eq(jr.call_inherited(this, "GDGameGameCanvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")) }) {
            True -> {
            Nil
        }
            False -> {
            jr.call_inherited(this, "GDGameGameCanvas", "setMainStateProcessor_1", [jr.call_inherited(this, "GDGameGameCanvas", "getProcessGameProcessor_0", [])])
            Nil
        }
        }
        }
    jr.JNull
}

fn c1_m15__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_inherited(this, "GDGameGameCanvas", "clear_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameGameCanvas", "basicSetColorUtil"), "setBasicColorP_2", [l_graphics, jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameLayerManager"), "getForegroundBasicColor_0", [])])
        jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameLayerManager"), "paint_3", [l_graphics, jr.JInt(0), jr.JInt(0)])
        jr.call(jr.get_inherited(this, "GDGameGameCanvas", "nonBotPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameGameCanvas", "gameSpecificPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_field(this, "gamePerformanceInitUpdatePaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameGameCanvas", "touchPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameGameCanvas", "screenCapture"), "saveFrame_0", [])
        let l_half_height = jr.as_i(jr.call(jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []), "getLastHalfHeight_0", []))
        jr.call(l_graphics, "drawString_4", [jr.call(jr.get_field(this, "gyroOrientationSensor"), "toString_0", []), jr.JInt(0), jr.add(jr.add(l_half_height, jr.JInt(30)), jr.JInt(60)), jr.JInt(0)])
        jr.call(l_graphics, "drawString_4", [jr.call(jr.get_field(this, "accelerometerOrientationSensor"), "toString_0", []), jr.JInt(0), jr.add(jr.add(l_half_height, jr.JInt(30)), jr.JInt(75)), jr.JInt(0)])
        jr.call(jr.call_inherited(this, "GDGameGameCanvas", "getTouchPaintableP_0", []), "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m21__processgame(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.call(jr.get_field(this, "playerTimeDelayHelper"), "isTimeTNT_0", [])) {
            True -> {
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(this, "soundGameFeature")])) {
                True -> {
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call_super("AllBinaryGameCanvas", this, "processGame_0", [])
        jr.call(jr.get_field(this, "gamePerformanceInitUpdatePaintable"), "update_0", [])
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_abe_client_information, l_command_listener, l_all_binary_game_layer_manager] = jargs
        jr.super_init("AllBinaryGameCanvas", this, [l_command_listener, l_all_binary_game_layer_manager, jr.new("BasicHighScoresFactory", [l_abe_client_information, jr.call_static("GDGameSoftwareInfo", "getInstance_0", [])]), jr.new("GDGameStaticInitializerFactory", []), jr.JBool(False)])
        c1_jfields(this)
        jr.set_field(this, "abeClientInformation", l_abe_client_information)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameGameCanvas",
        "org.allbinary.game.canvas.GDGameGameCanvas",
        "AllBinaryGameCanvas",
        [],
        False,
        [#("WAIT", jr.JInt(0)), #("portion", jr.JInt(0)), #("abeClientInformation", jr.JNull), #("gamePerformanceInitUpdatePaintable", jr.JNull), #("gyroOrientationSensor", jr.JNull), #("accelerometerOrientationSensor", jr.JNull), #("playerTimeDelayHelper", jr.JNull), #("primaryPlayerQueue_pGDGameGameCanvas", jr.JNull), #("secondaryPlayerQueue_pGDGameGameCanvas", jr.JNull), #("features", jr.JNull), #("soundGameFeature", jr.JNull)],
        [],
        [
            jr.Method("initSpecialPaint_0", [], False, c1_m5__initspecialpaint), 
            jr.Method("mediaInit_0", [], False, c1_m6__mediainit), 
            jr.Method("updateTouch_0", [], False, c1_m7__updatetouch), 
            jr.Method("initConfigurable_1", ["AbeClientInformationInterface"], False, c1_m8__initconfigurable), 
            jr.Method("threadInit_0", [], False, c1_m9__threadinit), 
            jr.Method("buildGameInit_1", ["boolean"], False, c1_m10__buildgameinit), 
            jr.Method("setGameState_1", ["GameState"], False, c1_m11__setgamestate), 
            jr.Method("draw_1", ["Graphics"], False, c1_m15__draw), 
            jr.Method("processGame_0", [], False, c1_m21__processgame), 
            jr.Method("jinit_3", ["AbeClientInformationInterface", "CommandListener", "AllBinaryGameLayerManager"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGameGameCanvas$1GDStartIntermissionPaintable

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_combat_game_canvas] = jargs
                jr.super_init("StartIntermissionPaintable", this, [l_combat_game_canvas, jr.array_of("L", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")]), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), jr.call_static("MidpFont", "getDefaultFont_0", [])])
                c2_jfields(this)
                jr.set_inherited(this, "GDGameGameCanvas$1GDStartIntermissionPaintable", "lineYOffsetArray", jr.array_of("I", [jr.JInt(0)]))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDGameGameCanvas$1GDStartIntermissionPaintable",
        "org.allbinary.game.canvas.GDGameGameCanvas$1GDStartIntermissionPaintable",
        "StartIntermissionPaintable",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["AllBinaryGameCanvas"], False, c2_jinit1)],
        c2_jfields,
        c2_jclinit,
    )
}

