# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)

# Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
# Java class GDObjectSpawner
(var jproto nil)
(var jnew_0 nil)
(var jm_configure nil)
(var jm_capacity nil)
(var jm_period nil)
(var jm_active nil)
(var jm_spawn nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDObjectSpawner" :jname "org.allbinary.game.canvas.GDObjectSpawner" :f_children nil :f_maximum 0 :f_offsetX 0 :f_offsetY 0 :f_last 0 :f_full false :f_unlimited false :f_capacity 0 :f_period 0.0 :f_spawned false} jproto))
    (put this :f_children (ArrayList/jnew_0))
    
    
    
    
    
    
    
    
    
    this))

    
(set jm_configure (fn jm_configure [this _period _capacity _maximum _offsetX _offsetY _unlimited]
        (set (this :f_period) _period)
        (set (this :f_capacity) _capacity)
        (set (this :f_maximum) _maximum)
        (set (this :f_offsetX) _offsetX)
        (set (this :f_offsetY) _offsetY)
        (set (this :f_unlimited) _unlimited)))
    
(set jm_capacity (fn jm_capacity [this]
        (this :f_capacity)))
    
(set jm_period (fn jm_period [this]
        (this :f_period)))
    
(set jm_active (fn jm_active [this]
        (JR/invoke (this :f_children) :jm_size)))
    
(set jm_spawn (fn jm_spawn [this _state _owner _target]
    (label jreturn
        (set (this :f_spawned) false)
        (var _now (JR/invoke _state :jm_sceneTime))
        (do
            (var _i (JR/i32 (- (JR/invoke (this :f_children) :jm_size) 1)))
            (while (>= (let [jv _i] jv) 0)
                (do
            (var _child (JR/invoke (this :f_children) :jm_get _i))
            (if (or (JR/invoke _child :jm_isDestroyed) (not (JR/invoke (_target :f_instances) :jm_contains _child)))
                (do
                (JR/invoke (this :f_children) :jm_remove _i))))
                (do (set _i (JR/i32 (- _i 1))))))
        (if (and (> (this :f_maximum) 0) (>= (JR/invoke (this :f_children) :jm_size) (this :f_maximum)))
            (do
            (set (this :f_full) true)
            (return jreturn)))
        (if (or (this :f_full) (JR/llt _now (this :f_last)))
            (do
            (set (this :f_last) _now)
            (set (this :f_full) false)))
        (if (or (and (not (this :f_unlimited)) (<= (this :f_capacity) 0)) (<= (JR/l2d (JR/lsub _now (this :f_last))) (* 1000 (this :f_period))))
            (do
            (return jreturn)))
        (var _child (JR/invoke _target :jm_create _state (JR/i32 (+ (JR/invoke (_owner :f_gdObject) :jm_BoundingBoxCenterX) (this :f_offsetX))) (JR/i32 (+ (JR/invoke (_owner :f_gdObject) :jm_BoundingBoxCenterY) (this :f_offsetY))) ((_owner :f_gdObject) :f_gdLayerName)))
        (JR/invoke (_child :f_linkedGDGameLayerList) :jm_add _owner)
        (JR/invoke (_owner :f_linkedGDGameLayerList) :jm_add _child)
        (JR/invoke (this :f_children) :jm_add _child)
        (if (not (this :f_unlimited))
            (do
            (set (this :f_capacity) (JR/i32 (- (this :f_capacity) 1)))))
        (set (this :f_last) _now)
        (set (this :f_spawned) true))))

(set jproto @{:java-type "GDObjectSpawner" :java-interfaces [] :jm_configure jm_configure :jm_configure_6 jm_configure :jm_capacity jm_capacity :jm_capacity_0 jm_capacity :jm_period jm_period :jm_period_0 jm_period :jm_active jm_active :jm_active_0 jm_active :jm_spawn jm_spawn :types_jm_spawn_3 ["Any" "GDInstructionState" "GDGameLayer" "GDExtensionObjectList" ]  :jm_spawn_3 jm_spawn})


