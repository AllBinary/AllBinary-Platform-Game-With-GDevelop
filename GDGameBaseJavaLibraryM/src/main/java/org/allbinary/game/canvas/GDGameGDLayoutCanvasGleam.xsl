<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDGamePhase1Canvas

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "imageCache", jr.call_static("ImageCacheFactory", "getInstance_0", []))
    jr.set_field(this, "GD_LAYOUT_COLOR", jr.JStr("GDLayout1Color"))
    jr.set_field(this, "WAIT", jr.as_i(jr.call(jr.call_static("GameSpeed", "getInstance_0", []), "getDelay_0", [])))
    jr.set_field(this, "portion", jr.as_i(jr.JInt(4)))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "stringBuilder", jr.new("StringMaker", []))
    jr.set_field(this, "specialAnimation", jr.call_static("SpecialAnimation", "getInstance_0", []))
    jr.set_field(this, "tileLayerPaintable", jr.call_static("NullPaintable", "getInstance_0", []))
    jr.set_field(this, "gdGameInputProcessor", jr.new("GDGameInputProcessor", []))
    jr.set_field(this, "downKeyEventHandler", jr.call_static("DownKeyEventHandler", "getInstance_0", []))
    jr.set_field(this, "upKeyEventHandler", jr.call_static("UpKeyEventHandler", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "initGameProcessor", jr.new("InitGameProcessor", [this]))
    jr.set_field(this, "gamePerformanceInitUpdatePaintable", jr.new("GamePerformanceInitUpdatePaintable", []))
    jr.set_field(this, "gyroOrientationSensor", jr.call_static("GyroSensorFactory", "getInstance_0", []))
    jr.set_field(this, "accelerometerOrientationSensor", jr.call_static("AccelerometerSensorFactory", "getInstance_0", []))
    jr.set_field(this, "playerTimeDelayHelper", jr.new("TimeDelayHelper", [jr.JInt(2000)]))
    jr.set_field(this, "primaryPlayerQueue_pGDGamePhase1Canvas", jr.call_static("PrimaryPlayerQueueFactory", "getInstance_0", []))
    jr.set_field(this, "secondaryPlayerQueue_pGDGamePhase1Canvas", jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []))
    jr.set_field(this, "features", jr.call_static("Features", "getInstance_0", []))
    jr.set_field(this, "soundGameFeature", jr.get_field(jr.call_static("GameFeatureFactory", "getInstance_0", []), "SOUND"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m19__getingamemenubehavior(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.call_static("BaseMenuBehavior", "getInstance_0", [])
}

fn c1_m21__setprocessgameprocessorinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.call(jr.call_static("ProgressCanvasFactory", "getInstance_0", []), "isInGame_0", [])) {
            True -&gt; {
            jr.call_inherited(this, "GDGamePhase1Canvas", "setProcessGameProcessor_1", [jr.new("GameProcessor", [this])])
            case jr.truth(jr.eq(jr.call_inherited(this, "GDGamePhase1Canvas", "getMainStateProcessor_0", []), jr.get_field(this, "initGameProcessor"))) {
                True -&gt; {
                case jr.truth(jr.eq(jr.call_inherited(this, "GDGamePhase1Canvas", "getGameState_0", []), jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "gameStateFactory"), "PLAYING_GAME_STATE"))) {
                    True -&gt; {
                    jr.call_inherited(this, "GDGamePhase1Canvas", "setMainStateProcessor_1", [jr.call_inherited(this, "GDGamePhase1Canvas", "getProcessGameProcessor_0", [])])
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }
            False -&gt; {
            jr.call_inherited(this, "GDGamePhase1Canvas", "setProcessGameProcessor_1", [jr.get_field(this, "initGameProcessor")])
            Nil
        }
        }
    jr.JNull
}

fn c1_m22__setplayinggamestate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_inherited(this, "GDGamePhase1Canvas", "setWait_1", [jr.get_field(this, "WAIT")])
        jr.call_inherited(this, "GDGamePhase1Canvas", "setGameSpecificPaintableP_1", [jr.new_with("GDGamePhase1Canvas$1", this, [], [])])
    jr.JNull
}

fn c1_m23__open(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_super("CombatGameCanvas", this, "open_0", [])
        jr.call(jr.get_field(this, "specialAnimation"), "open_0", [])
    jr.JNull
}

fn c1_m24__close(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_super("CombatGameCanvas", this, "close_0", [])
        jr.call(jr.get_field(this, "specialAnimation"), "close_0", [])
    jr.JNull
}

fn c1_m25__initspecialpaint(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_super("CombatGameCanvas", this, "initSpecialPaint_0", [])
        jr.set_field(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "enabled", jr.JBool(False))
        jr.call_inherited(this, "GDGamePhase1Canvas", "setStartIntermissionPaintable_1", [jr.call_static("NullInitUpdatePaintable", "getInstance_0", [])])
    jr.JNull
}

fn c1_m26__mediainit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "commonStrings"), "START"), this, jr.JStr("mediaInit")])
        jr.call_static("AllBinaryMediaManager", "init_1", [jr.call_static("GDGameSoundsFactory", "getInstance_0", [])])
    jr.JNull
}

fn c1_m27__updatetouch(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_game_info = jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), "getGameInfo_0", [])
    jr.JNull
}

