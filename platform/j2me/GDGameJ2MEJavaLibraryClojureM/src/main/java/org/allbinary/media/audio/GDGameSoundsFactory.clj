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
;; package org.allbinary.media.audio

(ns GDGameSoundsFactory)

(JR/register 'GDGameSoundsFactory nil '[])

(def jsv_STATIC (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_STATIC [] (JR/ensure-init jclinit-state jclinit) @jsv_STATIC)
(defn jstatic_set_STATIC [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_STATIC v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_STATIC (GDGameSounds/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameSoundsFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDGameSoundsFactory/jstatic_STATIC)))



