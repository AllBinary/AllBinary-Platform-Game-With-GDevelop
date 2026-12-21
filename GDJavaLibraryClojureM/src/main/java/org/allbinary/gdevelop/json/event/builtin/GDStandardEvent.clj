;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDStandardEvent)

(JR/register 'GDStandardEvent 'GDEvent '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :conditionList nil)
  (JR/fdefault this :actionList nil)
  (JR/fdefault this :eventList nil)
    (JR/fset this :conditionList (BasicArrayListD/jnew_0))
    (JR/fset this :actionList (BasicArrayListD/jnew_0))
    (JR/fset this :eventList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_eventFactory (volatile! nil) l_conditionJSONArray (volatile! nil) l_size (volatile! nil) l_nextJSONObject (volatile! nil) l_index (volatile! nil) l_actionJSONArray (volatile! nil) l_eventJSONArray (volatile! nil)]
        (GDEvent/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_eventFactory (JR/scall 'GDEventFactory :jm_getInstance_0))
        (vreset! l_conditionJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :CONDITIIONS)))
        (vreset! l_size (JR/invoke @l_conditionJSONArray :jm_length_0))
        (vreset! l_nextJSONObject nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_conditionJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :conditionList) :jm_add_1 (GDInstruction/jnew_1 @l_nextJSONObject))))
        (vreset! l_actionJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :ACTIONS)))
        (vreset! l_size (JR/invoke @l_actionJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_actionJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :actionList) :jm_add_1 (GDInstruction/jnew_1 @l_nextJSONObject))))
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :EVENTS))
            (do
            (vreset! l_eventJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :EVENTS)))
            (vreset! l_size (JR/invoke @l_eventJSONArray :jm_length_0))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_nextJSONObject (JR/invoke @l_eventJSONArray :jm_getJSONObject_1 @l_index))
                (JR/invoke (JR/fget this :eventList) :jm_add_1 (JR/invoke @l_eventFactory :jm_create_1 @l_nextJSONObject)))))))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDStandardEvent)] (jinit_2 o p_type p_jsonObject) o))



