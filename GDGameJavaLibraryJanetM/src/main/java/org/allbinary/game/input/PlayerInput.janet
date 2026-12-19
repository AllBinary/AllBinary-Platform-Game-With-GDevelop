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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Integer :as Integer)
(import ./PlayerGameInput :as PlayerGameInput)

# Java class PlayerInput
(var jproto nil)
(var jnew_5 nil)
(var jm_onDownKey nil)
(var jm_onUpKeyEvent nil)
(var jm_addKey nil)
(var jm_addKeyForRemoval nil)
(var jm_isKeyForRemoval nil)
(var jm_clear nil)
(var jm_removeNonAIInputGameKeyEvents nil)
(var jm_update nil)

    
(set jnew_5 (fn jnew_5 [_keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId]
    (var this (JR/constructorTable @{:jclass "PlayerInput" :jname "org.allbinary.game.input.PlayerInput" :f_keyEventList nil :f_removalKeyEventList nil} jproto))
        (JR/initReceiver this PlayerGameInput/jproto PlayerGameInput/jnew_3 _gameKeyEventList _removalGameKeyEventList _playerInputId)
    
    
        (set (this :f_keyEventList) _keyEventList)
        (set (this :f_removalKeyEventList) _removalKeyEventList)
    this))
    
(set jm_onDownKey (fn jm_onDownKey [this _keyInteger]
        (if (> (JR/invoke _keyInteger :jm_intValue) 0)
            (do
            (JR/invoke this :jm_addKey _keyInteger))
            (do
            nil))))
    
(set jm_onUpKeyEvent (fn jm_onUpKeyEvent [this _keyInteger]
        (if (> (JR/invoke _keyInteger :jm_intValue) 0)
            (do
            (JR/invoke this :jm_addKeyForRemoval _keyInteger))
            (do
            nil))))
    
(set jm_addKey (fn jm_addKey [this _keyInteger]
        (if (and (this :f_isRemoveDuplicateKeyPresses) (JR/invoke (this :f_keyEventList) :jm_contains _keyInteger))
            (do
            (break)))
        (if (not (nil? _keyInteger))
            (do
            (JR/invoke (this :f_keyEventList) :jm_add _keyInteger))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "Danger Passed Null KeyEvent" this ((this :f_commonStrings) :f_ADD))))))
    
(set jm_addKeyForRemoval (fn jm_addKeyForRemoval [this _keyInteger]
        (JR/invoke (this :f_removalKeyEventList) :jm_add _keyInteger)))
    
(set jm_isKeyForRemoval (fn jm_isKeyForRemoval [this _keyInteger]
        (JR/invoke (this :f_removalKeyEventList) :jm_contains _keyInteger)))
    
(set jm_clear (fn jm_clear [this]
        (JR/invokeFrom PlayerGameInput/jproto this :jm_clear)
        (JR/invoke (this :f_keyEventList) :jm_clear)))
    
(set jm_removeNonAIInputGameKeyEvents (fn jm_removeNonAIInputGameKeyEvents [this]
        (JR/invokeFrom PlayerGameInput/jproto this :jm_removeNonAIInputGameKeyEvents)
        (var _list (this :f_keyEventList))
        (do
            (var _index (JR/invoke _list :jm_size))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (JR/invoke _list :jm_removeAt _index))))))
    
(set jm_update (fn jm_update [this]
        (JR/invokeFrom PlayerGameInput/jproto this :jm_update)
        (var _removeList (this :f_removalKeyEventList))
        (var _list (this :f_keyEventList))
        (var _size (JR/invoke _removeList :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _anyType ((_removeList :f_objectArray) _index))
            (do
                (var _index2 (JR/invoke _list :jm_size))
                (while (>= (set _index2 (JR/i32 (- _index2 1))) 0)
                    (do
                (if (= ((_list :f_objectArray) _index2) _anyType)
                    (do
                    (JR/invoke _list :jm_removeAt _index2)))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _removeList :jm_clear)))

(set jproto (table/setproto @{:java-type "PlayerInput" :java-interfaces ["DownKeyEventListenerInterface" "UpKeyEventListenerInterface" ] :jm_onDownKey jm_onDownKey :types_jm_onDownKey_1 ["Any" "Integer" ]  :jm_onDownKey_1 jm_onDownKey :jm_onUpKeyEvent jm_onUpKeyEvent :types_jm_onUpKeyEvent_1 ["Any" "Integer" ]  :jm_onUpKeyEvent_1 jm_onUpKeyEvent :jm_addKey jm_addKey :types_jm_addKey_1 ["Any" "Integer" ]  :jm_addKey_1 jm_addKey :jm_addKeyForRemoval jm_addKeyForRemoval :types_jm_addKeyForRemoval_1 ["Any" "Integer" ]  :jm_addKeyForRemoval_1 jm_addKeyForRemoval :jm_isKeyForRemoval jm_isKeyForRemoval :types_jm_isKeyForRemoval_1 ["Any" "Integer" ]  :jm_isKeyForRemoval_1 jm_isKeyForRemoval :jm_clear jm_clear :jm_clear_0 jm_clear :jm_removeNonAIInputGameKeyEvents jm_removeNonAIInputGameKeyEvents :jm_removeNonAIInputGameKeyEvents_0 jm_removeNonAIInputGameKeyEvents :jm_update jm_update :jm_update_0 jm_update} PlayerGameInput/jproto))


