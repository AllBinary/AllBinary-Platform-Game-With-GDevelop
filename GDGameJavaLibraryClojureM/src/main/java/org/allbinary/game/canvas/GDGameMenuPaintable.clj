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

(ns GDGameMenuPaintable)

(JR/register 'GDGameMenuPaintable 'GameScrollMenuPaintable '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_1 [this p_paintable]
  (let [ l_paintable p_paintable]
        (GameScrollMenuPaintable/jinit_4 this (MainGameDemoStatePaintable/jnew_2 (JR/scall 'OwnershipPaintable :jm_getInstance_0) l_paintable) (JR/scall 'OwnershipPaintable :jm_getInstance_0) (JR/scall 'GDGameHelpPaintable :jm_getInstance_0) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :YELLOW)) (jinitfields this))
  this)

(defn jnew_1 [p_paintable ]
  (let [o (JR/alloc 'GDGameMenuPaintable)] (jinit_1 o p_paintable) o))



