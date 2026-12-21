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
;; package org.allbinary.game.input

(ns PlayerInput)

(JR/register 'PlayerInput 'PlayerGameInput '[DownKeyEventListenerInterface UpKeyEventListenerInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :keyEventList nil)
  (JR/fdefault this :removalKeyEventList nil)
  this)

    
(defn jinit_5 [this p_keyEventList p_removalKeyEventList p_gameKeyEventList p_removalGameKeyEventList p_playerInputId]
  (let [ l_keyEventList p_keyEventList l_removalKeyEventList p_removalKeyEventList l_gameKeyEventList p_gameKeyEventList l_removalGameKeyEventList p_removalGameKeyEventList l_playerInputId p_playerInputId]
        (PlayerGameInput/jinit_3 this l_gameKeyEventList l_removalGameKeyEventList l_playerInputId) (jinitfields this)
        (JR/fset this :keyEventList l_keyEventList)
        (JR/fset this :removalKeyEventList l_removalKeyEventList))
  this)

(defn jnew_5 [p_keyEventList p_removalKeyEventList p_gameKeyEventList p_removalGameKeyEventList p_playerInputId ]
  (let [o (JR/alloc 'PlayerInput)] (jinit_5 o p_keyEventList p_removalKeyEventList p_gameKeyEventList p_removalGameKeyEventList p_playerInputId) o))

    
(defn jm_onDownKey_1 [this p_keyInteger]
  (locking this (let [ l_keyInteger p_keyInteger]
        (if (> (JR/invoke l_keyInteger :jm_intValue_0) 0)
            (do
            (JR/invoke this :jm_addKey_1 l_keyInteger))
            (do
            nil)))))
(JR/signature 'PlayerInput :jm_onDownKey_1 "Ljava/lang/Integer;" 'jm_onDownKey_1)

    
(defn jm_onUpKeyEvent_1 [this p_keyInteger]
  (locking this (let [ l_keyInteger p_keyInteger]
        (if (> (JR/invoke l_keyInteger :jm_intValue_0) 0)
            (do
            (JR/invoke this :jm_addKeyForRemoval_1 l_keyInteger))
            (do
            nil)))))
(JR/signature 'PlayerInput :jm_onUpKeyEvent_1 "Ljava/lang/Integer;" 'jm_onUpKeyEvent_1)

    
(defn jm_addKey_1 [this p_keyInteger]
  (locking this (let [ l_keyInteger p_keyInteger](JR/method
        (if (and (JR/fget this :isRemoveDuplicateKeyPresses) (JR/invoke (JR/fget this :keyEventList) :jm_contains_1 l_keyInteger))
            (do
            (JR/jreturn)))
        (if (some? l_keyInteger)
            (do
            (JR/invoke (JR/fget this :keyEventList) :jm_add_1 l_keyInteger))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "Danger Passed Null KeyEvent" this (JR/fget (JR/fget this :commonStrings) :ADD))))))))
(JR/signature 'PlayerInput :jm_addKey_1 "Ljava/lang/Integer;" 'jm_addKey_1)

    
(defn jm_addKeyForRemoval_1 [this p_keyInteger]
  (locking this (let [ l_keyInteger p_keyInteger]
        (JR/invoke (JR/fget this :removalKeyEventList) :jm_add_1 l_keyInteger))))
(JR/signature 'PlayerInput :jm_addKeyForRemoval_1 "Ljava/lang/Integer;" 'jm_addKeyForRemoval_1)

    
(defn jm_isKeyForRemoval_1 [this p_keyInteger]
  (locking this (let [ l_keyInteger p_keyInteger]
        (JR/invoke (JR/fget this :removalKeyEventList) :jm_contains_1 l_keyInteger))))
(JR/signature 'PlayerInput :jm_isKeyForRemoval_1 "Ljava/lang/Integer;" 'jm_isKeyForRemoval_1)

    
(defn jm_clear_0 [this]
  (locking this (let []
        (JR/invoke-super 'PlayerGameInput this :jm_clear_0)
        (JR/invoke (JR/fget this :keyEventList) :jm_clear_0))))

    
(defn jm_removeNonAIInputGameKeyEvents_0 [this]
  (locking this (let [ l_list (volatile! nil) l_index (volatile! nil)]
        (JR/invoke-super 'PlayerGameInput this :jm_removeNonAIInputGameKeyEvents_0)
        (vreset! l_list (JR/fget this :keyEventList))
        (do (vreset! l_index (JR/invoke @l_list :jm_size_0))
            (JR/jfor false false (>= (JR/vinc l_index -1 :int false) 0) (do )
            (JR/invoke @l_list :jm_removeAt_1 @l_index))))))

    
(defn jm_update_0 [this]
  (locking this (let [ l_removeList (volatile! nil) l_list (volatile! nil) l_size (volatile! nil) l_anyType (volatile! nil) l_index2 (volatile! nil) l_index (volatile! nil)]
        (JR/invoke-super 'PlayerGameInput this :jm_update_0)
        (vreset! l_removeList (JR/fget this :removalKeyEventList))
        (vreset! l_list (JR/fget this :keyEventList))
        (vreset! l_size (JR/invoke @l_removeList :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_anyType (JR/aget* (JR/fget @l_removeList :objectArray) @l_index))
            (do (vreset! l_index2 (JR/invoke @l_list :jm_size_0))
                (JR/jfor false false (>= (JR/vinc l_index2 -1 :int false) 0) (do )
                (if (JR/eq (JR/aget* (JR/fget @l_list :objectArray) @l_index2) @l_anyType)
                    (do
                    (JR/invoke @l_list :jm_removeAt_1 @l_index2)))))))
        (JR/invoke @l_removeList :jm_clear_0))))



