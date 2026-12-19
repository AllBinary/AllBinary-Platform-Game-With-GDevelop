# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
(defn- SpecialAnimation/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/special/SpecialAnimation" "jm_getInstance" args))
(defn- GameInputStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/GameInputStrings" "jm_getInstance" args))
(defn- PlayerInput/jnew_5 [& args] (JR/call jfile "../../../../org/allbinary/game/input/PlayerInput" "jnew_5" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../java/lang/Integer :as Integer)

# Java class GDGameInputProcessor
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)
(var jm_processInput nil)
(var jm_getPlayerGameInput nil)
(var jm_getGameKeyEventList nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameInputProcessor" :jname "org.allbinary.game.canvas.GDGameInputProcessor" :f_logUtil nil :f_gameInputStrings nil :f_gameKeyEventList nil :f_removalGameKeyEventList nil :f_keyEventList nil :f_removalKeyEventList nil :f_playerGameInput nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_gameInputStrings (GameInputStrings/jm_getInstance))
    (put this :f_gameKeyEventList (BasicArrayListD/jnew_0))
    (put this :f_removalGameKeyEventList (BasicArrayListD/jnew_0))
    (put this :f_keyEventList (BasicArrayListD/jnew_0))
    (put this :f_removalKeyEventList (BasicArrayListD/jnew_0))
    (put this :f_playerGameInput (PlayerInput/jnew_5 (this :f_keyEventList) (this :f_removalKeyEventList) (this :f_gameKeyEventList) (this :f_removalGameKeyEventList) 0))
    this))

    
(set jm_process (fn jm_process [this _allbinaryLayerManager _specialAnimation]
    (label jreturn
        (if (= _specialAnimation (SpecialAnimation/jm_getInstance))
            (do
            (return jreturn)))
        (var _globals (JR/invoke _specialAnimation :jm_getGlobals))
        (var _gameKeyEvent nil)
        (var _size (JR/invoke (this :f_gameKeyEventList) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _gameKeyEvent (JR/invoke (this :f_gameKeyEventList) :jm_get _index))
            (JR/invoke ((_globals :f_inputProcessorArray) (JR/invoke _gameKeyEvent :jm_getKey)) :jm_processEvent _allbinaryLayerManager _gameKeyEvent))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _size2 (JR/invoke (this :f_removalGameKeyEventList) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size2)
                (do
            (set _gameKeyEvent (JR/invoke (this :f_removalGameKeyEventList) :jm_get _index))
            (JR/invoke ((_globals :f_inputProcessorArray) (JR/invoke _gameKeyEvent :jm_getKey)) :jm_processReleasedEvent _allbinaryLayerManager _gameKeyEvent))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _keyAsInteger nil)
        (var _size3 (JR/invoke (this :f_keyEventList) :jm_size))
        (if (> _size3 0)
            (do
            (set _keyAsInteger (JR/invoke (this :f_keyEventList) :jm_get 0))
            (JR/invoke ((_globals :f_anyKeyProcessorArray) 0) :jm_process _allbinaryLayerManager _keyAsInteger)))
        (do
            (var _index 0)
            (while (< _index _size3)
                (do
            (set _keyAsInteger (JR/invoke (this :f_keyEventList) :jm_get _index))
            (JR/invoke ((_globals :f_unmappedInputProcessorArray) (JR/invoke _keyAsInteger :jm_intValue)) :jm_process _allbinaryLayerManager _keyAsInteger))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _size4 (JR/invoke (this :f_removalKeyEventList) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size4)
                (do
            (set _keyAsInteger (JR/invoke (this :f_removalKeyEventList) :jm_get _index))
            (JR/invoke ((_globals :f_unmappedInputProcessorArray) (JR/invoke _keyAsInteger :jm_intValue)) :jm_processReleased _allbinaryLayerManager _keyAsInteger))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke this :jm_processInput _allbinaryLayerManager))))
    
(set jm_processInput (fn jm_processInput [this _allbinaryLayerManager]
        (try
            (do
            (JR/invoke (this :f_playerGameInput) :jm_update))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_putF (_commonStrings :f_EXCEPTION) this ((this :f_gameInputStrings) :f_PROCESS_INPUT)))))))
    
(set jm_getPlayerGameInput (fn jm_getPlayerGameInput [this]
        (this :f_playerGameInput)))
    
(set jm_getGameKeyEventList (fn jm_getGameKeyEventList [this]
        (this :f_gameKeyEventList)))

(set jproto @{:java-type "GDGameInputProcessor" :java-interfaces [] :jm_process jm_process :types_jm_process_2 ["Any" "AllBinaryLayerManager" "Animation" ]  :jm_process_2 jm_process :jm_processInput jm_processInput :types_jm_processInput_1 ["Any" "AllBinaryLayerManager" ]  :jm_processInput_1 jm_processInput :jm_getPlayerGameInput jm_getPlayerGameInput :jm_getPlayerGameInput_0 jm_getPlayerGameInput :jm_getGameKeyEventList jm_getGameKeyEventList :jm_getGameKeyEventList_0 jm_getGameKeyEventList})


