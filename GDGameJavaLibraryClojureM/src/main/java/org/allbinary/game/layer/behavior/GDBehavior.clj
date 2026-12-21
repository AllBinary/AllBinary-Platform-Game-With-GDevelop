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
;; package org.allbinary.game.layer.behavior

(ns GDBehavior)

(JR/register 'GDBehavior nil '[])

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
  (let [o (JR/alloc 'GDBehavior)] (jinit_0 o) o))

    
(defn jm_process_3 [this p_gameLayerList p_index p_graphics]
  (let [ l_gameLayerList p_gameLayerList l_index p_index l_graphics p_graphics]
        false))
(JR/signature 'GDBehavior :jm_process_3 "Lorg/allbinary/util/BasicArrayList;ILjavax/microedition/lcdui/Graphics;" 'jm_process_3)



