;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDGameGameCanvas)

(JR/register 'GDGameGameCanvas 'AllBinaryGameCanvas '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :WAIT 0)
  (JR/fdefault this :portion 0)
  (JR/fdefault this :abeClientInformation nil)
  (JR/fdefault this :gamePerformanceInitUpdatePaintable nil)
  (JR/fdefault this :gyroOrientationSensor nil)
  (JR/fdefault this :accelerometerOrientationSensor nil)
  (JR/fdefault this :playerTimeDelayHelper nil)
  (JR/fdefault this :primaryPlayerQueue nil)
  (JR/fdefault this :secondaryPlayerQueue nil)
  (JR/fdefault this :features nil)
  (JR/fdefault this :soundGameFeature nil)
    (JR/fset this :WAIT (JR/invoke (JR/scall 'GameSpeed :jm_getInstance_0) :jm_getDelay_0))
    (JR/fset this :portion 4)
    (JR/fset this :gamePerformanceInitUpdatePaintable (GamePerformanceInitUpdatePaintable/jnew_0))
    (JR/fset this :gyroOrientationSensor (JR/scall 'GyroSensorFactory :jm_getInstance_0))
    (JR/fset this :accelerometerOrientationSensor (JR/scall 'AccelerometerSensorFactory :jm_getInstance_0))
    (JR/fset this :playerTimeDelayHelper (TimeDelayHelper/jnew_1 2000))
    (JR/fset this :primaryPlayerQueue (JR/scall 'PrimaryPlayerQueueFactory :jm_getInstance_0))
    (JR/fset this :secondaryPlayerQueue (JR/scall 'SecondaryPlayerQueueFactory :jm_getInstance_0))
    (JR/fset this :features (JR/scall 'Features :jm_getInstance_0))
    (JR/fset this :soundGameFeature (JR/fget (JR/scall 'GameFeatureFactory :jm_getInstance_0) :SOUND))
  this)

    
(defn jinit_3 [this p_abeClientInformation p_commandListener p_allBinaryGameLayerManager]
  (let [ l_abeClientInformation p_abeClientInformation l_commandListener p_commandListener l_allBinaryGameLayerManager p_allBinaryGameLayerManager]
        (AllBinaryGameCanvas/jinit_5 this l_commandListener l_allBinaryGameLayerManager (BasicHighScoresFactory/jnew_2 l_abeClientInformation (JR/scall 'GDGameSoftwareInfo :jm_getInstance_0)) (GDGameStaticInitializerFactory/jnew_0) false) (jinitfields this)
        (JR/fset this :abeClientInformation l_abeClientInformation))
  this)

(defn jnew_3 [p_abeClientInformation p_commandListener p_allBinaryGameLayerManager ]
  (let [o (JR/alloc 'GDGameGameCanvas)] (jinit_3 o p_abeClientInformation p_commandListener p_allBinaryGameLayerManager) o))

    
(defn jm_initSpecialPaint_0 [this]
  (let []
        (JR/invoke-super 'AllBinaryGameCanvas this :jm_initSpecialPaint_0)
        nil
        (JR/invoke this :jm_setStartIntermissionPaintable_1 (GDGameGameCanvas_GDStartIntermissionPaintable/jnew_1 this))))

    
(defn jm_mediaInit_0 [this]
  (let []
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this "mediaInit")
        (JR/scall 'AllBinaryMediaManager :jm_init_1 (JR/scall 'GDGameSoundsFactory :jm_getInstance_0))))

    
(defn jm_updateTouch_0 [this]
  (let [ l_gameInfo (volatile! nil) l_nextTouchInputFactory (volatile! nil)]
        (vreset! l_gameInfo (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0))
        (if (not (JR/eq (JR/invoke @l_gameInfo :jm_getGameType_0) (JR/fget (JR/scall 'GameTypeFactory :jm_getInstance_0) :BOT)))
            (do
            (vreset! l_nextTouchInputFactory (JR/scall 'GDGameTouchButtonsBuilder :jm_getInstance_1 (JR/invoke this :jm_getSensorGameUpdateProcessor_0)))
            (if (JR/invoke (JR/scall 'Features :jm_getInstance_0) :jm_isFeature_1 (JR/fget (JR/scall 'TouchFeatureFactory :jm_getInstance_0) :AUTO_HIDE_SHOW_SCREEN_BUTTONS))
                (do
                (if (>= (- (JR/invoke @l_gameInfo :jm_getCurrentLevel_0) (JR/invoke this :jm_getStartLevel_0)) 1)
                    (do
                    (vreset! l_nextTouchInputFactory (JR/scall 'GDGameNeededTouchButtonsBuilder :jm_getInstance_1 (JR/invoke this :jm_getSensorGameUpdateProcessor_0)))))))
            (JR/invoke this :jm_updateCurrentTouchInputFactory_1 @l_nextTouchInputFactory)))))

    
(defn jm_initConfigurable_1 [this p_abeClientInformation]
  (locking this (let [ l_abeClientInformation p_abeClientInformation l_progressCanvas (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
            (if (JR/invoke (JR/scall 'ChangedGameFeatureListener :jm_getInstance_0) :jm_isChanged_0)
                (do
                (JR/invoke-super 'AllBinaryGameCanvas this :jm_initConfigurable_1 l_abeClientInformation)
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Group Manager")
                (JR/invoke (JR/scall 'GroupLayerManagerListener :jm_getInstance_0) :jm_init_1 3)
                (JR/scall 'AllBinaryVibration :jm_init_0)
                (JR/invoke (JR/scall 'ChangedGameFeatureListener :jm_getInstance_0) :jm_setChanged_1 false)
                (if (not (JR/invoke this :jm_isRunning_0))
                    (do
                    (JR/jreturn))))
                (do
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 4 "Skipping Configurable"))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "initConfigurable" @l_e)) :else (throw jt)))))))))
(JR/signature 'GDGameGameCanvas :jm_initConfigurable_1 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_initConfigurable_1)

    
(defn jm_threadInit_0 [this]
  (let [ l_portion (volatile! nil) l_progressCanvas (volatile! nil) l_list (volatile! nil) l_features (volatile! nil) l_gameFeatureFactory (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (vreset! l_portion 60)
            (JR/invoke-super 'AllBinaryGameCanvas this :jm_initApp_1 (JR/fget this :abeClientInformation))
            (if (not (JR/invoke this :jm_isRunning_0))
                (do
                (JR/jreturn)))
            (if (not (JR/invoke this :jm_isInitialized_0))
                (do
                (if (not (JR/invoke this :jm_isRunning_0))
                    (do
                    (JR/jreturn)))
                (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Main Processors")
                (JR/invoke this :jm_setWait_1 (JR/fget this :WAIT))
                (JR/invoke this :jm_loadState_0)
                (vreset! l_list (BasicArrayListD/jnew_0))
                (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
                (vreset! l_gameFeatureFactory (JR/scall 'GameFeatureFactory :jm_getInstance_0))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :GAME_INPUT_LAYER_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :COLLIDABLE_INTERFACE_LAYER_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :TICKABLE_LAYER_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedTickableLayerProcessor/jnew_0))))
                (JR/invoke (JR/fget this :gameLayerManager) :jm_setLayerProcessorList_1 @l_list)
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Initializing Game")))
            (JR/invoke this :jm_buildGameInit_1 false))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "_init" @l_e)) :else (throw jt))))))))

    
(defn jm_buildGameInit_1 [this p_isProgress]
  (let [ l_isProgress p_isProgress l_progressCanvas (volatile! nil) l_portion (volatile! nil)](JR/method
        (JR/invoke this :jm_loadResources_1 (JR/invoke (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0) :jm_getCurrentLevel_0))
        (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
        (vreset! l_portion 30)
        (if (and l_isProgress (JR/invoke this :jm_isMainCanvas_0))
            (do
            (JR/invoke @l_progressCanvas :jm_start_0)
            (JR/invoke (JR/invoke this :jm_getCustomCommandListener_0) :jm_commandAction_2 (JR/fget (JR/scall 'MyCommandsFactory :jm_getInstance_0) :SET_DISPLAYABLE) @l_progressCanvas)
            (vreset! l_portion 4)))
        (JR/invoke (JR/scall 'PrimaryPlayerQueueFactory :jm_getInstance_0) :jm_clear_0)
        (JR/invoke (JR/scall 'SecondaryPlayerQueueFactory :jm_getInstance_0) :jm_clear_0)
        (JR/invoke (JR/fget this :gameLayerManager) :jm_cleanup_0)
        (if (not (JR/invoke this :jm_isRunning_0))
            (do
            (JR/jreturn)))
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Building Game Level")
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Set Background")
        (if (not (JR/invoke this :jm_isRunning_0))
            (do
            (JR/jreturn)))
        (JR/invoke (JR/fget this :gameLayerManager) :jm_append_1 (PlayerGameInputGameLayer/jnew_1 0))
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Ending Custom Build")
        (if (not (JR/eq (JR/invoke (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0) :jm_getGameType_0) (JR/fget (JR/scall 'GameTypeFactory :jm_getInstance_0) :BOT)))
            (do
            nil))
        (JR/invoke-super 'AllBinaryGameCanvas this :jm_buildGame_1 (JR/fget this :portion))
        (JR/invoke (JR/invoke this :jm_getStartIntermissionInterface_0) :jm_setEnabled_1 true)
        (JR/invoke (JR/invoke this :jm_getEndLevelIntermissionInterface_0) :jm_setEnabled_1 false)
        (JR/invoke this :jm_setGameState_1 (JR/fget (JR/fget this :gameStateFactory) :PLAYING_GAME_STATE)))))
(JR/signature 'GDGameGameCanvas :jm_buildGameInit_1 "Z" 'jm_buildGameInit_1)

    
(defn jm_setGameState_1 [this p_gameState]
  (let [ l_gameState p_gameState l_intermissionFactory (volatile! nil)]
        (JR/invoke-super 'AllBinaryGameCanvas this :jm_setGameState_1 l_gameState)
        (vreset! l_intermissionFactory (JR/scall 'IntermissionFactory :jm_getInstance_0))
        (if (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget (JR/fget this :gameStateFactory) :PLAYING_GAME_STATE))
            (do
            (JR/invoke this :jm_setMainStateProcessor_1 (JR/invoke this :jm_getProcessGameProcessor_0)))
            (if (or (or (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :WAIT_LEVEL_INTERMISSION_GAME_STATE)) (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)))
            (do
            nil)
            (do
            (JR/invoke this :jm_setMainStateProcessor_1 (JR/invoke this :jm_getProcessGameProcessor_0)))))))
(JR/signature 'GDGameGameCanvas :jm_setGameState_1 "Lorg/allbinary/game/state/GameState;" 'jm_setGameState_1)

    
(defn jm_draw_1 [this p_graphics]
  (let [ l_graphics p_graphics l_halfHeight (volatile! nil)]
        (JR/invoke this :jm_clear_1 l_graphics)
        (JR/invoke (JR/fget this :basicSetColorUtil) :jm_setBasicColorP_2 l_graphics (JR/invoke (JR/fget this :gameLayerManager) :jm_getForegroundBasicColor_0))
        (JR/invoke (JR/fget this :gameLayerManager) :jm_paint_3 l_graphics 0 0)
        (JR/invoke (JR/fget this :nonBotPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :gameSpecificPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :gamePerformanceInitUpdatePaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :touchPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :screenCapture) :jm_saveFrame_0)
        (vreset! l_halfHeight (JR/invoke (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0) :jm_getLastHalfHeight_0))
        (JR/invoke l_graphics :jm_drawString_4 (JR/to-string-of (JR/fget this :gyroOrientationSensor)) 0 (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_halfHeight 30)) 60)) 0)
        (JR/invoke l_graphics :jm_drawString_4 (JR/to-string-of (JR/fget this :accelerometerOrientationSensor)) 0 (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_halfHeight 30)) 75)) 0)
        (JR/invoke (JR/invoke this :jm_getTouchPaintableP_0) :jm_paint_1 l_graphics)))
(JR/signature 'GDGameGameCanvas :jm_draw_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_draw_1)

    
(defn jm_processGame_0 [this]
  (let []
        (if (JR/invoke (JR/fget this :playerTimeDelayHelper) :jm_isTimeTNT_0)
            (do
            (if (JR/invoke (JR/fget this :features) :jm_isFeature_1 (JR/fget this :soundGameFeature))
                (do
                nil))))
        (JR/invoke-super 'AllBinaryGameCanvas this :jm_processGame_0)
        (JR/invoke (JR/fget this :gamePerformanceInitUpdatePaintable) :jm_update_0)))



(ns GDGameGameCanvas_GDStartIntermissionPaintable)

(JR/register 'GDGameGameCanvas_GDStartIntermissionPaintable 'StartIntermissionPaintable '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

            
(defn jinit_1 [this p_combatGameCanvas]
  (let [ l_combatGameCanvas p_combatGameCanvas]
                (StartIntermissionPaintable/jinit_4 this l_combatGameCanvas (JR/afrom "String" 1 [(JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)]) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) (JR/scall 'Font :jm_getDefaultFont_0)) (jinitfields this)
                (JR/fset this :lineYOffsetArray (JR/afrom "INT" 1 [0])))
  this)

(defn jnew_1 [p_combatGameCanvas ]
  (let [o (JR/alloc 'GDGameGameCanvas_GDStartIntermissionPaintable)] (jinit_1 o p_combatGameCanvas) o))



