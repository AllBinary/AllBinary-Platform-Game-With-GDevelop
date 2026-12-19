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
(defn- GDGameSoftwareInfo/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" "jm_getInstance" args))
(defn- GDGameMenuPaintable/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDGameMenuPaintable" "jnew_1" args))
(defn- NullCommandListener/jstatic_NULL_COMMAND_LISTENER [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullCommandListener" "jstatic_NULL_COMMAND_LISTENER" args))
(defn- GDGameStaticInitializerFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/init/GDGameStaticInitializerFactory" "jnew_0" args))
(defn- GDGameLayerManager/jnew_3 [& args] (JR/call jfile "../../../../org/allbinary/game/layer/GDGameLayerManager" "jnew_3" args))
(defn- GDGameLayerManager/jstatic_MAX_LEVEL [& args] (JR/call jfile "../../../../org/allbinary/game/layer/GDGameLayerManager" "jstatic_MAX_LEVEL" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- GameInfo/jnew_5 [& args] (JR/call jfile "../../../../org/allbinary/game/GameInfo" "jnew_5" args))
(defn- GameMode/jstatic_SERVER [& args] (JR/call jfile "../../../../org/allbinary/game/GameMode" "jstatic_SERVER" args))
(defn- GameTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/GameTypeFactory" "jm_getInstance" args))
(defn- PlayerTypesFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/PlayerTypesFactory" "jm_getInstance" args))
(defn- GameSpeed/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/GameSpeed" "jm_getInstance" args))
(import ../../../../org/allbinary/game/displayable/canvas/DemoCanvas :as DemoCanvas)
(defn- AllBinaryGameLayerManager/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" "jm_getNullInstance" args))
(defn- ColorFillPaintableFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/paint/ColorFillPaintableFactory" "jm_getInstance" args))
(defn- BasicHighScoresFactory/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/game/score/BasicHighScoresFactory" "jnew_2" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- FormPaintable/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/form/FormPaintable" "jnew_1" args))
(defn- NullInitUpdatePaintable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" "jm_getInstance" args))
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- GD0SpecialAnimation/jm_getInstance [& args] (JR/call jfile "./GD0SpecialAnimation" "jm_getInstance" args))
(defn- GDGameGameCanvas/jnew_3 [& args] (JR/call jfile "./GDGameGameCanvas" "jnew_3" args))

# Java class GDGameStartCanvas
(var jproto nil)
(var jnew_2 nil)
(var jm_initPostPaint nil)
(var jm_getNextRandom nil)
(var jm_createGameLayerManager nil)
(var jm_createRunnable nil)

    
(set jnew_2 (fn jnew_2 [_abeClientInformation _commandListener]
    (var this (JR/constructorTable @{:jclass "GDGameStartCanvas" :jname "org.allbinary.game.canvas.GDGameStartCanvas" :f_WAIT 0} jproto))
        (JR/initReceiver this DemoCanvas/jproto DemoCanvas/jnew_7 _abeClientInformation _commandListener (BasicHighScoresFactory/jnew_2 _abeClientInformation (GDGameSoftwareInfo/jm_getInstance)) (NullPaintable/jm_getInstance) (NullInitUpdatePaintable/jm_getInstance) (GDGameStaticInitializerFactory/jnew_0) false)
    (put this :f_WAIT (brshift (JR/i32 (* (JR/invoke (GameSpeed/jm_getInstance) :jm_getDelay) 3)) 1))
        (JR/invoke this :jm_setWait (this :f_WAIT))
        (GD0SpecialAnimation/jm_getInstance this (AllBinaryGameLayerManager/jm_getNullInstance))
    this))
    
(set jm_initPostPaint (fn jm_initPostPaint [this]
        (JR/invoke this :jm_setBasicGameDemoPaintable (GDGameMenuPaintable/jnew_1 (FormPaintable/jnew_1 (JR/invoke this :jm_getMenuForm))))
        (JR/invoke this :jm_setSpecialAnimationInterface (GD0SpecialAnimation/jm_getInstance))
        (JR/invoke this :jm_setDefaultPaintableInterface (JR/invoke (ColorFillPaintableFactory/jm_getInstance) :jm_getInstance ((BasicColorFactory/jm_getInstance) :f_RED) false))))
    
(set jm_getNextRandom (fn jm_getNextRandom [this]
        (PreLogUtil/jm_put "******************Demo Next Random Is Always 1" this "getNextRandom")
        1))
    
(set jm_createGameLayerManager (fn jm_createGameLayerManager [this _randomValue]
        (var _gameInfo (GameInfo/jnew_5 ((GameTypeFactory/jm_getInstance) :f_BOT) (GameMode/jstatic_SERVER) ((PlayerTypesFactory/jm_getInstance) :f_PLAYER_TYPE_ONE) (GDGameLayerManager/jstatic_MAX_LEVEL) _randomValue))
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (GDGameLayerManager/jnew_3 (_basicColorFactory :f_NULL_COLOR) (_basicColorFactory :f_NULL_COLOR) _gameInfo)))
    
(set jm_createRunnable (fn jm_createRunnable [this _randomValue]
        (GDGameGameCanvas/jnew_3 (this :f_abeClientInformation) (NullCommandListener/jstatic_NULL_COMMAND_LISTENER) (JR/invoke this :jm_createGameLayerManager (JR/invoke this :jm_getNextRandom)))))

(set jproto (table/setproto @{:java-type "GDGameStartCanvas" :java-interfaces [] :jm_initPostPaint jm_initPostPaint :jm_initPostPaint_0 jm_initPostPaint :jm_getNextRandom jm_getNextRandom :jm_getNextRandom_0 jm_getNextRandom :jm_createGameLayerManager jm_createGameLayerManager :jm_createGameLayerManager_1 jm_createGameLayerManager :jm_createRunnable jm_createRunnable :jm_createRunnable_1 jm_createRunnable} DemoCanvas/jproto))


