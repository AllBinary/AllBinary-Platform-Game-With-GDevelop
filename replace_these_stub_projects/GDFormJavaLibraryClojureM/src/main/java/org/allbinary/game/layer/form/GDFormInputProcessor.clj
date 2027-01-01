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

(ns GDFormInputProcessor)

(JR/register 'GDFormInputProcessor nil '[])

(def jsv_instance (atom nil))
(def jsv_gdForm (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))
(defn jstatic_gdForm [] (JR/ensure-init jclinit-state jclinit) @jsv_gdForm)
(defn jstatic_set_gdForm [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_gdForm v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDFormInputProcessor/jnew_0))
    (reset! jsv_gdForm (GDForm/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDFormInputProcessor)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDFormInputProcessor/jstatic_instance)))

    
(defn jm_append_1 [this p_gdFormInput]
  (let [ l_gdFormInput p_gdFormInput]
        nil))
(JR/signature 'GDFormInputProcessor :jm_append_1 "Lorg/allbinary/game/layer/form/GDFormInput;" 'jm_append_1)

    
(defn jm_open_0 [this]
  (let []
        nil))

    
(defn jm_close_0 [this]
  (let []
        nil))

    
(defn jm_reset_0 [this]
  (let []
        nil))