fn c1_m28__initconfigurable(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_abe_client_information] = jargs
    jr.method(fn() {
            jr.try_catch(fn() {
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            case jr.truth(jr.call(jr.call_static("ChangedGameFeatureListener", "getInstance_0", []), "isChanged_0", [])) {
                True -&gt; {
                jr.call_super("CombatGameCanvas", this, "initConfigurable_1", [l_abe_client_information])
                jr.call_static("AllBinaryVibration", "init_0", [])
                jr.call_super("CombatGameCanvas", this, "initConfigurablePortion_1", [jr.get_field(this, "portion")])
                jr.call(jr.call_static("ChangedGameFeatureListener", "getInstance_0", []), "setChanged_1", [jr.JBool(False)])
                case jr.truth(jr.not(jr.call_inherited(this, "GDGamePhase1Canvas", "isRunning_0", []))) {
                    True -&gt; {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            }
                False -&gt; {
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.JInt(4), jr.JStr("Skipping Configurable")])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "commonStrings"), "EXCEPTION"), this, jr.JStr("initConfigurable"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m29__threadinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            let l_portion = jr.as_i(jr.JInt(60))
            jr.call_super("CombatGameCanvas", this, "initApp_1", [jr.get_field(this, "abeClientInformation")])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGamePhase1Canvas", "isRunning_0", []))) {
                True -&gt; {
                jr.ret(jr.JNull)
                Nil
            }
                False -&gt; Nil
            }
            case jr.truth(jr.not(jr.call_inherited(this, "GDGamePhase1Canvas", "isInitialized_0", []))) {
                True -&gt; {
                case jr.truth(jr.not(jr.call_inherited(this, "GDGamePhase1Canvas", "isRunning_0", []))) {
                    True -&gt; {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -&gt; Nil
                }
                let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Main Processors")])
                jr.call_inherited(this, "GDGamePhase1Canvas", "setWait_1", [jr.get_field(this, "WAIT")])
                jr.call_inherited(this, "GDGamePhase1Canvas", "loadState_0", [])
                let l_list = jr.new("BasicArrayListD", [])
                let l_features = jr.call_static("Features", "getInstance_0", [])
                let l_game_feature_factory = jr.call_static("GameFeatureFactory", "getInstance_0", [])
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "ARTIFICIAL_INTELLEGENCE_PROCESSOR")])) {
                    True -&gt; {
                    jr.call(l_list, "add_1", [jr.new("OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer", [])])
                    Nil
                }
                    False -&gt; Nil
                }
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "GAME_INPUT_LAYER_PROCESSOR")])) {
                    True -&gt; {
                    jr.call(l_list, "add_1", [jr.new("OptimizedGameInputLayerProcessorForCollidableLayer", [])])
                    Nil
                }
                    False -&gt; Nil
                }
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "TICKABLE_LAYER_PROCESSOR")])) {
                    True -&gt; {
                    jr.call(l_list, "add_1", [jr.new("OptimizedTickableLayerProcessor", [])])
                    Nil
                }
                    False -&gt; Nil
                }
                jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), "setLayerProcessorList_1", [l_list])
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Initializing Game")])
                Nil
            }
                False -&gt; Nil
            }
            jr.call_inherited(this, "GDGamePhase1Canvas", "addPlayerGameInput_1", [jr.call(jr.get_field(this, "gdGameInputProcessor"), "getPlayerGameInput_0", [])])
            jr.call(this, "buildGame_1", [jr.JBool(False)])
            jr.call(jr.call_static("FullScreenUtil", "getInstance_0", []), "initOnRun_2", [this, jr.call_inherited(this, "GDGamePhase1Canvas", "getCustomCommandListener_0", [])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "commonStrings"), "EXCEPTION"), this, jr.JStr("_init"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m30__buildgame(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_is_progress] = jargs
    jr.method(fn() {
            jr.set_field(this, "specialAnimation", jr.call_static("GD0SpecialAnimation", "getInstance_2", [this, jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager")]))
            jr.call(this, "setPlayingGameState_0", [])
            jr.call_inherited(this, "GDGamePhase1Canvas", "loadResources_1", [jr.call(jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), "getGameInfo_0", []), "getCurrentLevel_0", [])])
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            let l_portion = jr.cell(jr.as_i(jr.JInt(30)))
            case jr.truth(case jr.truth(l_is_progress) { True -&gt; jr.call_inherited(this, "GDGamePhase1Canvas", "isMainCanvas_0", []) False -&gt; jr.JBool(False) }) {
            True -&gt; {
            jr.call(l_progress_canvas, "start_0", [])
            jr.call(jr.call_inherited(this, "GDGamePhase1Canvas", "getCustomCommandListener_0", []), "commandAction_2", [jr.get_field(jr.call_static("MyCommandsFactory", "getInstance_0", []), "SET_DISPLAYABLE"), l_progress_canvas])
            jr.set(l_portion, jr.as_i(jr.JInt(4)))
            Nil
        }
            False -&gt; Nil
        }
            jr.call(jr.call_static("PrimaryPlayerQueueFactory", "getInstance_0", []), "clear_0", [])
            jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "clear_0", [])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGamePhase1Canvas", "isRunning_0", []))) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Building Game Level")])
            let l_layer_manager = jr.call_inherited(this, "GDGamePhase1Canvas", "getLayerManager_0", [])
            jr.call(jr.new("GDGamePhase1LevelBuilder", [l_layer_manager]), "build_0", [])
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Set Background")])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGamePhase1Canvas", "isRunning_0", []))) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Ending Custom Build")])
            case jr.truth(jr.ne(jr.call(jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), "getGameInfo_0", []), "getGameType_0", []), jr.get_field(jr.call_static("GameTypeFactory", "getInstance_0", []), "BOT"))) {
            True -&gt; {
            Nil
        }
            False -&gt; Nil
        }
            jr.call_super("CombatGameCanvas", this, "buildGame_1", [jr.get_field(this, "portion")])
            jr.call(jr.call_inherited(this, "GDGamePhase1Canvas", "getStartIntermissionInterface_0", []), "setEnabled_1", [jr.JBool(True)])
            jr.call(jr.call_inherited(this, "GDGamePhase1Canvas", "getEndLevelIntermissionInterface_0", []), "setEnabled_1", [jr.JBool(False)])
            jr.call(this, "setGameState_1", [jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "gameStateFactory"), "PLAYING_GAME_STATE")])
        jr.JNull
    })
}

fn c1_m31__setgamestate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_state] = jargs
        jr.call_super("CombatGameCanvas", this, "setGameState_1", [l_game_state])
        let l_intermission_factory = jr.call_static("IntermissionFactory", "getInstance_0", [])
        case jr.truth(jr.eq(jr.call_inherited(this, "GDGamePhase1Canvas", "getGameState_0", []), jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "gameStateFactory"), "PLAYING_GAME_STATE"))) {
            True -&gt; {
            jr.call_inherited(this, "GDGamePhase1Canvas", "setMainStateProcessor_1", [jr.call_inherited(this, "GDGamePhase1Canvas", "getProcessGameProcessor_0", [])])
            Nil
        }
            False -&gt; case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.call_inherited(this, "GDGamePhase1Canvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "WAIT_LEVEL_INTERMISSION_GAME_STATE"))) { True -&gt; jr.JBool(True) False -&gt; jr.eq(jr.call_inherited(this, "GDGamePhase1Canvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")) }) { True -&gt; jr.JBool(True) False -&gt; jr.eq(jr.call_inherited(this, "GDGamePhase1Canvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")) }) {
            True -&gt; {
            Nil
        }
            False -&gt; {
            jr.call_inherited(this, "GDGamePhase1Canvas", "setMainStateProcessor_1", [jr.call_inherited(this, "GDGamePhase1Canvas", "getProcessGameProcessor_0", [])])
            Nil
        }
        }
        }
    jr.JNull
}

