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
;; package org.allbinary.game.input

(ns GDRGameInputProcessor)

(JR/register 'GDRGameInputProcessor 'GameInputProcessor '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :releasedGameInputProcessor nil)
    (JR/fset this :releasedGameInputProcessor (JR/scall 'GameInputProcessor :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (GameInputProcessor/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRGameInputProcessor)] (jinit_0 o) o))

    
(defn jm_processReleasedEvent_2 [this p_allbinaryLayerManager p_gameKeyEvent]
  (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
        nil))
(JR/signature 'GDRGameInputProcessor :jm_processReleasedEvent_2 "Lorg/allbinary/layer/AllBinaryLayerManager;Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_processReleasedEvent_2)



