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
;; package org.allbinary.game.canvas

(ns GDSceneGlobals)

(JR/register 'GDSceneGlobals nil '[])

(def jsv_ACTIVE (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_ACTIVE [] (JR/ensure-init jclinit-state jclinit) @jsv_ACTIVE)
(defn jstatic_set_ACTIVE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_ACTIVE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_ACTIVE (JR/jvm-new java.lang.ThreadLocal))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :instructions nil)
  (JR/fdefault this :anyKeyProcessorArray nil)
  (JR/fdefault this :inputProcessorArray nil)
  (JR/fdefault this :unmappedInputProcessorArray nil)
    (JR/fset this :instructions (GDInstructionState/jnew_0))
    (JR/fset this :anyKeyProcessorArray (JR/anew "Object" 1 1))
    (JR/fset this :inputProcessorArray (JR/anew "Object" 1 (JR/fget (JR/scall 'InputFactory :jm_getInstance_0) :MAX)))
    (JR/fset this :unmappedInputProcessorArray (JR/anew "Object" 1 (JR/fget (JR/scall 'InputFactory :jm_getInstance_0) :MAX)))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSceneGlobals)] (jinit_0 o) o))

    
(defn jm_hasCurrent_0 []
  (let [this nil]
        (some? (JR/invoke (GDSceneGlobals/jstatic_ACTIVE) :jm_get_0))))

    
(defn jm_deactivate_0 [this]
  (let []
        (if (JR/eq (JR/invoke (GDSceneGlobals/jstatic_ACTIVE) :jm_get_0) this)
            (do
            (JR/invoke (GDSceneGlobals/jstatic_ACTIVE) :jm_remove_0)))))

    
(defn jm_current_0 []
  (let [this nil l_globals (volatile! nil)]
        (vreset! l_globals (JR/invoke (GDSceneGlobals/jstatic_ACTIVE) :jm_get_0))
        (if (nil? @l_globals)
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalStateException "No active GDevelop scene"))))
        @l_globals))

    
(defn jm_activate_0 [this]
  (let []
        (JR/invoke (GDSceneGlobals/jstatic_ACTIVE) :jm_set_1 this)))


;; Public field names match the named children in a GDevelop coordinate array. 
(ns GDSceneGlobals_VariablePoint)

(JR/register 'GDSceneGlobals_VariablePoint nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :X 0.0)
  (JR/fdefault this :Y 0.0)
  this)

        
(defn jinit_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
    nil (jinitfields this)
            (JR/fset this :X l_x)
            (JR/fset this :Y l_y))
  this)

(defn jnew_2 [p_x p_y ]
  (let [o (JR/alloc 'GDSceneGlobals_VariablePoint)] (jinit_2 o p_x p_y) o))



