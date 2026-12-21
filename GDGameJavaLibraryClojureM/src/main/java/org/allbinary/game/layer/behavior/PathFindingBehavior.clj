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
;; package org.allbinary.game.layer.behavior

(ns PathFindingBehavior)

(JR/register 'PathFindingBehavior 'GDBehavior '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (PathFindingBehavior/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (PathFindingBehavior/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    (GDBehavior/jinit_0 this) (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'PathFindingBehavior)] (jinit_0 o) o))

    
(defn jm_process_3 [this p_gameLayerList p_index p_graphics]
  (let [ l_gameLayerList p_gameLayerList l_index p_index l_graphics p_graphics l_gameLayer (volatile! nil) l_gdObject (volatile! nil)](JR/method
        (vreset! l_gameLayer (JR/invoke l_gameLayerList :jm_get_1 l_index))
        (vreset! l_gdObject (JR/fget @l_gameLayer :gdObject))
        (if (nil? @l_gdObject)
            (do
            (JR/jreturn false)))
        false)))
(JR/signature 'PathFindingBehavior :jm_process_3 "Lorg/allbinary/util/BasicArrayList;ILjavax/microedition/lcdui/Graphics;" 'jm_process_3)

    
(defn jm_setTarget_4 [this p_sourceGameLayer p_targetGameLayer p_x p_y]
  (let [ l_sourceGameLayer p_sourceGameLayer l_targetGameLayer p_targetGameLayer l_x p_x l_y p_y l_pathFindingLayerInterface (volatile! nil)]
        (JR/invoke l_targetGameLayer :jm_setAllBinaryGameLayerManager_1 (JR/fget l_sourceGameLayer :allBinaryGameLayerManagerP))
        (vreset! l_pathFindingLayerInterface l_sourceGameLayer)
        (JR/invoke @l_pathFindingLayerInterface :jm_setTarget_1 l_targetGameLayer)))
(JR/signature 'PathFindingBehavior :jm_setTarget_4 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_setTarget_4)



