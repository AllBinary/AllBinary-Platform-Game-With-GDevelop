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

(ns GDBehaviorUtil)

(JR/register 'GDBehaviorUtil nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDBehaviorUtil/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :PATHFINDING_BEHAVIOR_INDEX 0)
  (JR/fdefault this :DRAGGABLE_BEHAVIOR_INDEX 0)
  (JR/fdefault this :PHYSICS2_BEHAVIOR_INDEX 0)
  (JR/fdefault this :TOPDOWNMOVEMENT_BEHAVIOR_INDEX 0)
  (JR/fdefault this :SPRITEPROJECTION_BEHAVIOR_INDEX 0)
  (JR/fdefault this :MAX 0)
    (JR/fset this :PATHFINDING_BEHAVIOR_INDEX 0)
    (JR/fset this :DRAGGABLE_BEHAVIOR_INDEX 1)
    (JR/fset this :PHYSICS2_BEHAVIOR_INDEX 2)
    (JR/fset this :TOPDOWNMOVEMENT_BEHAVIOR_INDEX (unchecked-int (unchecked-add (JR/fget this :PHYSICS2_BEHAVIOR_INDEX) 1)))
    (JR/fset this :SPRITEPROJECTION_BEHAVIOR_INDEX (unchecked-int (unchecked-add (JR/fget this :TOPDOWNMOVEMENT_BEHAVIOR_INDEX) 1)))
    (JR/fset this :MAX (unchecked-int (unchecked-add (JR/fget this :SPRITEPROJECTION_BEHAVIOR_INDEX) 1)))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDBehaviorUtil)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDBehaviorUtil/jstatic_instance)))

    
(defn jm_getInstance_1 [this p_index]
  (let [ l_index p_index]
        (if (== l_index (JR/fget this :PATHFINDING_BEHAVIOR_INDEX))
            (do
            (JR/scall 'PathFindingBehavior :jm_getInstance_0))
            (if (== l_index (JR/fget this :DRAGGABLE_BEHAVIOR_INDEX))
            (do
            (JR/scall 'DraggableBehavior :jm_getInstance_0))
            (do
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException)))))))
(JR/signature 'GDBehaviorUtil :jm_getInstance_1 "I" 'jm_getInstance_1)



