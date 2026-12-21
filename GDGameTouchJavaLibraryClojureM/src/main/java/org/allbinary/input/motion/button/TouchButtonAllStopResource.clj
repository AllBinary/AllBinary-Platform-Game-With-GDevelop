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

(ns TouchButtonAllStopResource)

(JR/register 'TouchButtonAllStopResource nil '[])

(def jsv_RESOURCE (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_RESOURCE [] (JR/ensure-init jclinit-state jclinit) @jsv_RESOURCE)
(defn jstatic_set_RESOURCE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_RESOURCE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_RESOURCE "/touch_button_all_stop_64_by_64.png")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'TouchButtonAllStopResource)] (jinit_0 o) o))



