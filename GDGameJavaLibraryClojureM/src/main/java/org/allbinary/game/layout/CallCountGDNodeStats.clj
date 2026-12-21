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

(ns CallCountGDNodeStats)

(JR/register 'CallCountGDNodeStats nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :TOTAL_CALLS nil)
  (JR/fdefault this :SIZE 0)
  (JR/fdefault this :totalCalls nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :TOTAL_CALLS "total calls: ")
    (JR/fset this :SIZE 16)
    (JR/fset this :totalCalls (JR/anew "LONG" 2 (JR/fget this :SIZE) 15000))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'CallCountGDNodeStats)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (let [ l_index (volatile! nil) l_index2 (volatile! nil)]
        (do (vreset! l_index2 0)
            (JR/jfor false false (< @l_index2 (JR/fget this :SIZE)) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index 15000) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* (JR/fget this :totalCalls) @l_index2) @l_index 0)))))))

    
(defn jm_push_2 [this p_index p_name]
  (let [ l_index p_index l_name p_name]
        (JR/ainc (JR/aget* (JR/fget this :totalCalls) l_index) l_name 1 :any false)))
(JR/signature 'CallCountGDNodeStats :jm_push_2 "II" 'jm_push_2)

    
(defn jm_log_1 [this p_stringBuilder]
  (let [ l_stringBuilder p_stringBuilder l_commonStrings (volatile! nil) l_commonSeps (volatile! nil) l_index2 (volatile! nil) l_index (volatile! nil)]
        (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (JR/invoke l_stringBuilder :jm_delete_2 0 (JR/invoke l_stringBuilder :jm_length_0))
        (JR/invoke l_stringBuilder :jm_append_1 (JR/fget this :TOTAL_CALLS))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/fget this :SIZE)) (do (JR/vinc l_index 1 :int false))
            (do (vreset! l_index2 0)
                (JR/jfor false false (< @l_index2 15000) (do (JR/vinc l_index2 1 :int false))
                (if (> (JR/aget* (JR/aget* (JR/fget this :totalCalls) @l_index) @l_index2) 20)
                    (do
                    (JR/invoke l_stringBuilder :jm_appendint_1 @l_index)
                    (JR/invoke l_stringBuilder :jm_append_1 (JR/fget @l_commonSeps :COLON))
                    (JR/invoke l_stringBuilder :jm_appendint_1 @l_index2)
                    (JR/invoke l_stringBuilder :jm_append_1 (JR/fget @l_commonSeps :COLON))
                    (JR/invoke l_stringBuilder :jm_appendlong_1 (long (JR/c2i (JR/aget* (JR/aget* (JR/fget this :totalCalls) @l_index) @l_index2))))))))))
        (JR/invoke l_stringBuilder :jm_append_1 (JR/fget @l_commonSeps :NEW_LINE))
        (if (> (JR/invoke l_stringBuilder :jm_length_0) (unchecked-int (unchecked-add (JR/slength (JR/fget this :TOTAL_CALLS)) 1)))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/to-string-of l_stringBuilder) this (JR/fget @l_commonStrings :PROCESS))))))
(JR/signature 'CallCountGDNodeStats :jm_log_1 "Lorg/allbinary/logic/string/StringMaker;" 'jm_log_1)



