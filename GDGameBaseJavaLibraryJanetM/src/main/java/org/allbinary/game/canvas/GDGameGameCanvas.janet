#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Font/jm_getDefaultFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getDefaultFont" args))
(defn- GDGameStaticInitializerFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/init/GDGameStaticInitializerFactory" "jnew_0" args))
(defn- AccelerometerSensorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory" "jm_getInstance" args))
(defn- GyroSensorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/gyro/GyroSensorFactory" "jm_getInstance" args))
(defn- GDGameSoundsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/GDGameSoundsFactory" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" "jnew_0" args))
(defn- GameTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/GameTypeFactory" "jm_getInstance" args))
(defn- IntermissionFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/IntermissionFactory" "jm_getInstance" args))
(defn- OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" "jnew_0" args))
(defn- GameSpeed/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/GameSpeed" "jm_getInstance" args))
(defn- ChangedGameFeatureListener/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(defn- TouchFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/TouchFeatureFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas :as AllBinaryGameCanvas)
(defn- GamePerformanceInitUpdatePaintable/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" "jnew_0" args))
(import ../../../../org/allbinary/game/displayable/canvas/StartIntermissionPaintable :as StartIntermissionPaintable)
(defn- OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" "jnew_0" args))
(defn- PlayerGameInputGameLayer/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/game/layer/PlayerGameInputGameLayer" "jnew_1" args))
(defn- GroupLayerManagerListener/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(defn- BasicHighScoresFactory/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/game/score/BasicHighScoresFactory" "jnew_2" args))
(defn- OptimizedTickableLayerProcessor/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor" "jnew_0" args))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- MyCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" "jm_getInstance" args))
(defn- GDGameNeededTouchButtonsBuilder/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder" "jm_getInstance" args))
(defn- GDGameTouchButtonsBuilder/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/GDGameTouchButtonsBuilder" "jm_getInstance" args))
(defn- AllBinaryVibration/jm_init [& args] (JR/call jfile "../../../../org/allbinary/media/AllBinaryVibration" "jm_init" args))
(defn- AllBinaryMediaManager/jm_init [& args] (JR/call jfile "../../../../org/allbinary/media/audio/AllBinaryMediaManager" "jm_init" args))
(defn- PrimaryPlayerQueueFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SecondaryPlayerQueueFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- GDGameSoftwareInfo/jm_getInstance [& args] (JR/call jfile "./GDGameSoftwareInfo" "jm_getInstance" args))

# Java class GDGameGameCanvas
(var jproto nil)
(var jnew_3 nil)
(var jm_initSpecialPaint nil)
(var jm_mediaInit nil)
(var jm_updateTouch nil)
(var jm_initConfigurable nil)
(var jm_threadInit nil)
(var jm_buildGameInit nil)
(var jm_setGameState nil)
(var jm_draw nil)
(var jm_processGame nil)
(JR/aliasClass (curenv) "GDGameGameCanvas/")
(var GDStartIntermissionPaintable/jproto nil)
(var GDStartIntermissionPaintable/jnew_1 nil)

# Java member class GDStartIntermissionPaintable
(def- jenv_GDStartIntermissionPaintable (make-env (curenv)))
(each jform '[
# Java class GDStartIntermissionPaintable
(var jproto nil)
(var jnew_1 nil)

            
(set jnew_1 (fn jnew_1 [_combatGameCanvas]
    (var this (JR/constructorTable @{:jclass "GDStartIntermissionPaintable" :jname "org.allbinary.game.canvas.GDStartIntermissionPaintable"} jproto))
                (JR/initReceiver this StartIntermissionPaintable/jproto StartIntermissionPaintable/jnew_4 _combatGameCanvas @[((StringUtil/jm_getInstance) :f_EMPTY_STRING)] ((BasicColorFactory/jm_getInstance) :f_RED) (Font/jm_getDefaultFont))
                (set (this :f_lineYOffsetArray) @[0])
    this))

(set jproto (table/setproto @{:java-type "GDStartIntermissionPaintable" :java-interfaces [] } StartIntermissionPaintable/jproto))

] (eval jform jenv_GDStartIntermissionPaintable))
(JR/mergeClass (curenv) jenv_GDStartIntermissionPaintable "GDStartIntermissionPaintable/")

    
(set jnew_3 (fn jnew_3 [_abeClientInformation _commandListener _allBinaryGameLayerManager]
    (var this (JR/constructorTable @{:jclass "GDGameGameCanvas" :jname "org.allbinary.game.canvas.GDGameGameCanvas" :f_WAIT 0 :f_portion 0 :f_abeClientInformation nil :f_gamePerformanceInitUpdatePaintable nil :f_gyroOrientationSensor nil :f_accelerometerOrientationSensor nil :f_playerTimeDelayHelper nil :f_primaryPlayerQueue nil :f_secondaryPlayerQueue nil :f_features nil :f_soundGameFeature nil} jproto))
        (JR/initReceiver this AllBinaryGameCanvas/jproto AllBinaryGameCanvas/jnew_5 _commandListener _allBinaryGameLayerManager (BasicHighScoresFactory/jnew_2 _abeClientInformation (GDGameSoftwareInfo/jm_getInstance)) (GDGameStaticInitializerFactory/jnew_0) false)
    (put this :f_WAIT (JR/invoke (GameSpeed/jm_getInstance) :jm_getDelay))
    (put this :f_portion 4)
    
    (put this :f_gamePerformanceInitUpdatePaintable (GamePerformanceInitUpdatePaintable/jnew_0))
    (put this :f_gyroOrientationSensor (GyroSensorFactory/jm_getInstance))
    (put this :f_accelerometerOrientationSensor (AccelerometerSensorFactory/jm_getInstance))
    (put this :f_playerTimeDelayHelper (TimeDelayHelper/jnew_1 2000))
    (put this :f_primaryPlayerQueue (PrimaryPlayerQueueFactory/jm_getInstance))
    (put this :f_secondaryPlayerQueue (SecondaryPlayerQueueFactory/jm_getInstance))
    (put this :f_features (Features/jm_getInstance))
    (put this :f_soundGameFeature ((GameFeatureFactory/jm_getInstance) :f_SOUND))
        (set (this :f_abeClientInformation) _abeClientInformation)
    this))
    
(set jm_initSpecialPaint (fn jm_initSpecialPaint [this]
        (JR/invokeFrom AllBinaryGameCanvas/jproto this :jm_initSpecialPaint)
        nil
        (JR/invoke this :jm_setStartIntermissionPaintable (GDStartIntermissionPaintable/jnew_1 this))))
    
(set jm_mediaInit (fn jm_mediaInit [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "mediaInit")
        (AllBinaryMediaManager/jm_init (GDGameSoundsFactory/jm_getInstance))))
    
(set jm_updateTouch (fn jm_updateTouch [this]
        (var _gameInfo (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo))
        (if (not= (JR/invoke _gameInfo :jm_getGameType) ((GameTypeFactory/jm_getInstance) :f_BOT))
            (do
            (var _nextTouchInputFactory (GDGameTouchButtonsBuilder/jm_getInstance (JR/invoke this :jm_getSensorGameUpdateProcessor)))
            (if (JR/invoke (Features/jm_getInstance) :jm_isFeature ((TouchFeatureFactory/jm_getInstance) :f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))
                (do
                (if (>= (JR/i32 (- (JR/invoke _gameInfo :jm_getCurrentLevel) (JR/invoke this :jm_getStartLevel))) 1)
                    (do
                    (set _nextTouchInputFactory (GDGameNeededTouchButtonsBuilder/jm_getInstance (JR/invoke this :jm_getSensorGameUpdateProcessor)))))))
            (JR/invoke this :jm_updateCurrentTouchInputFactory _nextTouchInputFactory)))))
    
(set jm_initConfigurable (fn jm_initConfigurable [this _abeClientInformation]
    (label jreturn
        (try
            (do
            (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
            (if (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_isChanged)
                (do
                (JR/invokeFrom AllBinaryGameCanvas/jproto this :jm_initConfigurable _abeClientInformation)
                (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Group Manager")
                (JR/invoke (GroupLayerManagerListener/jm_getInstance) :jm_init 3)
                (AllBinaryVibration/jm_init)
                (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_setChanged false)
                (if (not (JR/invoke this :jm_isRunning))
                    (do
                    (return jreturn))))
                (do
                (JR/invoke _progressCanvas :jm_addNormalPortion 4 "Skipping Configurable"))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "initConfigurable" _e)))))))
    
(set jm_threadInit (fn jm_threadInit [this]
    (label jreturn
        (try
            (do
            (var _portion 60)
            (JR/invokeFrom AllBinaryGameCanvas/jproto this :jm_initApp (this :f_abeClientInformation))
            (if (not (JR/invoke this :jm_isRunning))
                (do
                (return jreturn)))
            (if (not (JR/invoke this :jm_isInitialized))
                (do
                (if (not (JR/invoke this :jm_isRunning))
                    (do
                    (return jreturn)))
                (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
                (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Main Processors")
                (JR/invoke this :jm_setWait (this :f_WAIT))
                (JR/invoke this :jm_loadState)
                (var _list (BasicArrayListD/jnew_0))
                (var _features (Features/jm_getInstance))
                (var _gameFeatureFactory (GameFeatureFactory/jm_getInstance))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_GAME_INPUT_LAYER_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_TICKABLE_LAYER_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedTickableLayerProcessor/jnew_0))))
                (JR/invoke (this :f_gameLayerManager) :jm_setLayerProcessorList _list)
                (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Initializing Game")))
            (JR/invoke this :jm_buildGameInit false))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "_init" _e)))))))
    
(set jm_buildGameInit (fn jm_buildGameInit [this _isProgress]
        (JR/invoke this :jm_loadResources (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getCurrentLevel))
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (var _portion 30)
        (if (and _isProgress (JR/invoke this :jm_isMainCanvas))
            (do
            (JR/invoke _progressCanvas :jm_start)
            (JR/invoke (JR/invoke this :jm_getCustomCommandListener) :jm_commandAction ((MyCommandsFactory/jm_getInstance) :f_SET_DISPLAYABLE) _progressCanvas)
            (set _portion 4)))
        (JR/invoke (PrimaryPlayerQueueFactory/jm_getInstance) :jm_clear)
        (JR/invoke (SecondaryPlayerQueueFactory/jm_getInstance) :jm_clear)
        (JR/invoke (this :f_gameLayerManager) :jm_cleanup)
        (if (not (JR/invoke this :jm_isRunning))
            (do
            (break)))
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Building Game Level")
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Set Background")
        (if (not (JR/invoke this :jm_isRunning))
            (do
            (break)))
        (JR/invoke (this :f_gameLayerManager) :jm_append (PlayerGameInputGameLayer/jnew_1 0))
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Ending Custom Build")
        (if (not= (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getGameType) ((GameTypeFactory/jm_getInstance) :f_BOT))
            (do
            nil))
        (JR/invokeFrom AllBinaryGameCanvas/jproto this :jm_buildGame (this :f_portion))
        (JR/invoke (JR/invoke this :jm_getStartIntermissionInterface) :jm_setEnabled true)
        (JR/invoke (JR/invoke this :jm_getEndLevelIntermissionInterface) :jm_setEnabled false)
        (JR/invoke this :jm_setGameState ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))))
    
(set jm_setGameState (fn jm_setGameState [this _gameState]
        (JR/invokeFrom AllBinaryGameCanvas/jproto this :jm_setGameState _gameState)
        (var _intermissionFactory (IntermissionFactory/jm_getInstance))
        (if (= (JR/invoke this :jm_getGameState) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))
            (do
            (JR/invoke this :jm_setMainStateProcessor (JR/invoke this :jm_getProcessGameProcessor)))
            (if (or (or (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_WAIT_LEVEL_INTERMISSION_GAME_STATE)) (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)))
            (do
            nil)
            (do
            (JR/invoke this :jm_setMainStateProcessor (JR/invoke this :jm_getProcessGameProcessor)))))))
    
(set jm_draw (fn jm_draw [this _graphics]
        (JR/invoke this :jm_clear _graphics)
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP _graphics (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor))
        (JR/invoke (this :f_gameLayerManager) :jm_paint _graphics 0 0)
        (JR/invoke (this :f_nonBotPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_gameSpecificPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_gamePerformanceInitUpdatePaintable) :jm_paint _graphics)
        (JR/invoke (this :f_touchPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_screenCapture) :jm_saveFrame)
        (var _halfHeight (JR/invoke (GameTickDisplayInfoSingleton/jm_getInstance) :jm_getLastHalfHeight))
        (JR/invoke _graphics :jm_drawString (JR/invoke (this :f_gyroOrientationSensor) :jm_toString) 0 (JR/i32 (+ (JR/i32 (+ _halfHeight 30)) 60)) 0)
        (JR/invoke _graphics :jm_drawString (JR/invoke (this :f_accelerometerOrientationSensor) :jm_toString) 0 (JR/i32 (+ (JR/i32 (+ _halfHeight 30)) 75)) 0)
        (JR/invoke (JR/invoke this :jm_getTouchPaintableP) :jm_paint _graphics)))
    
(set jm_processGame (fn jm_processGame [this]
        (if (JR/invoke (this :f_playerTimeDelayHelper) :jm_isTimeTNT)
            (do
            (if (JR/invoke (this :f_features) :jm_isFeature (this :f_soundGameFeature))
                (do
                nil))))
        (JR/invokeFrom AllBinaryGameCanvas/jproto this :jm_processGame)
        (JR/invoke (this :f_gamePerformanceInitUpdatePaintable) :jm_update)))

(set jproto (table/setproto @{:java-type "GDGameGameCanvas" :java-interfaces [] :jm_initSpecialPaint jm_initSpecialPaint :jm_initSpecialPaint_0 jm_initSpecialPaint :jm_mediaInit jm_mediaInit :jm_mediaInit_0 jm_mediaInit :jm_updateTouch jm_updateTouch :jm_updateTouch_0 jm_updateTouch :jm_initConfigurable jm_initConfigurable :types_jm_initConfigurable_1 ["Any" "AbeClientInformationInterface" ]  :jm_initConfigurable_1 jm_initConfigurable :jm_threadInit jm_threadInit :jm_threadInit_0 jm_threadInit :jm_buildGameInit jm_buildGameInit :jm_buildGameInit_1 jm_buildGameInit :jm_setGameState jm_setGameState :types_jm_setGameState_1 ["Any" "GameState" ]  :jm_setGameState_1 jm_setGameState :jm_draw jm_draw :types_jm_draw_1 ["Any" "Graphics" ]  :jm_draw_1 jm_draw :jm_processGame jm_processGame :jm_processGame_0 jm_processGame} AllBinaryGameCanvas/jproto))


