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
;; package org.allbinary.game.layout

(ns GDObjectStrings)

(JR/register 'GDObjectStrings nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDObjectStrings/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :GDOBJECT nil)
  (JR/fdefault this :NAME nil)
  (JR/fdefault this :GD_GAME_LAYER_WAS_NULL nil)
  (JR/fdefault this :CALLING_GDNODE nil)
    (JR/fset this :GDOBJECT "GDObject")
    (JR/fset this :NAME "name")
    (JR/fset this :GD_GAME_LAYER_WAS_NULL "GDGameLayer was null")
    (JR/fset this :CALLING_GDNODE " calling GDNode: ")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDObjectStrings)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDObjectStrings/jstatic_instance)))



