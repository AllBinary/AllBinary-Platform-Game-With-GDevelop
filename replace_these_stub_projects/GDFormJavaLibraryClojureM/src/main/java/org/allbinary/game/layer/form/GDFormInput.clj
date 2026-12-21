;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.layer.form

(ns GDFormInput)

(JR/register 'GDFormInput nil '[KeyInterface DownGameKeyEventListenerInterface BaseMotionGestureEventListener RawKeyEventListener DownKeyEventListenerInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDFormInput)] (jinit_0 o) o))

    
(defn jm_onEventRaw_3 [this p_keyCode p_deviceId p_repeated]
  (let [ l_keyCode p_keyCode l_deviceId p_deviceId l_repeated p_repeated]
        nil))
(JR/signature 'GDFormInput :jm_onEventRaw_3 "IIZ" 'jm_onEventRaw_3)

    
(defn jm_onEvent_1 [this p_eventObject]
  (let [ l_eventObject p_eventObject]
        nil))
(JR/signature 'GDFormInput :jm_onEvent_1 "Lorg/allbinary/logic/util/event/AllBinaryEventObject;" 'jm_onEvent_1)

    
(defn jm_onPressGameKeyEvent_1 [this p_gameKeyEvent]
  (let [ l_gameKeyEvent p_gameKeyEvent]
        nil))
(JR/signature 'GDFormInput :jm_onPressGameKeyEvent_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_onPressGameKeyEvent_1)

    
(defn jm_onDownGameKeyEvent_1 [this p_gameKeyEvent]
  (let [ l_gameKeyEvent p_gameKeyEvent]
        nil))
(JR/signature 'GDFormInput :jm_onDownGameKeyEvent_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_onDownGameKeyEvent_1)

    
(defn jm_onDownKeyEvent_1 [this p_keyInteger]
  (let [ l_keyInteger p_keyInteger]
        nil))
(JR/signature 'GDFormInput :jm_onDownKeyEvent_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_onDownKeyEvent_1)

    
(defn jm_onDownKey_1 [this p_keyInteger]
  (let [ l_keyInteger p_keyInteger]
        nil))
(JR/signature 'GDFormInput :jm_onDownKey_1 "Ljava/lang/Integer;" 'jm_onDownKey_1)

    
(defn jm_onUpGameKeyEvent_1 [this p_gameKeyEvent]
  (let [ l_gameKeyEvent p_gameKeyEvent]
        nil))
(JR/signature 'GDFormInput :jm_onUpGameKeyEvent_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_onUpGameKeyEvent_1)

    
(defn jm_onMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
        nil))
(JR/signature 'GDFormInput :jm_onMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onMotionGestureEvent_1)

    
(defn jm_onScrolledMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
        nil))
(JR/signature 'GDFormInput :jm_onScrolledMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onScrolledMotionGestureEvent_1)

    
(defn jm_keyPressed_1 [this p_keyCode]
  (let [ l_keyCode p_keyCode]
        nil))
(JR/signature 'GDFormInput :jm_keyPressed_1 "I" 'jm_keyPressed_1)

    
(defn jm_keyReleased_1 [this p_keyCode]
  (let [ l_keyCode p_keyCode]
        nil))
(JR/signature 'GDFormInput :jm_keyReleased_1 "I" 'jm_keyReleased_1)

    
(defn jm_keyPressedByDevice_2 [this p_keyCode p_deviceId]
  (let [ l_keyCode p_keyCode l_deviceId p_deviceId]
        nil))
(JR/signature 'GDFormInput :jm_keyPressedByDevice_2 "II" 'jm_keyPressedByDevice_2)

    
(defn jm_keyReleasedByDevice_2 [this p_keyCode p_deviceId]
  (let [ l_keyCode p_keyCode l_deviceId p_deviceId]
        nil))
(JR/signature 'GDFormInput :jm_keyReleasedByDevice_2 "II" 'jm_keyReleasedByDevice_2)

    
(defn jm_reset_0 [this]
  (let []
        nil))