fn c1_m35__draw(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_graphics] = jargs
        jr.call_inherited(this, "GDGamePhase1Canvas", "clear_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "basicSetColorUtil"), "setBasicColorP_2", [l_graphics, jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "tileLayerPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), "paint_3", [l_graphics, jr.JInt(0), jr.JInt(0)])
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "nonBotPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameSpecificPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "touchPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "screenCapture"), "saveFrame_0", [])
        jr.call(jr.call_inherited(this, "GDGamePhase1Canvas", "getTouchPaintableP_0", []), "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m41__processgame(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.call(jr.get_field(this, "playerTimeDelayHelper"), "isTimeTNT_0", [])) {
            True -&gt; {
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(this, "soundGameFeature")])) {
                True -&gt; {
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }
            False -&gt; Nil
        }
        jr.call_super("CombatGameCanvas", this, "processGame_0", [])
        jr.call(jr.get_field(this, "gamePerformanceInitUpdatePaintable"), "update_0", [])
    jr.JNull
}

fn c1_m42__processplayinggame(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(jr.get_field(this, "gdNodeStatsFactory"), "reset_0", [])
        jr.call(jr.get_field(this, "musicManager"), "process_0", [])
        jr.call(jr.get_field(this, "gdGameInputProcessor"), "process_2", [jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), jr.get_field(this, "specialAnimation")])
        jr.call_super("CombatGameCanvas", this, "processPlayingGame_0", [])
        jr.call(jr.get_field(this, "specialAnimation"), "process_0", [])
        jr.call(jr.get_field(this, "gdNodeStatsFactory"), "log_2", [jr.get_field(this, "stringBuilder"), this])
    jr.JNull
}

fn c1_m43__nextsong(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_next_song_sound, l_left_volume, l_right_volume] = jargs
    let l_left_volume = jr.as_i(l_left_volume)
    let l_right_volume = jr.as_i(l_right_volume)
        jr.call(jr.get_field(this, "musicManager"), "nextSong_3", [l_next_song_sound, l_left_volume, l_right_volume])
    jr.JNull
}

fn c1_m44__endgamethread(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_super("CombatGameCanvas", this, "endGameThread_0", [])
        jr.call(jr.get_field(this, "musicManager"), "stop_0", [])
    jr.JNull
}

fn c1_m45__addcommands(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_gd_game_command_factory = jr.call_static("GDGameCommandFactory", "getInstance_0", [])
        let l_game_commands_factory = jr.call_static("GameCommandsFactory", "getInstance_0", [])
        let l_my_commands_factory = jr.call_static("MyCommandsFactory", "getInstance_0", [])
        case jr.truth(jr.ne(jr.call_static("DebugFactory", "getInstance_0", []), jr.call_static("NoDebug", "getInstance_0", []))) {
            True -&gt; {
            jr.call_inherited(this, "GDGamePhase1Canvas", "addCommand_1", [jr.get_field(l_game_commands_factory, "START_TRACE")])
            Nil
        }
            False -&gt; Nil
        }
        jr.call_inherited(this, "GDGamePhase1Canvas", "addCommand_1", [jr.get_field(l_game_commands_factory, "RESTART_COMMAND")])
        jr.call_inherited(this, "GDGamePhase1Canvas", "addCommand_1", [jr.get_field(l_my_commands_factory, "PAUSE_COMMAND")])
        jr.call_inherited(this, "GDGamePhase1Canvas", "addCommand_1", [jr.get_field(l_game_commands_factory, "QUIT_COMMAND")])
    jr.JNull
}

fn c1_m46__handlerawkey(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_key_code, l_device_id, l_repeated] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_device_id = jr.as_i(l_device_id)
    jr.JNull
}

fn c1_m47__addkeyinputlistener(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_player_game_input] = jargs
        jr.call_super("CombatGameCanvas", this, "addKeyInputListener_1", [l_player_game_input])
        jr.call(jr.call(jr.get_field(this, "downKeyEventHandler"), "getInstanceForPlayer_1", [jr.call(l_player_game_input, "getPlayerInputId_0", [])]), "addListenerSingleThreaded_1", [l_player_game_input])
        jr.call(jr.call(jr.get_field(this, "upKeyEventHandler"), "getInstanceForPlayer_1", [jr.call(l_player_game_input, "getPlayerInputId_0", [])]), "addListenerSingleThreaded_1", [l_player_game_input])
    jr.JNull
}

fn c1_m48__removeallgamekeyinputlistenersonbuild(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m49__removekeyinputlistener(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_player_game_input] = jargs
        jr.call_super("CombatGameCanvas", this, "removeKeyInputListener_1", [l_player_game_input])
        jr.call(jr.get_field(this, "downKeyEventHandler"), "removeListener_1", [l_player_game_input])
        jr.call(jr.get_field(this, "upKeyEventHandler"), "removeListener_1", [l_player_game_input])
    jr.JNull
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>}

