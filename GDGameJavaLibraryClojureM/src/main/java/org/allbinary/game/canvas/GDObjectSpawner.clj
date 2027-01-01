;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
(ns GDObjectSpawner)

(JR/register 'GDObjectSpawner nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :children nil)
  (JR/fdefault this :maximum 0)
  (JR/fdefault this :offsetX 0)
  (JR/fdefault this :offsetY 0)
  (JR/fdefault this :last 0)
  (JR/fdefault this :full false)
  (JR/fdefault this :unlimited false)
  (JR/fdefault this :capacity 0)
  (JR/fdefault this :period 0.0)
  (JR/fdefault this :spawned false)
    (JR/fset this :children (JR/jvm-new java.util.ArrayList))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDObjectSpawner)] (jinit_0 o) o))

    
(defn jm_configure_6 [this p_period p_capacity p_maximum p_offsetX p_offsetY p_unlimited]
  (let [ l_period p_period l_capacity p_capacity l_maximum p_maximum l_offsetX p_offsetX l_offsetY p_offsetY l_unlimited p_unlimited]
        (JR/fset this :period l_period)
        (JR/fset this :capacity l_capacity)
        (JR/fset this :maximum l_maximum)
        (JR/fset this :offsetX l_offsetX)
        (JR/fset this :offsetY l_offsetY)
        (JR/fset this :unlimited l_unlimited)))
(JR/signature 'GDObjectSpawner :jm_configure_6 "DIIIIZ" 'jm_configure_6)

    
(defn jm_capacity_0 [this]
  (let []
        (JR/fget this :capacity)))

    
(defn jm_period_0 [this]
  (let []
        (JR/fget this :period)))

    
(defn jm_active_0 [this]
  (let []
        (JR/invoke (JR/fget this :children) :jm_size_0)))

    
(defn jm_spawn_3 [this p_state p_owner p_target]
  (let [ l_state p_state l_owner p_owner l_target p_target l_now (volatile! nil) l_child (volatile! nil) l_i (volatile! nil)](JR/method
        (JR/fset this :spawned false)
        (vreset! l_now (JR/invoke l_state :jm_sceneTime_0))
        (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :children) :jm_size_0) 1)))
            (JR/jfor false false (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
            (vreset! l_child (JR/invoke (JR/fget this :children) :jm_get_1 @l_i))
            (if (or (JR/invoke @l_child :jm_isDestroyed_0) (not (JR/invoke (JR/fget l_target :instances) :jm_contains_1 @l_child)))
                (do
                (JR/remove-at (JR/fget this :children) (int @l_i))))))
        (if (and (> (JR/fget this :maximum) 0) (>= (JR/invoke (JR/fget this :children) :jm_size_0) (JR/fget this :maximum)))
            (do
            (JR/fset this :full true)
            (JR/jreturn)))
        (if (or (JR/fget this :full) (< @l_now (JR/fget this :last)))
            (do
            (JR/fset this :last @l_now)
            (JR/fset this :full false)))
        (if (or (and (not (JR/fget this :unlimited)) (<= (JR/fget this :capacity) 0)) (<= (double (JR/c2i (unchecked-subtract @l_now (JR/fget this :last)))) (* 1000.0 (JR/fget this :period))))
            (do
            (JR/jreturn)))
        (vreset! l_child (JR/invoke l_target :jm_create_4 l_state (unchecked-int (unchecked-add (JR/invoke (JR/fget l_owner :gdObject) :jm_BoundingBoxCenterX_0) (JR/fget this :offsetX))) (unchecked-int (unchecked-add (JR/invoke (JR/fget l_owner :gdObject) :jm_BoundingBoxCenterY_0) (JR/fget this :offsetY))) (JR/fget (JR/fget l_owner :gdObject) :gdLayerName)))
        (JR/invoke (JR/fget @l_child :linkedGDGameLayerList) :jm_add_1 l_owner)
        (JR/invoke (JR/fget l_owner :linkedGDGameLayerList) :jm_add_1 @l_child)
        (JR/invoke (JR/fget this :children) :jm_add_1 @l_child)
        (if (not (JR/fget this :unlimited))
            (do
            (JR/finc this :capacity -1 :int false)))
        (JR/fset this :last @l_now)
        (JR/fset this :spawned true))))
(JR/signature 'GDObjectSpawner :jm_spawn_3 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_spawn_3)



