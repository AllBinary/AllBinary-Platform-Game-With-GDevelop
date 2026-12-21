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

(ns GDGameInputMappingHelpPaintable)

(JR/register 'GDGameInputMappingHelpPaintable 'InputMappingHelpPaintable '[AnimationInterface])

(def jsv_SINGLETON (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_SINGLETON [] (JR/ensure-init jclinit-state jclinit) @jsv_SINGLETON)
(defn jstatic_set_SINGLETON [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SINGLETON v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_SINGLETON (GDGameInputMappingHelpPaintable/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDGameInputMappingHelpPaintable/jstatic_SINGLETON)))

    
(defn jinit_0 [this]
  (let []
        (InputMappingHelpPaintable/jinit_3 this (JR/invoke (JR/scall 'GDGameGameInputMappingFactory :jm_getInstance_0) :jm_get_0) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :BLACK) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :YELLOW)) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameInputMappingHelpPaintable)] (jinit_0 o) o))

    
(defn jm_paintXY_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y]
        nil))
(JR/signature 'GDGameInputMappingHelpPaintable :jm_paintXY_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paintXY_3)

    
(defn jm_paintThreedXYZ_4 [this p_graphics p_x p_y p_z]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_z p_z]
        nil))
(JR/signature 'GDGameInputMappingHelpPaintable :jm_paintThreedXYZ_4 "Ljavax/microedition/lcdui/Graphics;III" 'jm_paintThreedXYZ_4)

    
(defn jm_nextFrame_0 [this]
  (let []
        nil))



