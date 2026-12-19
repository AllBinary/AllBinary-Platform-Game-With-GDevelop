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
# package org.allbinary.game.layer.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../java/lang/Integer :as Integer)

# Java class GDFormInput
(var jproto nil)
(var jnew_0 nil)
(var jm_onEventRaw nil)
(var jm_onEvent nil)
(var jm_onPressGameKeyEvent nil)
(var jm_onDownGameKeyEvent nil)
(var jm_onDownKeyEvent nil)
(var jm_onDownKey nil)
(var jm_onUpGameKeyEvent nil)
(var jm_onMotionGestureEvent nil)
(var jm_onScrolledMotionGestureEvent nil)
(var jm_keyPressed nil)
(var jm_keyReleased nil)
(var jm_keyPressedByDevice nil)
(var jm_keyReleasedByDevice nil)
(var jm_reset nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDFormInput" :jname "org.allbinary.game.layer.form.GDFormInput"} jproto))
    this))

    
(set jm_onEventRaw (fn jm_onEventRaw [this _keyCode _deviceId _repeated]
    nil))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
    nil))
    
(set jm_onPressGameKeyEvent (fn jm_onPressGameKeyEvent [this _gameKeyEvent]
    nil))
    
(set jm_onDownGameKeyEvent (fn jm_onDownGameKeyEvent [this _gameKeyEvent]
    nil))
    
(set jm_onDownKeyEvent (fn jm_onDownKeyEvent [this _keyInteger]
    nil))
    
(set jm_onDownKey (fn jm_onDownKey [this _keyInteger]
    nil))
    
(set jm_onUpGameKeyEvent (fn jm_onUpGameKeyEvent [this _gameKeyEvent]
    nil))
    
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _motionGestureEvent]
    nil))
    
(set jm_onScrolledMotionGestureEvent (fn jm_onScrolledMotionGestureEvent [this _motionGestureEvent]
    nil))
    
(set jm_keyPressed (fn jm_keyPressed [this _keyCode]
    nil))
    
(set jm_keyReleased (fn jm_keyReleased [this _keyCode]
    nil))
    
(set jm_keyPressedByDevice (fn jm_keyPressedByDevice [this _keyCode _deviceId]
    nil))
    
(set jm_keyReleasedByDevice (fn jm_keyReleasedByDevice [this _keyCode _deviceId]
    nil))
    
(set jm_reset (fn jm_reset [this]
    nil))

(set jproto @{:java-type "GDFormInput" :java-interfaces ["KeyInterface" "DownGameKeyEventListenerInterface" "BaseMotionGestureEventListener" "RawKeyEventListener" "DownKeyEventListenerInterface" ] :jm_onEventRaw jm_onEventRaw :jm_onEventRaw_3 jm_onEventRaw :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onPressGameKeyEvent jm_onPressGameKeyEvent :types_jm_onPressGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onPressGameKeyEvent_1 jm_onPressGameKeyEvent :jm_onDownGameKeyEvent jm_onDownGameKeyEvent :types_jm_onDownGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onDownGameKeyEvent_1 jm_onDownGameKeyEvent :jm_onDownKeyEvent jm_onDownKeyEvent :types_jm_onDownKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onDownKeyEvent_1 jm_onDownKeyEvent :jm_onDownKey jm_onDownKey :types_jm_onDownKey_1 ["Any" "Integer" ]  :jm_onDownKey_1 jm_onDownKey :jm_onUpGameKeyEvent jm_onUpGameKeyEvent :types_jm_onUpGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onUpGameKeyEvent_1 jm_onUpGameKeyEvent :jm_onMotionGestureEvent jm_onMotionGestureEvent :types_jm_onMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onMotionGestureEvent_1 jm_onMotionGestureEvent :jm_onScrolledMotionGestureEvent jm_onScrolledMotionGestureEvent :types_jm_onScrolledMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onScrolledMotionGestureEvent_1 jm_onScrolledMotionGestureEvent :jm_keyPressed jm_keyPressed :jm_keyPressed_1 jm_keyPressed :jm_keyReleased jm_keyReleased :jm_keyReleased_1 jm_keyReleased :jm_keyPressedByDevice jm_keyPressedByDevice :jm_keyPressedByDevice_2 jm_keyPressedByDevice :jm_keyReleasedByDevice jm_keyReleasedByDevice :jm_keyReleasedByDevice_2 jm_keyReleasedByDevice :jm_reset jm_reset :jm_reset_0 jm_reset})


