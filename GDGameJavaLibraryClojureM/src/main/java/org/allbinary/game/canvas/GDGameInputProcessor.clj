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

(ns GDGameInputProcessor)

(JR/register 'GDGameInputProcessor nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :gameInputStrings nil)
  (JR/fdefault this :gameKeyEventList nil)
  (JR/fdefault this :removalGameKeyEventList nil)
  (JR/fdefault this :keyEventList nil)
  (JR/fdefault this :removalKeyEventList nil)
  (JR/fdefault this :playerGameInput nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :gameInputStrings (JR/scall 'GameInputStrings :jm_getInstance_0))
    (JR/fset this :gameKeyEventList (BasicArrayListD/jnew_0))
    (JR/fset this :removalGameKeyEventList (BasicArrayListD/jnew_0))
    (JR/fset this :keyEventList (BasicArrayListD/jnew_0))
    (JR/fset this :removalKeyEventList (BasicArrayListD/jnew_0))
    (JR/fset this :playerGameInput (PlayerInput/jnew_5 (JR/fget this :keyEventList) (JR/fget this :removalKeyEventList) (JR/fget this :gameKeyEventList) (JR/fget this :removalGameKeyEventList) 0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameInputProcessor)] (jinit_0 o) o))

    
(defn jm_process_2 [this p_allbinaryLayerManager p_specialAnimation]
  (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_specialAnimation p_specialAnimation l_globals (volatile! nil) l_gameKeyEvent (volatile! nil) l_size (volatile! nil) l_index (volatile! nil) l_size2 (volatile! nil) l_keyAsInteger (volatile! nil) l_size3 (volatile! nil) l_size4 (volatile! nil)](JR/method
        (if (JR/eq l_specialAnimation (JR/scall 'SpecialAnimation :jm_getInstance_0))
            (do
            (JR/jreturn)))
        (vreset! l_globals (JR/invoke l_specialAnimation :jm_getGlobals_0))
        (vreset! l_gameKeyEvent nil)
        (vreset! l_size (JR/invoke (JR/fget this :gameKeyEventList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameKeyEvent (JR/invoke (JR/fget this :gameKeyEventList) :jm_get_1 @l_index))
            (JR/invoke (JR/aget* (JR/fget @l_globals :inputProcessorArray) (JR/invoke @l_gameKeyEvent :jm_getKey_0)) :jm_processEvent_2 l_allbinaryLayerManager @l_gameKeyEvent)))
        (vreset! l_size2 (JR/invoke (JR/fget this :removalGameKeyEventList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size2) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameKeyEvent (JR/invoke (JR/fget this :removalGameKeyEventList) :jm_get_1 @l_index))
            (JR/invoke (JR/aget* (JR/fget @l_globals :inputProcessorArray) (JR/invoke @l_gameKeyEvent :jm_getKey_0)) :jm_processReleasedEvent_2 l_allbinaryLayerManager @l_gameKeyEvent)))
        (vreset! l_keyAsInteger nil)
        (vreset! l_size3 (JR/invoke (JR/fget this :keyEventList) :jm_size_0))
        (if (> @l_size3 0)
            (do
            (vreset! l_keyAsInteger (JR/invoke (JR/fget this :keyEventList) :jm_get_1 0))
            (JR/invoke (JR/aget* (JR/fget @l_globals :anyKeyProcessorArray) 0) :jm_process_2 l_allbinaryLayerManager @l_keyAsInteger)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size3) (do (JR/vinc l_index 1 :int false))
            (vreset! l_keyAsInteger (JR/invoke (JR/fget this :keyEventList) :jm_get_1 @l_index))
            (JR/invoke (JR/aget* (JR/fget @l_globals :unmappedInputProcessorArray) (JR/invoke @l_keyAsInteger :jm_intValue_0)) :jm_process_2 l_allbinaryLayerManager @l_keyAsInteger)))
        (vreset! l_size4 (JR/invoke (JR/fget this :removalKeyEventList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size4) (do (JR/vinc l_index 1 :int false))
            (vreset! l_keyAsInteger (JR/invoke (JR/fget this :removalKeyEventList) :jm_get_1 @l_index))
            (JR/invoke (JR/aget* (JR/fget @l_globals :unmappedInputProcessorArray) (JR/invoke @l_keyAsInteger :jm_intValue_0)) :jm_processReleased_2 l_allbinaryLayerManager @l_keyAsInteger)))
        (JR/invoke this :jm_processInput_1 l_allbinaryLayerManager))))
(JR/signature 'GDGameInputProcessor :jm_process_2 "Lorg/allbinary/layer/AllBinaryLayerManager;Lorg/allbinary/animation/Animation;" 'jm_process_2)

    
(defn jm_processInput_1 [this p_allbinaryLayerManager]
  (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_commonStrings (volatile! nil) l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget this :playerGameInput) :jm_update_0))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget @l_commonStrings :EXCEPTION) this (JR/fget (JR/fget this :gameInputStrings) :PROCESS_INPUT))) :else (throw jt)))))))
(JR/signature 'GDGameInputProcessor :jm_processInput_1 "Lorg/allbinary/layer/AllBinaryLayerManager;" 'jm_processInput_1)

    
(defn jm_getPlayerGameInput_0 [this]
  (let []
        (JR/fget this :playerGameInput)))

    
(defn jm_getGameKeyEventList_0 [this]
  (let []
        (JR/fget this :gameKeyEventList)))