fn c1_m50__setrunning(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_running] = jargs
        jr.call_super("CombatGameCanvas", this, "setRunning_1", [l_running])
        jr.try_catch(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) { True -&gt; jr.JBool(True) False -&gt; jr.call_static("J2MEUtil", "isHTML_0", []) }) { True -&gt; jr.not(l_running) False -&gt; jr.JBool(False) }) {
                True -&gt; {
                let l_current_displayable_factory = jr.call_static("CurrentDisplayableFactory", "getInstance_0", [])
                jr.call(l_current_displayable_factory, "clearRunnable_0", [])
                jr.call(this, "end_0", [])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "commonStrings"), "EXCEPTION"), this, jr.get_inherited(this, "GDGamePhase1Canvas", "SET_RUNNING"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m51__end2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m52__end(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.try_catch(fn() {
            jr.call_super("CombatGameCanvas", this, "end_0", [])
            jr.call(jr.get_field(this, "musicManager"), "stop_0", [])
            jr.call_inherited(this, "GDGamePhase1Canvas", "cleanupManager_0", [])
            jr.call(jr.get_field(this, "specialAnimation"), "reset_0", [])
            jr.call(jr.call_static("GDGameGlobals", "getInstance_0", []), "reset_0", [])
            jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "commonStrings"), "END")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GDGamePhase1Canvas", "commonStrings"), "END"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit18(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_abe_client_information, l_command_listener, l_all_binary_game_layer_manager] = jargs
        jr.super_init("CombatGameCanvas", this, [l_command_listener, l_all_binary_game_layer_manager, jr.call_static("NoHighScoresFactory", "getInstance_0", []), jr.new("GDGameStaticInitializerFactory", []), jr.JBool(False)])
        c1_jfields(this)
        jr.set_field(jr.get_field(this, "gdResources"), "currentLayoutRequiredTotal", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "abeClientInformation", l_abe_client_information)
        jr.set_field(this, "musicManager", jr.call_static("MusicManagerFactory", "createMusicManager_1", [jr.get_field(jr.call_static("GD0GameMusicFactory", "getInstance_0", []), "soundList")]))
        jr.call_inherited(this, "GDGamePhase1Canvas", "cleanupGame_0", [])
        jr.call(jr.call_static("LayerManagerEventHandler", "getInstance_0", []), "addListener_1", [jr.call_static("GroupLayerManagerListener", "getInstance_0", [])])
        let l_background_basic_color = jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(99), jr.JInt(99), jr.JInt(99)])])
        let l_foreground_basic_color = jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.sub(jr.JInt(255), jr.get_field(l_background_basic_color, "red")), jr.sub(jr.JInt(255), jr.get_field(l_background_basic_color, "green")), jr.sub(jr.JInt(255), jr.get_field(l_background_basic_color, "blue"))])])
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), "setBackgroundBasicColor_1", [l_background_basic_color])
        jr.call(jr.get_inherited(this, "GDGamePhase1Canvas", "gameLayerManager"), "setForegroundBasicColor_1", [l_foreground_basic_color])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGamePhase1Canvas",
        "org.allbinary.game.canvas.GDGamePhase1Canvas",
        "CombatGameCanvas",
        [],
        False,
        [#("basicColorUtil", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("imageCache", jr.JNull), #("GD_LAYOUT_COLOR", jr.JNull), #("WAIT", jr.JInt(0)), #("portion", jr.JInt(0)), #("gdResources", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("stringBuilder", jr.JNull), #("specialAnimation", jr.JNull), #("tileLayerPaintable", jr.JNull), #("gdGameInputProcessor", jr.JNull), #("downKeyEventHandler", jr.JNull), #("upKeyEventHandler", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("musicManager", jr.JNull), #("abeClientInformation", jr.JNull), #("initGameProcessor", jr.JNull), #("gamePerformanceInitUpdatePaintable", jr.JNull), #("gyroOrientationSensor", jr.JNull), #("accelerometerOrientationSensor", jr.JNull), #("playerTimeDelayHelper", jr.JNull), #("primaryPlayerQueue_pGDGamePhase1Canvas", jr.JNull), #("secondaryPlayerQueue_pGDGamePhase1Canvas", jr.JNull), #("features", jr.JNull), #("soundGameFeature", jr.JNull)],
        [],
        [
            jr.Method("getInGameMenuBehavior_0", [], False, c1_m19__getingamemenubehavior), 
            jr.Method("setProcessGameProcessorInit_0", [], False, c1_m21__setprocessgameprocessorinit), 
            jr.Method("setPlayingGameState_0", [], False, c1_m22__setplayinggamestate), 
            jr.Method("open_0", [], False, c1_m23__open), 
            jr.Method("close_0", [], False, c1_m24__close), 
            jr.Method("initSpecialPaint_0", [], False, c1_m25__initspecialpaint), 
            jr.Method("mediaInit_0", [], False, c1_m26__mediainit), 
            jr.Method("updateTouch_0", [], False, c1_m27__updatetouch), 
            jr.Method("initConfigurable_1", ["AbeClientInformationInterface"], False, c1_m28__initconfigurable), 
            jr.Method("threadInit_0", [], False, c1_m29__threadinit), 
            jr.Method("buildGame_1", ["boolean"], False, c1_m30__buildgame), 
            jr.Method("setGameState_1", ["GameState"], False, c1_m31__setgamestate), 
            jr.Method("draw_1", ["Graphics"], False, c1_m35__draw), 
            jr.Method("processGame_0", [], False, c1_m41__processgame), 
            jr.Method("processPlayingGame_0", [], False, c1_m42__processplayinggame), 
            jr.Method("nextSong_3", ["Sound", "int", "int"], False, c1_m43__nextsong), 
            jr.Method("endGameThread_0", [], False, c1_m44__endgamethread), 
            jr.Method("addCommands_0", [], False, c1_m45__addcommands), 
            jr.Method("handleRawKey_3", ["int", "int", "boolean"], False, c1_m46__handlerawkey), 
            jr.Method("addKeyInputListener_1", ["PlayerGameInput"], False, c1_m47__addkeyinputlistener), 
            jr.Method("removeAllGameKeyInputListenersOnBuild_0", [], False, c1_m48__removeallgamekeyinputlistenersonbuild), 
            jr.Method("removeKeyInputListener_1", ["PlayerGameInput"], False, c1_m49__removekeyinputlistener), 
            jr.Method("setRunning_1", ["boolean"], False, c1_m50__setrunning), 
            jr.Method("end2_0", [], False, c1_m51__end2), 
            jr.Method("end_0", [], False, c1_m52__end), 
            jr.Method("jinit_3", ["AbeClientInformationInterface", "CommandListener", "AllBinaryGameLayerManager"], False, c1_jinit18)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGamePhase1Canvas$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "specialAnimation", jr.call_static("GD0SpecialAnimation", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m2__paint(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_graphics] = jargs
                jr.call(jr.get_field(this, "specialAnimation"), "paintXY_3", [l_graphics, jr.JInt(0), jr.JInt(0)])
    jr.JNull
}

fn c2_m3__paintthreed(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_graphics] = jargs
                jr.call(jr.get_field(this, "specialAnimation"), "paintThreedXYZ_4", [l_graphics, jr.JInt(0), jr.JInt(0), jr.JInt(0)])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Paintable", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GDGamePhase1Canvas$1",
        "org.allbinary.game.canvas.GDGamePhase1Canvas$1",
        "Paintable",
        [],
        False,
        [#("jouter", jr.JNull), #("specialAnimation", jr.JNull)],
        [],
        [
            jr.Method("paint_1", ["Graphics"], False, c2_m2__paint), 
            jr.Method("paintThreed_1", ["Graphics"], False, c2_m3__paintthreed), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDGameTitleCanvas

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "imageCache", jr.call_static("ImageCacheFactory", "getInstance_0", []))
    jr.set_field(this, "GD_LAYOUT_COLOR", jr.JStr("GDLayout2Color"))
    jr.set_field(this, "WAIT", jr.as_i(jr.call(jr.call_static("GameSpeed", "getInstance_0", []), "getDelay_0", [])))
    jr.set_field(this, "portion", jr.as_i(jr.JInt(4)))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "stringBuilder", jr.new("StringMaker", []))
    jr.set_field(this, "specialAnimation", jr.call_static("SpecialAnimation", "getInstance_0", []))
    jr.set_field(this, "tileLayerPaintable", jr.call_static("NullPaintable", "getInstance_0", []))
    jr.set_field(this, "gdGameInputProcessor", jr.new("GDGameInputProcessor", []))
    jr.set_field(this, "downKeyEventHandler", jr.call_static("DownKeyEventHandler", "getInstance_0", []))
    jr.set_field(this, "upKeyEventHandler", jr.call_static("UpKeyEventHandler", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "initGameProcessor", jr.new("InitGameProcessor", [this]))
    jr.set_field(this, "gamePerformanceInitUpdatePaintable", jr.new("GamePerformanceInitUpdatePaintable", []))
    jr.set_field(this, "gyroOrientationSensor", jr.call_static("GyroSensorFactory", "getInstance_0", []))
    jr.set_field(this, "accelerometerOrientationSensor", jr.call_static("AccelerometerSensorFactory", "getInstance_0", []))
    jr.set_field(this, "playerTimeDelayHelper", jr.new("TimeDelayHelper", [jr.JInt(2000)]))
    jr.set_field(this, "primaryPlayerQueue_pGDGameTitleCanvas", jr.call_static("PrimaryPlayerQueueFactory", "getInstance_0", []))
    jr.set_field(this, "secondaryPlayerQueue_pGDGameTitleCanvas", jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []))
    jr.set_field(this, "features", jr.call_static("Features", "getInstance_0", []))
    jr.set_field(this, "soundGameFeature", jr.get_field(jr.call_static("GameFeatureFactory", "getInstance_0", []), "SOUND"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m19__getingamemenubehavior(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.call_static("BaseMenuBehavior", "getInstance_0", [])
}

fn c1_m21__setprocessgameprocessorinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.call(jr.call_static("ProgressCanvasFactory", "getInstance_0", []), "isInGame_0", [])) {
            True -&gt; {
            jr.call_inherited(this, "GDGameTitleCanvas", "setProcessGameProcessor_1", [jr.new("GameProcessor", [this])])
            case jr.truth(jr.eq(jr.call_inherited(this, "GDGameTitleCanvas", "getMainStateProcessor_0", []), jr.get_field(this, "initGameProcessor"))) {
                True -&gt; {
                case jr.truth(jr.eq(jr.call_inherited(this, "GDGameTitleCanvas", "getGameState_0", []), jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "gameStateFactory"), "PLAYING_GAME_STATE"))) {
                    True -&gt; {
                    jr.call_inherited(this, "GDGameTitleCanvas", "setMainStateProcessor_1", [jr.call_inherited(this, "GDGameTitleCanvas", "getProcessGameProcessor_0", [])])
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }
            False -&gt; {
            jr.call_inherited(this, "GDGameTitleCanvas", "setProcessGameProcessor_1", [jr.get_field(this, "initGameProcessor")])
            Nil
        }
        }
    jr.JNull
}

fn c1_m22__setplayinggamestate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_inherited(this, "GDGameTitleCanvas", "setWait_1", [jr.get_field(this, "WAIT")])
        jr.call_inherited(this, "GDGameTitleCanvas", "setGameSpecificPaintableP_1", [jr.new_with("GDGameTitleCanvas$1", this, [], [])])
    jr.JNull
}

fn c1_m23__open(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_super("CombatGameCanvas", this, "open_0", [])
        jr.call(jr.get_field(this, "specialAnimation"), "open_0", [])
    jr.JNull
}

fn c1_m24__close(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_super("CombatGameCanvas", this, "close_0", [])
        jr.call(jr.get_field(this, "specialAnimation"), "close_0", [])
    jr.JNull
}

fn c1_m25__initspecialpaint(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_super("CombatGameCanvas", this, "initSpecialPaint_0", [])
        jr.set_field(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "enabled", jr.JBool(False))
        jr.call_inherited(this, "GDGameTitleCanvas", "setStartIntermissionPaintable_1", [jr.call_static("NullInitUpdatePaintable", "getInstance_0", [])])
    jr.JNull
}

fn c1_m26__mediainit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "commonStrings"), "START"), this, jr.JStr("mediaInit")])
        jr.call_static("AllBinaryMediaManager", "init_1", [jr.call_static("GDGameSoundsFactory", "getInstance_0", [])])
    jr.JNull
}

