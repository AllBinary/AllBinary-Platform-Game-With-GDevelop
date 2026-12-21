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
;; package org.allbinary.input.motion.button

(ns GDGameNeededTouchButtonsBuilder)

(JR/register 'GDGameNeededTouchButtonsBuilder nil '[])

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
  (let [o (JR/alloc 'GDGameNeededTouchButtonsBuilder)] (jinit_0 o) o))

    
(defn jm_getInstance_1 [p_sensorGameUpdateProcessor]
  (let [this nil l_sensorGameUpdateProcessor p_sensorGameUpdateProcessor]
        (if (JR/invoke l_sensorGameUpdateProcessor :jm_isAnySensor_0)
            (do
            (GDGameNeededWithSensorTouchButtonsBuilder/jnew_0))
            (if (JR/invoke (JR/scall 'TouchScreenFactory :jm_getInstance_0) :jm_isMultiTouch_0)
            (do
            (GDGameNeededMultiTouchButtonsBuilder/jnew_0))
            (do
            (GDGameNeededMultiTouchButtonsBuilder/jnew_0))))))



