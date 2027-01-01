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
// jref GDGameGameCanvas abeClientInformation gamePerformanceInitUpdatePaintable gyroOrientationSensor accelerometerOrientationSensor playerTimeDelayHelper primaryPlayerQueue secondaryPlayerQueue features soundGameFeature
GDGameGameCanvas__sinit: i64 = 0;
GDGameGameCanvas__clinit :: proc() -> i64 {
    if GDGameGameCanvas__sinit != 0 { return jr_classInitAgain(GDGameGameCanvas__sinit, "org.allbinary.game.canvas.GDGameGameCanvas"); }
    GDGameGameCanvas__sinit = 1;
    AllBinaryGameCanvas__clinit();
    if jexc != 0 { GDGameGameCanvas__sinit = 2; }
    return 0;
}
GDGameGameCanvas__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
    GDGameGameCanvas__uset_WAIT(this, jm_getDelay_0((jx(GameSpeed__s_getInstance_0()) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_portion(this, 4);
    jr_tpop(jfm);
    GDGameGameCanvas__uset_gamePerformanceInitUpdatePaintable(this, GamePerformanceInitUpdatePaintable__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_gyroOrientationSensor(this, GyroSensorFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_accelerometerOrientationSensor(this, AccelerometerSensorFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_playerTimeDelayHelper(this, TimeDelayHelper__new_1(2000));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_primaryPlayerQueue(this, PrimaryPlayerQueueFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_secondaryPlayerQueue(this, SecondaryPlayerQueueFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_features(this, Features__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameGameCanvas__uset_soundGameFeature(this, jgetf_SOUND(GameFeatureFactory__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameGameCanvas__init_3 :: proc(this: i64, p_abeClientInformation: i64, p_commandListener: i64, p_allBinaryGameLayerManager: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_commandListener: i64 = p_commandListener;
    l_allBinaryGameLayerManager: i64 = p_allBinaryGameLayerManager;
    jfm := jr_enter();
    jbody: {
        AllBinaryGameCanvas__init_5(this, l_commandListener, l_allBinaryGameLayerManager, (jx(BasicHighScoresFactory__new_2(l_abeClientInformation, (jx(GDGameSoftwareInfo__s_getInstance_0()) or_break jbody))) or_break jbody), (jx(GDGameStaticInitializerFactory__new_0()) or_break jbody), 0);
        if jexc != 0 { return 0; }
        GDGameGameCanvas__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
        GDGameGameCanvas__uset_abeClientInformation(this, l_abeClientInformation);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameGameCanvas__new_3 :: proc(p_abeClientInformation: i64, p_commandListener: i64, p_allBinaryGameLayerManager: i64) -> i64 {
    if GDGameGameCanvas__sinit != 1 { GDGameGameCanvas__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameGameCanvas, jsize_GDGameGameCanvas);
    GDGameGameCanvas__init_3(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager);
    if jexc != 0 { return 0; }
    return this;
}
GDGameGameCanvas__m_initSpecialPaint_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        AllBinaryGameCanvas__m_initSpecialPaint_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        // local class GDStartIntermissionPaintable
        jm_setStartIntermissionPaintable_1(this, (jx(GDStartIntermissionPaintable__new_2(this, this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameGameCanvas__m_mediaInit_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_putF_3(GDGameGameCanvas__uget_logUtil(this), (jx(jgetf_START(GDGameGameCanvas__uget_commonStrings(this))) or_break jbody), this, jr_str("mediaInit"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        AllBinaryMediaManager__s_init_1((jx(GDGameSoundsFactory__s_getInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameGameCanvas__m_updateTouch_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_gameInfo: i64 = jr_own(jm_getGameInfo_0(GDGameGameCanvas__uget_gameLayerManager(this))); defer jr_ldrop(&l_gameInfo);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_getGameType_0(l_gameInfo)) or_break jbody) != (jx(jgetf_BOT(GameTypeFactory__s_getInstance_0())) or_break jbody))), jfm) {
            l_nextTouchInputFactory: i64 = jr_own(GDGameTouchButtonsBuilder__s_getInstance_1((jx(jm_getSensorGameUpdateProcessor_0(this)) or_break jbody))); defer jr_ldrop(&l_nextTouchInputFactory);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isFeature_1((jx(Features__s_getInstance_0()) or_break jbody), (jx(jgetf_AUTO_HIDE_SHOW_SCREEN_BUTTONS(TouchFeatureFactory__s_getInstance_0())) or_break jbody))) or_break jbody)), jfm) {
                if jr_tv(jt(jb(ji((jx(jm_getCurrentLevel_0(l_gameInfo)) or_break jbody) - (jx(jm_getStartLevel_0(this)) or_break jbody)) >= 1)), jfm) {
                    jr_lset(&l_nextTouchInputFactory, GDGameNeededTouchButtonsBuilder__s_getInstance_1((jx(jm_getSensorGameUpdateProcessor_0(this)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            jm_updateCurrentTouchInputFactory_1(this, l_nextTouchInputFactory);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGameGameCanvas__m_initConfigurable_1 :: proc(this: i64, p_abeClientInformation: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    jfm := jr_enter();
    jbody: {
        jtry_1: {
            l_progressCanvas: i64 = jr_own(ProgressCanvasFactory__s_getInstance_0()); defer jr_ldrop(&l_progressCanvas);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            if jr_tv(jt((jx(jm_isChanged_0((jx(ChangedGameFeatureListener__s_getInstance_0()) or_break jtry_1))) or_break jtry_1)), jfm) {
                AllBinaryGameCanvas__m_initConfigurable_1(this, l_abeClientInformation);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Group Manager"));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                jm_init_1((jx(GroupLayerManagerListener__s_getInstance_0()) or_break jtry_1), 3);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                AllBinaryVibration__s_init_0();
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                jm_setChanged_1((jx(ChangedGameFeatureListener__s_getInstance_0()) or_break jtry_1), 0);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                if jr_tv(jt(jnot((jx(jm_isRunning_0(this)) or_break jtry_1))), jfm) {
                    { return 0; }
                }
            } else {
                jm_addNormalPortion_2(l_progressCanvas, 4, jr_str("Skipping Configurable"));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
            }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameGameCanvas__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameGameCanvas__uget_commonStrings(this))) or_break jbody), this, jr_str("initConfigurable"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameGameCanvas__m_threadInit_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jtry_3: {
            l_portion: i64 = 60;
            AllBinaryGameCanvas__m_initApp_1(this, GDGameGameCanvas__uget_abeClientInformation(this));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
            if jr_tv(jt(jnot((jx(jm_isRunning_0(this)) or_break jtry_3))), jfm) {
                { return 0; }
            }
            if jr_tv(jt(jnot((jx(jm_isInitialized_0(this)) or_break jtry_3))), jfm) {
                if jr_tv(jt(jnot((jx(jm_isRunning_0(this)) or_break jtry_3))), jfm) {
                    { return 0; }
                }
                l_progressCanvas: i64 = jr_own(ProgressCanvasFactory__s_getInstance_0()); defer jr_ldrop(&l_progressCanvas);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Main Processors"));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                jm_setWait_1(this, GDGameGameCanvas__uget_WAIT(this));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                jm_loadState_0(this);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                l_list: i64 = jr_own(BasicArrayListD__new_0()); defer jr_ldrop(&l_list);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                l_features: i64 = jr_own(Features__s_getInstance_0()); defer jr_ldrop(&l_features);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                l_gameFeatureFactory: i64 = jr_own(GameFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_gameFeatureFactory);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                if jr_tv(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_ARTIFICIAL_INTELLEGENCE_PROCESSOR(l_gameFeatureFactory)) or_break jtry_3))) or_break jtry_3)), jfm) {
                    jm_add_1(l_list, (jx(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer__new_0()) or_break jtry_3));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_3; }
                }
                if jr_tv(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_GAME_INPUT_LAYER_PROCESSOR(l_gameFeatureFactory)) or_break jtry_3))) or_break jtry_3)), jfm) {
                    jm_add_1(l_list, (jx(OptimizedGameInputLayerProcessorForCollidableLayer__new_0()) or_break jtry_3));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_3; }
                }
                if jr_tv(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_COLLIDABLE_INTERFACE_LAYER_PROCESSOR(l_gameFeatureFactory)) or_break jtry_3))) or_break jtry_3)), jfm) {
                    jm_add_1(l_list, (jx(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer__new_0()) or_break jtry_3));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_3; }
                }
                if jr_tv(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_TICKABLE_LAYER_PROCESSOR(l_gameFeatureFactory)) or_break jtry_3))) or_break jtry_3)), jfm) {
                    jm_add_1(l_list, (jx(OptimizedTickableLayerProcessor__new_0()) or_break jtry_3));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_3; }
                }
                jm_setLayerProcessorList_1(GDGameGameCanvas__uget_gameLayerManager(this), l_list);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Initializing Game"));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
            }
            jm_buildGameInit_1(this, 0);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameGameCanvas__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameGameCanvas__uget_commonStrings(this))) or_break jbody), this, jr_str("_init"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameGameCanvas__m_buildGameInit_1 :: proc(this: i64, p_isProgress: i64) -> i64 {
    l_isProgress: i64 = p_isProgress;
    jfm := jr_enter();
    jbody: {
        jm_loadResources_1(this, (jx(jm_getCurrentLevel_0((jx(jm_getGameInfo_0(GDGameGameCanvas__uget_gameLayerManager(this))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_progressCanvas: i64 = jr_own(ProgressCanvasFactory__s_getInstance_0()); defer jr_ldrop(&l_progressCanvas);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_portion: i64 = 30;
        if jr_tv(jt(jb(jt(l_isProgress) && jt((jx(jm_isMainCanvas_0(this)) or_break jbody)))), jfm) {
            jm_start_0(l_progressCanvas);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_commandAction_2((jx(jm_getCustomCommandListener_0(this)) or_break jbody), (jx(jgetf_SET_DISPLAYABLE(MyCommandsFactory__s_getInstance_0())) or_break jbody), l_progressCanvas);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_portion = 4;
            jr_tpop(jfm);
        }
        jm_clear_0((jx(PrimaryPlayerQueueFactory__s_getInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0((jx(SecondaryPlayerQueueFactory__s_getInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_cleanup_0(GDGameGameCanvas__uget_gameLayerManager(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_isRunning_0(this)) or_break jbody))), jfm) {
            { return 0; }
        }
        jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Building Game Level"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Set Background"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_isRunning_0(this)) or_break jbody))), jfm) {
            { return 0; }
        }
        jm_append_1(GDGameGameCanvas__uget_gameLayerManager(this), (jx(PlayerGameInputGameLayer__new_1(0)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(l_progressCanvas, GDGameGameCanvas__uget_portion(this), jr_str("Ending Custom Build"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_getGameType_0((jx(jm_getGameInfo_0(GDGameGameCanvas__uget_gameLayerManager(this))) or_break jbody))) or_break jbody) != (jx(jgetf_BOT(GameTypeFactory__s_getInstance_0())) or_break jbody))), jfm) {
        }
        AllBinaryGameCanvas__m_buildGame_1(this, GDGameGameCanvas__uget_portion(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setEnabled_1((jx(jm_getStartIntermissionInterface_0(this)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setEnabled_1((jx(jm_getEndLevelIntermissionInterface_0(this)) or_break jbody), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setGameState_1(this, (jx(jgetf_PLAYING_GAME_STATE(GDGameGameCanvas__uget_gameStateFactory(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameGameCanvas__m_setGameState_1 :: proc(this: i64, p_gameState: i64) -> i64 {
    l_gameState: i64 = p_gameState;
    jfm := jr_enter();
    jbody: {
        AllBinaryGameCanvas__m_setGameState_1(this, l_gameState);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_intermissionFactory: i64 = jr_own(IntermissionFactory__s_getInstance_0()); defer jr_ldrop(&l_intermissionFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jm_getGameState_0(this) == (jx(jgetf_PLAYING_GAME_STATE(GDGameGameCanvas__uget_gameStateFactory(this))) or_break jbody))), jfm) {
            jm_setMainStateProcessor_1(this, (jx(jm_getProcessGameProcessor_0(this)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt(jb(jt(jb(jm_getGameState_0(this) == (jx(jgetf_WAIT_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory)) or_break jbody))) || jt(jb(jm_getGameState_0(this) == (jx(jgetf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory)) or_break jbody))))) || jt(jb(jm_getGameState_0(this) == (jx(jgetf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory)) or_break jbody))))), jfm) {
        } else {
            jm_setMainStateProcessor_1(this, (jx(jm_getProcessGameProcessor_0(this)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGameGameCanvas__m_draw_Graphics_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
    jbody: {
        jm_clear_1(this, l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setBasicColorP_2(GDGameGameCanvas__uget_basicSetColorUtil(this), l_graphics, (jx(jm_getForegroundBasicColor_0(GDGameGameCanvas__uget_gameLayerManager(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_paint_3(GDGameGameCanvas__uget_gameLayerManager(this), l_graphics, 0, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGameGameCanvas__uget_nonBotPaintable(this), l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGameGameCanvas__uget_gameSpecificPaintable(this), l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGameGameCanvas__uget_gamePerformanceInitUpdatePaintable(this), l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGameGameCanvas__uget_touchPaintable(this), l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_saveFrame_0(GDGameGameCanvas__uget_screenCapture(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_halfHeight: i64 = jm_getLastHalfHeight_0((jx(GameTickDisplayInfoSingleton__s_getInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_drawString_4(l_graphics, (jx(jm_toString_0(GDGameGameCanvas__uget_gyroOrientationSensor(this))) or_break jbody), 0, ji(ji(l_halfHeight + 30) + 60), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_drawString_4(l_graphics, (jx(jm_toString_0(GDGameGameCanvas__uget_accelerometerOrientationSensor(this))) or_break jbody), 0, ji(ji(l_halfHeight + 30) + 75), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_paint_1((jx(jm_getTouchPaintableP_0(this)) or_break jbody), l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameGameCanvas__m_processGame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isTimeTNT_0(GDGameGameCanvas__uget_playerTimeDelayHelper(this))) or_break jbody)), jfm) {
            if jr_tv(jt((jx(jm_isFeature_1(GDGameGameCanvas__uget_features(this), GDGameGameCanvas__uget_soundGameFeature(this))) or_break jbody)), jfm) {
            }
        }
        AllBinaryGameCanvas__m_processGame_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_update_0(GDGameGameCanvas__uget_gamePerformanceInitUpdatePaintable(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass GDStartIntermissionPaintable extends StartIntermissionPaintable
// jfield GDStartIntermissionPaintable jouter
// jref GDStartIntermissionPaintable jouter
// jouter GDStartIntermissionPaintable GDGameGameCanvas
GDStartIntermissionPaintable__sinit: i64 = 0;
GDStartIntermissionPaintable__clinit :: proc() -> i64 {
    if GDStartIntermissionPaintable__sinit != 0 { return jr_classInitAgain(GDStartIntermissionPaintable__sinit, "org.allbinary.game.canvas.GDGameGameCanvas$GDStartIntermissionPaintable"); }
    GDStartIntermissionPaintable__sinit = 1;
    StartIntermissionPaintable__clinit();
    if jexc != 0 { GDStartIntermissionPaintable__sinit = 2; }
    return 0;
}
GDStartIntermissionPaintable__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDStartIntermissionPaintable__init_2 :: proc(this: i64, p_jouter: i64, p_combatGameCanvas: i64) -> i64 {
    GDStartIntermissionPaintable__uset_jouter(this, p_jouter);
    l_combatGameCanvas: i64 = p_combatGameCanvas;
    jfm := jr_enter();
    jbody: {
                StartIntermissionPaintable__init_4(this, l_combatGameCanvas, jr_arrayOfR([]i64{(jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody)}), (jx(jgetf_RED(BasicColorFactory__s_getInstance_0())) or_break jbody), (jx(Font__s_getDefaultFont_0()) or_break jbody));
                if jexc != 0 { return 0; }
                GDStartIntermissionPaintable__initFields(this);
                jr_tpop(jfm);
                GDStartIntermissionPaintable__uset_lineYOffsetArray(this, jr_arrayOf([]i64{0}));
                jr_tpop(jfm);
    }
    return 0;
}
GDStartIntermissionPaintable__new_2 :: proc(p_jouter: i64, p_combatGameCanvas: i64) -> i64 {
    if GDStartIntermissionPaintable__sinit != 1 { GDStartIntermissionPaintable__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDStartIntermissionPaintable, jsize_GDStartIntermissionPaintable);
    GDStartIntermissionPaintable__init_2(this, p_jouter, p_combatGameCanvas);
    if jexc != 0 { return 0; }
    return this;
}