fn c1_m27__updatetouch(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_game_info = jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), "getGameInfo_0", [])
    jr.JNull
}

fn c1_m28__initconfigurable(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_abe_client_information] = jargs
    jr.method(fn() {
            jr.try_catch(fn() {
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            case jr.truth(jr.call(jr.call_static("ChangedGameFeatureListener", "getInstance_0", []), "isChanged_0", [])) {
                True -&gt; {
                jr.call_super("CombatGameCanvas", this, "initConfigurable_1", [l_abe_client_information])
                jr.call_static("AllBinaryVibration", "init_0", [])
                jr.call_super("CombatGameCanvas", this, "initConfigurablePortion_1", [jr.get_field(this, "portion")])
                jr.call(jr.call_static("ChangedGameFeatureListener", "getInstance_0", []), "setChanged_1", [jr.JBool(False)])
                case jr.truth(jr.not(jr.call_inherited(this, "GDGameTitleCanvas", "isRunning_0", []))) {
                    True -&gt; {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            }
                False -&gt; {
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.JInt(4), jr.JStr("Skipping Configurable")])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "commonStrings"), "EXCEPTION"), this, jr.JStr("initConfigurable"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m29__threadinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            let l_portion = jr.as_i(jr.JInt(60))
            jr.call_super("CombatGameCanvas", this, "initApp_1", [jr.get_field(this, "abeClientInformation")])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGameTitleCanvas", "isRunning_0", []))) {
                True -&gt; {
                jr.ret(jr.JNull)
                Nil
            }
                False -&gt; Nil
            }
            case jr.truth(jr.not(jr.call_inherited(this, "GDGameTitleCanvas", "isInitialized_0", []))) {
                True -&gt; {
                case jr.truth(jr.not(jr.call_inherited(this, "GDGameTitleCanvas", "isRunning_0", []))) {
                    True -&gt; {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -&gt; Nil
                }
                let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Main Processors")])
                jr.call_inherited(this, "GDGameTitleCanvas", "setWait_1", [jr.get_field(this, "WAIT")])
                jr.call_inherited(this, "GDGameTitleCanvas", "loadState_0", [])
                let l_list = jr.new("BasicArrayListD", [])
                let l_features = jr.call_static("Features", "getInstance_0", [])
                let l_game_feature_factory = jr.call_static("GameFeatureFactory", "getInstance_0", [])
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "ARTIFICIAL_INTELLEGENCE_PROCESSOR")])) {
                    True -&gt; {
                    jr.call(l_list, "add_1", [jr.new("OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer", [])])
                    Nil
                }
                    False -&gt; Nil
                }
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "GAME_INPUT_LAYER_PROCESSOR")])) {
                    True -&gt; {
                    jr.call(l_list, "add_1", [jr.new("OptimizedGameInputLayerProcessorForCollidableLayer", [])])
                    Nil
                }
                    False -&gt; Nil
                }
                case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_game_feature_factory, "TICKABLE_LAYER_PROCESSOR")])) {
                    True -&gt; {
                    jr.call(l_list, "add_1", [jr.new("OptimizedTickableLayerProcessor", [])])
                    Nil
                }
                    False -&gt; Nil
                }
                jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), "setLayerProcessorList_1", [l_list])
                jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Initializing Game")])
                Nil
            }
                False -&gt; Nil
            }
            jr.call_inherited(this, "GDGameTitleCanvas", "addPlayerGameInput_1", [jr.call(jr.get_field(this, "gdGameInputProcessor"), "getPlayerGameInput_0", [])])
            jr.call(this, "buildGame_1", [jr.JBool(False)])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "commonStrings"), "EXCEPTION"), this, jr.JStr("_init"), l_e])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m30__buildgame(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_is_progress] = jargs
    jr.method(fn() {
            jr.set_field(this, "specialAnimation", jr.call_static("GD1SpecialAnimation", "getInstance_2", [this, jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager")]))
            jr.call(this, "setPlayingGameState_0", [])
            jr.call_inherited(this, "GDGameTitleCanvas", "loadResources_1", [jr.call(jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), "getGameInfo_0", []), "getCurrentLevel_0", [])])
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            let l_portion = jr.cell(jr.as_i(jr.JInt(30)))
            case jr.truth(case jr.truth(l_is_progress) { True -&gt; jr.call_inherited(this, "GDGameTitleCanvas", "isMainCanvas_0", []) False -&gt; jr.JBool(False) }) {
            True -&gt; {
            jr.call(l_progress_canvas, "start_0", [])
            jr.call(jr.call_inherited(this, "GDGameTitleCanvas", "getCustomCommandListener_0", []), "commandAction_2", [jr.get_field(jr.call_static("MyCommandsFactory", "getInstance_0", []), "SET_DISPLAYABLE"), l_progress_canvas])
            jr.set(l_portion, jr.as_i(jr.JInt(4)))
            Nil
        }
            False -&gt; Nil
        }
            jr.call(jr.call_static("PrimaryPlayerQueueFactory", "getInstance_0", []), "clear_0", [])
            jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "clear_0", [])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGameTitleCanvas", "isRunning_0", []))) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Building Game Level")])
            let l_layer_manager = jr.call_inherited(this, "GDGameTitleCanvas", "getLayerManager_0", [])
            jr.call(jr.new("GDGameTitleLevelBuilder", [l_layer_manager]), "build_0", [])
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Set Background")])
            case jr.truth(jr.not(jr.call_inherited(this, "GDGameTitleCanvas", "isRunning_0", []))) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.call(l_progress_canvas, "addNormalPortion_2", [jr.get_field(this, "portion"), jr.JStr("Ending Custom Build")])
            case jr.truth(jr.ne(jr.call(jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), "getGameInfo_0", []), "getGameType_0", []), jr.get_field(jr.call_static("GameTypeFactory", "getInstance_0", []), "BOT"))) {
            True -&gt; {
            Nil
        }
            False -&gt; Nil
        }
            jr.call_super("CombatGameCanvas", this, "buildGame_1", [jr.get_field(this, "portion")])
            jr.call(jr.call_inherited(this, "GDGameTitleCanvas", "getStartIntermissionInterface_0", []), "setEnabled_1", [jr.JBool(True)])
            jr.call(jr.call_inherited(this, "GDGameTitleCanvas", "getEndLevelIntermissionInterface_0", []), "setEnabled_1", [jr.JBool(False)])
            jr.call(this, "setGameState_1", [jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "gameStateFactory"), "PLAYING_GAME_STATE")])
        jr.JNull
    })
}

