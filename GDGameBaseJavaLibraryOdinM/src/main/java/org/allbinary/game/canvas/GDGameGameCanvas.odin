/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.CommandListener
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.NullCommandListener
// jimport org.allbinary.game.init.GDGameStaticInitializerFactory
// jimport org.allbinary.game.state.GameStateFactory
// jimport org.allbinary.input.accelerometer.AccelerometerSensorFactory
// jimport org.allbinary.input.gyro.AllBinaryOrientationSensor
// jimport org.allbinary.input.gyro.GyroSensorFactory
// jimport org.allbinary.media.audio.GDGameSoundsFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
// jimport org.allbinary.game.GameInfo
// jimport org.allbinary.game.GameTypeFactory
// jimport org.allbinary.game.IntermissionFactory
// jimport org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
// jimport org.allbinary.game.combat.canvas.CombatGameCanvas
// jimport org.allbinary.game.configuration.GameSpeed
// jimport org.allbinary.game.configuration.event.ChangedGameFeatureListener
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GameFeature
// jimport org.allbinary.game.configuration.feature.GameFeatureFactory
// jimport org.allbinary.game.configuration.feature.TouchFeatureFactory
// jimport org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// jimport org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
// jimport org.allbinary.game.displayable.canvas.StartIntermissionPaintable
// jimport org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.PlayerGameInputGameLayer
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.score.BasicHighScoresFactory
// jimport org.allbinary.game.state.GameState
// jimport org.allbinary.game.tick.OptimizedTickableLayerProcessor
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.command.MyCommandsFactory
// jimport org.allbinary.input.motion.button.BaseTouchInput
// jimport org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder
// jimport org.allbinary.input.motion.button.GDGameTouchButtonsBuilder
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.media.AllBinaryVibration
// jimport org.allbinary.media.audio.AllBinaryMediaManager
// jimport org.allbinary.media.audio.PlayerQueue
// jimport org.allbinary.media.audio.PrimaryPlayerQueueFactory
// jimport org.allbinary.media.audio.SecondaryPlayerQueueFactory
// jimport org.allbinary.time.TimeDelayHelper

