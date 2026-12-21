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
;; package org.allbinary.logic.system.security.licensing

(ns GDGamePCClientInformation)

(JR/register 'GDGamePCClientInformation 'AbeClientInformation '[])

(def jsv_instance (atom nil))
(def jsv_PC_DESC (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))
(defn jstatic_PC_DESC [] (JR/ensure-init jclinit-state jclinit) @jsv_PC_DESC)
(defn jstatic_set_PC_DESC [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_PC_DESC v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDGamePCClientInformation/jnew_0))
    (reset! jsv_PC_DESC "PC")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
        (AbeClientInformation/jinit_4 this (str (JR/s (JR/invoke (JR/scall 'GDGameSoftwareInfo :jm_getInstance_0) :jm_getName_0)) (JR/s (GDGamePCClientInformation/jstatic_PC_DESC))) (JR/invoke (JR/scall 'GDGameSoftwareInfo :jm_getInstance_0) :jm_getVersion_0) (str (JR/s (str (JR/s (str (JR/s (JR/invoke (JR/scall 'GDGameSoftwareInfo :jm_getInstance_0) :jm_getName_0)) (JR/s (GDGamePCClientInformation/jstatic_PC_DESC)))) (JR/s (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :SPACE)))) (JR/s (JR/invoke (JR/scall 'GDGameSoftwareInfo :jm_getInstance_0) :jm_getVersion_0))) (JR/invoke (JR/scall 'GDGameSoftwareInfo :jm_getInstance_0) :jm_toShortString_0)) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGamePCClientInformation)] (jinit_0 o) o))