fn c1_m31__setgamestate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_state] = jargs
        jr.call_super("CombatGameCanvas", this, "setGameState_1", [l_game_state])
        let l_intermission_factory = jr.call_static("IntermissionFactory", "getInstance_0", [])
        case jr.truth(jr.eq(jr.call_inherited(this, "GDGameTitleCanvas", "getGameState_0", []), jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "gameStateFactory"), "PLAYING_GAME_STATE"))) {
            True -&gt; {
            jr.call_inherited(this, "GDGameTitleCanvas", "setMainStateProcessor_1", [jr.call_inherited(this, "GDGameTitleCanvas", "getProcessGameProcessor_0", [])])
            Nil
        }
            False -&gt; case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.call_inherited(this, "GDGameTitleCanvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "WAIT_LEVEL_INTERMISSION_GAME_STATE"))) { True -&gt; jr.JBool(True) False -&gt; jr.eq(jr.call_inherited(this, "GDGameTitleCanvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")) }) { True -&gt; jr.JBool(True) False -&gt; jr.eq(jr.call_inherited(this, "GDGameTitleCanvas", "getGameState_0", []), jr.get_field(l_intermission_factory, "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")) }) {
            True -&gt; {
            Nil
        }
            False -&gt; {
            jr.call_inherited(this, "GDGameTitleCanvas", "setMainStateProcessor_1", [jr.call_inherited(this, "GDGameTitleCanvas", "getProcessGameProcessor_0", [])])
            Nil
        }
        }
        }
    jr.JNull
}

