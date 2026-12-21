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
;; package org.allbinary.game.layout

(ns GDNodes)

(JR/register 'GDNodes nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :runnableList nil)
    (JR/fset this :runnableList (BasicArrayListD/jnew_0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDNodes)] (jinit_0 o) o))

    
(defn jm_process_0 [this]
  (let [ l_gdNode (volatile! nil) l_size2 (volatile! nil) l_index (volatile! nil)]
        (vreset! l_gdNode nil)
        (vreset! l_size2 (JR/invoke (JR/fget this :runnableList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size2) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gdNode (JR/invoke (JR/fget this :runnableList) :jm_get_1 @l_index))
            (JR/invoke (JR/fget @l_gdNode :currentRunnable) :jm_run_0)))))

    
(defn jm_clear_0 [this]
  (let [ l_gdNode (volatile! nil) l_size2 (volatile! nil) l_index (volatile! nil)]
        (vreset! l_gdNode nil)
        (vreset! l_size2 (JR/invoke (JR/fget this :runnableList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size2) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gdNode (JR/invoke (JR/fget this :runnableList) :jm_get_1 @l_index))
            (JR/fset @l_gdNode :currentRunnable (JR/scall 'NullRunnable :jm_getInstance_0))))))



