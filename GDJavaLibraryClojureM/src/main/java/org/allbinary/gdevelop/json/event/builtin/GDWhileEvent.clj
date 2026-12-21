;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDWhileEvent)

(JR/register 'GDWhileEvent 'GDStandardEvent '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :whileConditionInstructionList nil)
  (JR/fdefault this :infiniteLoopWarning false)
  (JR/fdefault this :justCreatedByTheUser false)
    (JR/fset this :whileConditionInstructionList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_whileConditionJSONArray (volatile! nil) l_size (volatile! nil) l_nextJSONObject (volatile! nil) l_index (volatile! nil)]
        (GDStandardEvent/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :justCreatedByTheUser false)
        (JR/fset this :infiniteLoopWarning (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :INFINITE_LOOP_WARNING)))
        (vreset! l_whileConditionJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :WHILE_CONDITIONS)))
        (vreset! l_size (JR/invoke @l_whileConditionJSONArray :jm_length_0))
        (vreset! l_nextJSONObject nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_whileConditionJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :whileConditionInstructionList) :jm_add_1 (GDInstruction/jnew_1 @l_nextJSONObject)))))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDWhileEvent)] (jinit_2 o p_type p_jsonObject) o))



