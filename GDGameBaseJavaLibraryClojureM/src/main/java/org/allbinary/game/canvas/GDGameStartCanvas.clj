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

(ns GDGameStartCanvas)

(JR/register 'GDGameStartCanvas 'DemoCanvas '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :WAIT 0)
    (JR/fset this :WAIT (JR/ishr (* (JR/invoke (JR/scall 'GameSpeed :jm_getInstance_0) :jm_getDelay_0) 3) 1))
  this)

    
(defn jinit_2 [this p_abeClientInformation p_commandListener]
  (let [ l_abeClientInformation p_abeClientInformation l_commandListener p_commandListener]
        (DemoCanvas/jinit_7 this l_abeClientInformation l_commandListener (BasicHighScoresFactory/jnew_2 l_abeClientInformation (JR/scall 'GDGameSoftwareInfo :jm_getInstance_0)) (JR/scall 'NullPaintable :jm_getInstance_0) (JR/scall 'NullInitUpdatePaintable :jm_getInstance_0) (GDGameStaticInitializerFactory/jnew_0) false) (jinitfields this)
        (JR/invoke this :jm_setWait_1 (JR/fget this :WAIT))
        (JR/scall 'GD0SpecialAnimation :jm_getInstance_2 this (JR/scall 'AllBinaryGameLayerManager :jm_getNullInstance_0)))
  this)

(defn jnew_2 [p_abeClientInformation p_commandListener ]
  (let [o (JR/alloc 'GDGameStartCanvas)] (jinit_2 o p_abeClientInformation p_commandListener) o))

    
(defn jm_initPostPaint_0 [this]
  (let []
        (JR/invoke this :jm_setBasicGameDemoPaintable_1 (GDGameMenuPaintable/jnew_1 (FormPaintable/jnew_1 (JR/invoke this :jm_getMenuForm_0))))
        (JR/invoke this :jm_setSpecialAnimationInterface_1 (JR/scall 'GD0SpecialAnimation :jm_getInstance_0))
        (JR/invoke this :jm_setDefaultPaintableInterface_1 (JR/invoke (JR/scall 'ColorFillPaintableFactory :jm_getInstance_0) :jm_getInstance_2 (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) false))))

    
(defn jm_getNextRandom_0 [this]
  (let []
        (JR/scall 'PreLogUtil :jm_put_3 "******************Demo Next Random Is Always 1" this "getNextRandom")
        1))

    
(defn jm_createGameLayerManager_1 [this p_randomValue]
  (let [ l_randomValue p_randomValue l_gameInfo (volatile! nil) l_basicColorFactory (volatile! nil)]
        (vreset! l_gameInfo (GameInfo/jnew_5 (JR/fget (JR/scall 'GameTypeFactory :jm_getInstance_0) :BOT) (JR/sget 'GameMode "SERVER") (JR/fget (JR/scall 'PlayerTypesFactory :jm_getInstance_0) :PLAYER_TYPE_ONE) (JR/sget 'GDGameLayerManager "MAX_LEVEL") l_randomValue))
        (vreset! l_basicColorFactory (JR/scall 'BasicColorFactory :jm_getInstance_0))
        (GDGameLayerManager/jnew_3 (JR/fget @l_basicColorFactory :NULL_COLOR) (JR/fget @l_basicColorFactory :NULL_COLOR) @l_gameInfo)))
(JR/signature 'GDGameStartCanvas :jm_createGameLayerManager_1 "I" 'jm_createGameLayerManager_1)

    
(defn jm_createRunnable_1 [this p_randomValue]
  (let [ l_randomValue p_randomValue]
        (GDGameGameCanvas/jnew_3 (JR/fget this :abeClientInformation) (JR/sget 'NullCommandListener "NULL_COMMAND_LISTENER") (JR/invoke this :jm_createGameLayerManager_1 (JR/invoke this :jm_getNextRandom_0)))))
(JR/signature 'GDGameStartCanvas :jm_createRunnable_1 "I" 'jm_createRunnable_1)