fn c1_m35__draw(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_graphics] = jargs
        jr.call_inherited(this, "GDGameTitleCanvas", "clear_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "basicSetColorUtil"), "setBasicColorP_2", [l_graphics, jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "tileLayerPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), "paint_3", [l_graphics, jr.JInt(0), jr.JInt(0)])
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "nonBotPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameSpecificPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "touchPaintable"), "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "screenCapture"), "saveFrame_0", [])
        jr.call(jr.call_inherited(this, "GDGameTitleCanvas", "getTouchPaintableP_0", []), "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m41__processgame(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.call(jr.get_field(this, "playerTimeDelayHelper"), "isTimeTNT_0", [])) {
            True -&gt; {
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(this, "soundGameFeature")])) {
                True -&gt; {
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }
            False -&gt; Nil
        }
        jr.call_super("CombatGameCanvas", this, "processGame_0", [])
        jr.call(jr.get_field(this, "gamePerformanceInitUpdatePaintable"), "update_0", [])
    jr.JNull
}

fn c1_m42__processplayinggame(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(jr.get_field(this, "gdNodeStatsFactory"), "reset_0", [])
        jr.call(jr.get_field(this, "musicManager"), "process_0", [])
        jr.call(jr.get_field(this, "gdGameInputProcessor"), "process_2", [jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), jr.get_field(this, "specialAnimation")])
        jr.call_super("CombatGameCanvas", this, "processPlayingGame_0", [])
        jr.call(jr.get_field(this, "specialAnimation"), "process_0", [])
        jr.call(jr.get_field(this, "gdNodeStatsFactory"), "log_2", [jr.get_field(this, "stringBuilder"), this])
    jr.JNull
}

fn c1_m43__nextsong(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_next_song_sound, l_left_volume, l_right_volume] = jargs
    let l_left_volume = jr.as_i(l_left_volume)
    let l_right_volume = jr.as_i(l_right_volume)
        jr.call(jr.get_field(this, "musicManager"), "nextSong_3", [l_next_song_sound, l_left_volume, l_right_volume])
    jr.JNull
}

fn c1_m44__endgamethread(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_super("CombatGameCanvas", this, "endGameThread_0", [])
        jr.call(jr.get_field(this, "musicManager"), "stop_0", [])
    jr.JNull
}

fn c1_m45__addcommands(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_gd_game_command_factory = jr.call_static("GDGameCommandFactory", "getInstance_0", [])
        let l_game_commands_factory = jr.call_static("GameCommandsFactory", "getInstance_0", [])
        let l_my_commands_factory = jr.call_static("MyCommandsFactory", "getInstance_0", [])
        case jr.truth(jr.ne(jr.call_static("DebugFactory", "getInstance_0", []), jr.call_static("NoDebug", "getInstance_0", []))) {
            True -&gt; {
            jr.call_inherited(this, "GDGameTitleCanvas", "addCommand_1", [jr.get_field(l_game_commands_factory, "START_TRACE")])
            Nil
        }
            False -&gt; Nil
        }
        jr.call_inherited(this, "GDGameTitleCanvas", "addCommand_1", [jr.get_field(l_game_commands_factory, "RESTART_COMMAND")])
        jr.call_inherited(this, "GDGameTitleCanvas", "addCommand_1", [jr.get_field(l_my_commands_factory, "PAUSE_COMMAND")])
        jr.call_inherited(this, "GDGameTitleCanvas", "addCommand_1", [jr.get_field(l_game_commands_factory, "QUIT_COMMAND")])
    jr.JNull
}

fn c1_m46__handlerawkey(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_key_code, l_device_id, l_repeated] = jargs
    let l_key_code = jr.as_i(l_key_code)
    let l_device_id = jr.as_i(l_device_id)
    jr.JNull
}

fn c1_m47__addkeyinputlistener(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_player_game_input] = jargs
        jr.call_super("CombatGameCanvas", this, "addKeyInputListener_1", [l_player_game_input])
        jr.call(jr.call(jr.get_field(this, "downKeyEventHandler"), "getInstanceForPlayer_1", [jr.call(l_player_game_input, "getPlayerInputId_0", [])]), "addListenerSingleThreaded_1", [l_player_game_input])
        jr.call(jr.call(jr.get_field(this, "upKeyEventHandler"), "getInstanceForPlayer_1", [jr.call(l_player_game_input, "getPlayerInputId_0", [])]), "addListenerSingleThreaded_1", [l_player_game_input])
    jr.JNull
}

fn c1_m48__removekeyinputlistener(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_player_game_input] = jargs
        jr.call_super("CombatGameCanvas", this, "removeKeyInputListener_1", [l_player_game_input])
        jr.call(jr.get_field(this, "downKeyEventHandler"), "removeListener_1", [l_player_game_input])
        jr.call(jr.get_field(this, "upKeyEventHandler"), "removeListener_1", [l_player_game_input])
    jr.JNull
}

