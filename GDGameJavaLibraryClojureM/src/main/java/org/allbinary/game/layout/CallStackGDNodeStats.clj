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

(ns CallStackGDNodeStats)

(JR/register 'CallStackGDNodeStats nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :SIZE 0)
  (JR/fdefault this :callStack nil)
  (JR/fdefault this :total 0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :SIZE 16)
    (JR/fset this :callStack (JR/anew "INT" 2 (JR/fget this :SIZE) 6000))
    (JR/fset this :total 0)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'CallStackGDNodeStats)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (let [ l_index (volatile! nil) l_index2 (volatile! nil)]
        (do (vreset! l_index2 0)
            (JR/jfor false false (< @l_index2 (JR/fget this :SIZE)) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index (JR/fget this :total)) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* (JR/fget this :callStack) @l_index2) @l_index 0)))))
        (JR/fset this :total 0)))

    
(defn jm_push_2 [this p_index p_name]
  (let [ l_index p_index l_name p_name]
        (JR/aset* (JR/aget* (JR/fget this :callStack) l_index) (JR/finc this :total 1 :int true) l_name)))
(JR/signature 'CallStackGDNodeStats :jm_push_2 "II" 'jm_push_2)

    
(defn jm_log_2 [this p_stringBuilder p_anyType]
  (let [ l_stringBuilder p_stringBuilder l_anyType p_anyType l_commonStrings (volatile! nil) l_commonSeps (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (JR/invoke l_stringBuilder :jm_delete_2 0 (JR/invoke l_stringBuilder :jm_length_0))
        (do (vreset! l_index2 0)
            (JR/jfor false false (< @l_index2 (JR/fget this :total)) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index (JR/fget this :SIZE)) (do (JR/vinc l_index 1 :int false))
                (if (not (JR/eq (JR/aget* (JR/aget* (JR/fget this :callStack) @l_index) @l_index2) 0))
                    (do
                    (JR/invoke l_stringBuilder :jm_appendint_1 @l_index2)
                    (JR/invoke l_stringBuilder :jm_append_1 (JR/fget @l_commonSeps :COLON))
                    (JR/invoke l_stringBuilder :jm_appendint_1 @l_index)
                    (JR/invoke l_stringBuilder :jm_append_1 (JR/fget @l_commonSeps :COLON))
                    (JR/invoke l_stringBuilder :jm_appendint_1 (JR/i32 (JR/aget* (JR/aget* (JR/fget this :callStack) @l_index) @l_index2)))
                    (JR/invoke l_stringBuilder :jm_append_1 (JR/fget @l_commonSeps :SEMICOLON))
                    (if (> (JR/invoke l_stringBuilder :jm_length_0) 256)
                        (do
                        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/to-string-of l_stringBuilder) l_anyType (JR/fget @l_commonStrings :PROCESS))
                        (JR/invoke l_stringBuilder :jm_delete_2 0 (JR/invoke l_stringBuilder :jm_length_0))))))))))
        (if (> (JR/invoke l_stringBuilder :jm_length_0) 0)
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/to-string-of l_stringBuilder) l_anyType (JR/fget @l_commonStrings :PROCESS))))))
(JR/signature 'CallStackGDNodeStats :jm_log_2 "Lorg/allbinary/logic/string/StringMaker;Ljava/lang/Object;" 'jm_log_2)