// jclass GDGameGameCanvas extends AllBinaryGameCanvas
// jfield GDGameGameCanvas WAIT portion abeClientInformation gamePerformanceInitUpdatePaintable gyroOrientationSensor accelerometerOrientationSensor playerTimeDelayHelper primaryPlayerQueue secondaryPlayerQueue features soundGameFeature
GDGameGameCanvas__sinit: i64 = 0;
GDGameGameCanvas__clinit :: proc() -> i64 {
    if GDGameGameCanvas__sinit != 0 { return 0; }
    GDGameGameCanvas__sinit = 1;
    AllBinaryGameCanvas__clinit();
    return 0;
}
GDGameGameCanvas__initFields :: proc(this: i64) -> i64 {
    GDGameGameCanvas__uset_WAIT(this, jm_getDelay_0(GameSpeed__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_portion(this, 4);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_gamePerformanceInitUpdatePaintable(this, GamePerformanceInitUpdatePaintable__new_0());
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_gyroOrientationSensor(this, GyroSensorFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_accelerometerOrientationSensor(this, AccelerometerSensorFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_playerTimeDelayHelper(this, TimeDelayHelper__new_1(2000));
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_primaryPlayerQueue(this, PrimaryPlayerQueueFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_secondaryPlayerQueue(this, SecondaryPlayerQueueFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_features(this, Features__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_soundGameFeature(this, jgetf_SOUND(GameFeatureFactory__s_getInstance_0()));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameGameCanvas__init_3 :: proc(this: i64, p_abeClientInformation: i64, p_commandListener: i64, p_allBinaryGameLayerManager: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_commandListener: i64 = p_commandListener;
    l_allBinaryGameLayerManager: i64 = p_allBinaryGameLayerManager;
        AllBinaryGameCanvas__init_5(this, l_commandListener, l_allBinaryGameLayerManager, BasicHighScoresFactory__new_2(l_abeClientInformation, GDGameSoftwareInfo__s_getInstance_0()), GDGameStaticInitializerFactory__new_0(), 0);
        if jexc != 0 { return 0; }
        GDGameGameCanvas__initFields(this);
        GDGameGameCanvas__uset_abeClientInformation(this, l_abeClientInformation);
    return 0;
}
GDGameGameCanvas__new_3 :: proc(p_abeClientInformation: i64, p_commandListener: i64, p_allBinaryGameLayerManager: i64) -> i64 {
    GDGameGameCanvas__clinit();
    this := jnew(jcid_GDGameGameCanvas, jsize_GDGameGameCanvas);
    GDGameGameCanvas__init_3(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager);
    if jexc != 0 { return 0; }
    return this;
}
GDGameGameCanvas__m_initSpecialPaint_0 :: proc(this: i64) -> i64 {
        AllBinaryGameCanvas__m_initSpecialPaint_0(this);
        if jexc != 0 { return 0; }
        // local class GDStartIntermissionPaintable
        jm_setStartIntermissionPaintable_1(this, GDStartIntermissionPaintable__new_1(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGameCanvas__m_mediaInit_0 :: proc(this: i64) -> i64 {
        jm_putF_3(GDGameGameCanvas__uget_logUtil(this), jgetf_START(GDGameGameCanvas__uget_commonStrings(this)), this, jr_str("mediaInit"));
        if jexc != 0 { return 0; }
        AllBinaryMediaManager__s_init_1(GDGameSoundsFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGameCanvas__m_updateTouch_0 :: proc(this: i64) -> i64 {
        l_gameInfo: i64 = jm_getGameInfo_0(GDGameGameCanvas__uget_gameLayerManager(this));
        if jexc != 0 { return 0; }
        if jt(jb(jm_getGameType_0(l_gameInfo) != jgetf_BOT(GameTypeFactory__s_getInstance_0()))) {
            l_nextTouchInputFactory: i64 = GDGameTouchButtonsBuilder__s_getInstance_1(jm_getSensorGameUpdateProcessor_0(this));
            if jexc != 0 { return 0; }
            if jt(jm_isFeature_1(Features__s_getInstance_0(), jgetf_AUTO_HIDE_SHOW_SCREEN_BUTTONS(TouchFeatureFactory__s_getInstance_0()))) {
                if jt(jb(jlsub(jm_getCurrentLevel_0(l_gameInfo), jm_getStartLevel_0(this)) >= 1)) {
                    l_nextTouchInputFactory = GDGameNeededTouchButtonsBuilder__s_getInstance_1(jm_getSensorGameUpdateProcessor_0(this));
                    if jexc != 0 { return 0; }
                }
            }
            jm_updateCurrentTouchInputFactory_1(this, l_nextTouchInputFactory);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGameGameCanvas__m_initConfigurable_1 :: proc(this: i64, p_abeClientInformation: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
        for {
            l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
            if jexc != 0 { break; }
            if jt(jm_isChanged_0(ChangedGameFeatureListener__s_getInstance_0())) {
                AllBinaryGameCanvas__m_initConfigurable_1(this, l_abeClientInformation);
                if jexc != 0 { break; }
                jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Group Manager"));
                if jexc != 0 { break; }
                jm_init_1(GroupLayerManagerListener__s_getInstance_0(), 3);
                if jexc != 0 { break; }
                AllBinaryVibration__s_init_0();
                if jexc != 0 { break; }
                jm_setChanged_1(ChangedGameFeatureListener__s_getInstance_0(), 0);
                if jexc != 0 { break; }
                if jt(jnot(jm_isRunning_0(this))) {
                    { return 0; }
                }
            } else {
                jm_addNormalPortion_2(l_progressCanvas, 4, jr_str("Skipping Configurable"));
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameGameCanvas__uget_logUtil(this), jgetf_EXCEPTION(GDGameGameCanvas__uget_commonStrings(this)), this, jr_str("initConfigurable"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGameCanvas__m_threadInit_0 :: proc(this: i64) -> i64 {
        for {
            l_portion: i64 = 60;
            AllBinaryGameCanvas__m_initApp_1(this, GDGameGameCanvas__uget_abeClientInformation(this));
            if jexc != 0 { break; }
            if jt(jnot(jm_isRunning_0(this))) {
                { return 0; }
            }
            if jt(jnot(jm_isInitialized_0(this))) {
                if jt(jnot(jm_isRunning_0(this))) {
                    { return 0; }
                }
                l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
                if jexc != 0 { break; }
                jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Main Processors"));
                if jexc != 0 { break; }
                jm_setWait_1(this, GDGameGameCanvas__uget_WAIT(this));
                if jexc != 0 { break; }
                jm_loadState_0(this);
                if jexc != 0 { break; }
                l_list: i64 = BasicArrayListD__new_0();
                if jexc != 0 { break; }
                l_features: i64 = Features__s_getInstance_0();
                if jexc != 0 { break; }
                l_gameFeatureFactory: i64 = GameFeatureFactory__s_getInstance_0();
                if jexc != 0 { break; }
                if jt(jm_isFeature_1(l_features, jgetf_ARTIFICIAL_INTELLEGENCE_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer__new_0());
                    if jexc != 0 { break; }
                }
                if jt(jm_isFeature_1(l_features, jgetf_GAME_INPUT_LAYER_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedGameInputLayerProcessorForCollidableLayer__new_0());
                    if jexc != 0 { break; }
                }
                if jt(jm_isFeature_1(l_features, jgetf_COLLIDABLE_INTERFACE_LAYER_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer__new_0());
                    if jexc != 0 { break; }
                }
                if jt(jm_isFeature_1(l_features, jgetf_TICKABLE_LAYER_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedTickableLayerProcessor__new_0());
                    if jexc != 0 { break; }
                }
                jm_setLayerProcessorList_1(GDGameGameCanvas__uget_gameLayerManager(this), l_list);
                if jexc != 0 { break; }
                jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Initializing Game"));
                if jexc != 0 { break; }
            }
            jm_buildGameInit_1(this, 0);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameGameCanvas__uget_logUtil(this), jgetf_EXCEPTION(GDGameGameCanvas__uget_commonStrings(this)), this, jr_str("_init"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGameCanvas__m_buildGameInit_1 :: proc(this: i64, p_isProgress: i64) -> i64 {
    l_isProgress: i64 = p_isProgress;
        jm_loadResources_1(this, jm_getCurrentLevel_0(jm_getGameInfo_0(GDGameGameCanvas__uget_gameLayerManager(this))));
        if jexc != 0 { return 0; }
        l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_portion: i64 = 30;
        if jt(jb(jt(l_isProgress) && jt(jm_isMainCanvas_0(this)))) {
            jm_start_0(l_progressCanvas);
            if jexc != 0 { return 0; }
            jm_commandAction_2(jm_getCustomCommandListener_0(this), jgetf_SET_DISPLAYABLE(MyCommandsFactory__s_getInstance_0()), l_progressCanvas);
            if jexc != 0 { return 0; }
            l_portion = 4;
        }
        jm_clear_0(PrimaryPlayerQueueFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_clear_0(SecondaryPlayerQueueFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_cleanup_0(GDGameGameCanvas__uget_gameLayerManager(this));
        if jexc != 0 { return 0; }
        if jt(jnot(jm_isRunning_0(this))) {
            { return 0; }
        }
        jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Building Game Level"));
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Set Background"));
        if jexc != 0 { return 0; }
        if jt(jnot(jm_isRunning_0(this))) {
            { return 0; }
        }
        jm_append_1(GDGameGameCanvas__uget_gameLayerManager(this), PlayerGameInputGameLayer__new_1(0));
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Ending Custom Build"));
        if jexc != 0 { return 0; }
        if jt(jb(jm_getGameType_0(jm_getGameInfo_0(GDGameGameCanvas__uget_gameLayerManager(this))) != jgetf_BOT(GameTypeFactory__s_getInstance_0()))) {
        }
        AllBinaryGameCanvas__m_buildGame_1(this, GDGameGameCanvas__uget_portion(this));
        if jexc != 0 { return 0; }
        jm_setEnabled_1(jm_getStartIntermissionInterface_0(this), 1);
        if jexc != 0 { return 0; }
        jm_setEnabled_1(jm_getEndLevelIntermissionInterface_0(this), 0);
        if jexc != 0 { return 0; }
        jm_setGameState_1(this, jgetf_PLAYING_GAME_STATE(GDGameGameCanvas__uget_gameStateFactory(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGameCanvas__m_setGameState_1 :: proc(this: i64, p_gameState: i64) -> i64 {
    l_gameState: i64 = p_gameState;
        AllBinaryGameCanvas__m_setGameState_1(this, l_gameState);
        if jexc != 0 { return 0; }
        l_intermissionFactory: i64 = IntermissionFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jm_getGameState_0(this) == jgetf_PLAYING_GAME_STATE(GDGameGameCanvas__uget_gameStateFactory(this)))) {
            jm_setMainStateProcessor_1(this, jm_getProcessGameProcessor_0(this));
            if jexc != 0 { return 0; }
        } else if jt(jb(jt(jb(jt(jb(jm_getGameState_0(this) == jgetf_WAIT_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))) || jt(jb(jm_getGameState_0(this) == jgetf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))))) || jt(jb(jm_getGameState_0(this) == jgetf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))))) {
        } else {
            jm_setMainStateProcessor_1(this, jm_getProcessGameProcessor_0(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGameGameCanvas__m_draw_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
        jm_clear_1(this, l_graphics);
        if jexc != 0 { return 0; }
        jm_setBasicColorP_2(GDGameGameCanvas__uget_basicSetColorUtil(this), l_graphics, jm_getForegroundBasicColor_0(GDGameGameCanvas__uget_gameLayerManager(this)));
        if jexc != 0 { return 0; }
        jm_paint_3(GDGameGameCanvas__uget_gameLayerManager(this), l_graphics, 0, 0);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGameGameCanvas__uget_nonBotPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGameGameCanvas__uget_gameSpecificPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGameGameCanvas__uget_gamePerformanceInitUpdatePaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGameGameCanvas__uget_touchPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_saveFrame_0(GDGameGameCanvas__uget_screenCapture(this));
        if jexc != 0 { return 0; }
        l_halfHeight: i64 = jm_getLastHalfHeight_0(GameTickDisplayInfoSingleton__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_drawString_4(l_graphics, jm_toString_0(GDGameGameCanvas__uget_gyroOrientationSensor(this)), 0, ji(ji(l_halfHeight + 30) + 60), 0);
        if jexc != 0 { return 0; }
        jm_drawString_4(l_graphics, jm_toString_0(GDGameGameCanvas__uget_accelerometerOrientationSensor(this)), 0, ji(ji(l_halfHeight + 30) + 75), 0);
        if jexc != 0 { return 0; }
        jm_paint_1(jm_getTouchPaintableP_0(this), l_graphics);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGameCanvas__m_processGame_0 :: proc(this: i64) -> i64 {
        if jt(jm_isTimeTNT_0(GDGameGameCanvas__uget_playerTimeDelayHelper(this))) {
            if jt(jm_isFeature_1(GDGameGameCanvas__uget_features(this), GDGameGameCanvas__uget_soundGameFeature(this))) {
            }
        }
        AllBinaryGameCanvas__m_processGame_0(this);
        if jexc != 0 { return 0; }
        jm_update_0(GDGameGameCanvas__uget_gamePerformanceInitUpdatePaintable(this));
        if jexc != 0 { return 0; }
    return 0;
}

// jclass GDStartIntermissionPaintable extends StartIntermissionPaintable
// jouter GDStartIntermissionPaintable GDGameGameCanvas
GDStartIntermissionPaintable__sinit: i64 = 0;
GDStartIntermissionPaintable__clinit :: proc() -> i64 {
    if GDStartIntermissionPaintable__sinit != 0 { return 0; }
    GDStartIntermissionPaintable__sinit = 1;
    StartIntermissionPaintable__clinit();
    return 0;
}
GDStartIntermissionPaintable__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDStartIntermissionPaintable__init_1 :: proc(this: i64, p_combatGameCanvas: i64) -> i64 {
    l_combatGameCanvas: i64 = p_combatGameCanvas;
                StartIntermissionPaintable__init_4(this, l_combatGameCanvas, jr_arrayOf([]i64{jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())}), jgetf_RED(BasicColorFactory__s_getInstance_0()), Font__s_getDefaultFont_0());
                if jexc != 0 { return 0; }
                GDStartIntermissionPaintable__initFields(this);
                GDStartIntermissionPaintable__uset_lineYOffsetArray(this, jr_arrayOf([]i64{0}));
                if jexc != 0 { return 0; }
    return 0;
}
GDStartIntermissionPaintable__new_1 :: proc(p_combatGameCanvas: i64) -> i64 {
    GDStartIntermissionPaintable__clinit();
    this := jnew(jcid_GDStartIntermissionPaintable, jsize_GDStartIntermissionPaintable);
    GDStartIntermissionPaintable__init_1(this, p_combatGameCanvas);
    if jexc != 0 { return 0; }
    return this;
}