fn c1_m49__setrunning(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_running] = jargs
        jr.call_super("CombatGameCanvas", this, "setRunning_1", [l_running])
        jr.try_catch(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) { True -&gt; jr.JBool(True) False -&gt; jr.call_static("J2MEUtil", "isHTML_0", []) }) { True -&gt; jr.not(l_running) False -&gt; jr.JBool(False) }) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                True -&gt; {
                let l_current_displayable_factory = jr.call_static("CurrentDisplayableFactory", "getInstance_0", [])
                jr.call(l_current_displayable_factory, "clearRunnable_0", [])
                jr.call(this, "end_0", [])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "commonStrings"), "EXCEPTION"), this, jr.get_inherited(this, "GDGameTitleCanvas", "SET_RUNNING"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m50__end2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m51__end(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.try_catch(fn() {
            jr.call_super("CombatGameCanvas", this, "end_0", [])
            jr.call(jr.get_field(this, "musicManager"), "stop_0", [])
            jr.call_inherited(this, "GDGameTitleCanvas", "cleanupManager_0", [])
            jr.call(jr.get_field(this, "specialAnimation"), "reset_0", [])
            jr.call(jr.call_static("GDGameGlobals", "getInstance_0", []), "reset_0", [])
            jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "commonStrings"), "END")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GDGameTitleCanvas", "commonStrings"), "END"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit18(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_abe_client_information, l_command_listener, l_all_binary_game_layer_manager] = jargs
        jr.super_init("CombatGameCanvas", this, [l_command_listener, l_all_binary_game_layer_manager, jr.call_static("NoHighScoresFactory", "getInstance_0", []), jr.new("GDGameStaticInitializerFactory", []), jr.JBool(False)])
        c1_jfields(this)
        jr.call(jr.get_field(this, "imageCache"), "initProgress_0", [])
        let l_resource_string_array = jr.get_field(jr.get_field(this, "gdResources"), "resourceStringArray")
        jr.set_field(jr.get_field(this, "gdResources"), "currentLayoutRequiredTotal", jr.as_i(jr.alen(l_resource_string_array)))
        jr.set_field(this, "abeClientInformation", l_abe_client_information)
        jr.set_field(this, "musicManager", jr.call_static("MusicManagerFactory", "createMusicManager_1", [jr.get_field(jr.call_static("GD1GameMusicFactory", "getInstance_0", []), "soundList")]))
        jr.call_inherited(this, "GDGameTitleCanvas", "cleanupGame_0", [])
        jr.call(jr.call_static("LayerManagerEventHandler", "getInstance_0", []), "addListener_1", [jr.call_static("GroupLayerManagerListener", "getInstance_0", [])])
        let l_background_basic_color = jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(209), jr.JInt(209), jr.JInt(209)])])
        let l_foreground_basic_color = jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.sub(jr.JInt(255), jr.get_field(l_background_basic_color, "red")), jr.sub(jr.JInt(255), jr.get_field(l_background_basic_color, "green")), jr.sub(jr.JInt(255), jr.get_field(l_background_basic_color, "blue"))])])
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), "setBackgroundBasicColor_1", [l_background_basic_color])
        jr.call(jr.get_inherited(this, "GDGameTitleCanvas", "gameLayerManager"), "setForegroundBasicColor_1", [l_foreground_basic_color])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGameTitleCanvas",
        "org.allbinary.game.canvas.GDGameTitleCanvas",
        "CombatGameCanvas",
        [],
        False,
        [#("basicColorUtil", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("imageCache", jr.JNull), #("GD_LAYOUT_COLOR", jr.JNull), #("WAIT", jr.JInt(0)), #("portion", jr.JInt(0)), #("gdResources", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("stringBuilder", jr.JNull), #("specialAnimation", jr.JNull), #("tileLayerPaintable", jr.JNull), #("gdGameInputProcessor", jr.JNull), #("downKeyEventHandler", jr.JNull), #("upKeyEventHandler", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("musicManager", jr.JNull), #("abeClientInformation", jr.JNull), #("initGameProcessor", jr.JNull), #("gamePerformanceInitUpdatePaintable", jr.JNull), #("gyroOrientationSensor", jr.JNull), #("accelerometerOrientationSensor", jr.JNull), #("playerTimeDelayHelper", jr.JNull), #("primaryPlayerQueue_pGDGameTitleCanvas", jr.JNull), #("secondaryPlayerQueue_pGDGameTitleCanvas", jr.JNull), #("features", jr.JNull), #("soundGameFeature", jr.JNull)],
        [],
        [
            jr.Method("getInGameMenuBehavior_0", [], False, c1_m19__getingamemenubehavior), 
            jr.Method("setProcessGameProcessorInit_0", [], False, c1_m21__setprocessgameprocessorinit), 
            jr.Method("setPlayingGameState_0", [], False, c1_m22__setplayinggamestate), 
            jr.Method("open_0", [], False, c1_m23__open), 
            jr.Method("close_0", [], False, c1_m24__close), 
            jr.Method("initSpecialPaint_0", [], False, c1_m25__initspecialpaint), 
            jr.Method("mediaInit_0", [], False, c1_m26__mediainit), 
            jr.Method("updateTouch_0", [], False, c1_m27__updatetouch), 
            jr.Method("initConfigurable_1", ["AbeClientInformationInterface"], False, c1_m28__initconfigurable), 
            jr.Method("threadInit_0", [], False, c1_m29__threadinit), 
            jr.Method("buildGame_1", ["boolean"], False, c1_m30__buildgame), 
            jr.Method("setGameState_1", ["GameState"], False, c1_m31__setgamestate), 
            jr.Method("draw_1", ["Graphics"], False, c1_m35__draw), 
            jr.Method("processGame_0", [], False, c1_m41__processgame), 
            jr.Method("processPlayingGame_0", [], False, c1_m42__processplayinggame), 
            jr.Method("nextSong_3", ["Sound", "int", "int"], False, c1_m43__nextsong), 
            jr.Method("endGameThread_0", [], False, c1_m44__endgamethread), 
            jr.Method("addCommands_0", [], False, c1_m45__addcommands), 
            jr.Method("handleRawKey_3", ["int", "int", "boolean"], False, c1_m46__handlerawkey), 
            jr.Method("addKeyInputListener_1", ["PlayerGameInput"], False, c1_m47__addkeyinputlistener), 
            jr.Method("removeKeyInputListener_1", ["PlayerGameInput"], False, c1_m48__removekeyinputlistener), 
            jr.Method("setRunning_1", ["boolean"], False, c1_m49__setrunning), 
            jr.Method("end2_0", [], False, c1_m50__end2), 
            jr.Method("end_0", [], False, c1_m51__end), 
            jr.Method("jinit_3", ["AbeClientInformationInterface", "CommandListener", "AllBinaryGameLayerManager"], False, c1_jinit18)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGameTitleCanvas$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "specialAnimation", jr.call_static("GD1SpecialAnimation", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m2__paint(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_graphics] = jargs
                jr.call(jr.get_field(this, "specialAnimation"), "paintXY_3", [l_graphics, jr.JInt(0), jr.JInt(0)])
    jr.JNull
}

fn c2_m3__paintthreed(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_graphics] = jargs
                jr.call(jr.get_field(this, "specialAnimation"), "paintThreedXYZ_4", [l_graphics, jr.JInt(0), jr.JInt(0), jr.JInt(0)])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Paintable", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GDGameTitleCanvas$1",
        "org.allbinary.game.canvas.GDGameTitleCanvas$1",
        "Paintable",
        [],
        False,
        [#("jouter", jr.JNull), #("specialAnimation", jr.JNull)],
        [],
        [
            jr.Method("paint_1", ["Graphics"], False, c2_m2__paint), 
            jr.Method("paintThreed_1", ["Graphics"], False, c2_m3__paintthreed), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
