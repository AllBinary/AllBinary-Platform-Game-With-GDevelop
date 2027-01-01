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

(def jsv_LETTER_SCENES (atom nil))
(def jsv_NO_LETTERS (atom nil))
(def jsv_activeLetters (atom nil))
(def jsv_boundLetters (atom 0))
(def jsv_SPACE (atom nil))
(def jsv_CONTROL (atom nil))
(def jsv_RETURN (atom nil))
(def jsv_DIGITS (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_LETTER_SCENES [] (JR/ensure-init jclinit-state jclinit) @jsv_LETTER_SCENES)
(defn jstatic_set_LETTER_SCENES [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_LETTER_SCENES v))
(defn jstatic_NO_LETTERS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_LETTERS)
(defn jstatic_set_NO_LETTERS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_LETTERS v))
(defn jstatic_activeLetters [] (JR/ensure-init jclinit-state jclinit) @jsv_activeLetters)
(defn jstatic_set_activeLetters [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_activeLetters v))
(defn jstatic_boundLetters [] (JR/ensure-init jclinit-state jclinit) @jsv_boundLetters)
(defn jstatic_set_boundLetters [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_boundLetters v))
(defn jstatic_SPACE [] (JR/ensure-init jclinit-state jclinit) @jsv_SPACE)
(defn jstatic_set_SPACE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SPACE v))
(defn jstatic_CONTROL [] (JR/ensure-init jclinit-state jclinit) @jsv_CONTROL)
(defn jstatic_set_CONTROL [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_CONTROL v))
(defn jstatic_RETURN [] (JR/ensure-init jclinit-state jclinit) @jsv_RETURN)
(defn jstatic_set_RETURN [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_RETURN v))
(defn jstatic_DIGITS [] (JR/ensure-init jclinit-state jclinit) @jsv_DIGITS)
(defn jstatic_set_DIGITS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_DIGITS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_LETTER_SCENES (JR/jvm-new java.util.WeakHashMap))
    (reset! jsv_NO_LETTERS (JR/jvm-new java.util.concurrent.ConcurrentLinkedQueue))
    (reset! jsv_activeLetters (GDGameInputProcessor/jstatic_NO_LETTERS))
    (reset! jsv_SPACE (GDGameInputProcessor_PhysicalKey/jnew_1 32))
    (reset! jsv_CONTROL (GDGameInputProcessor_PhysicalKey/jnew_1 17))
    (reset! jsv_RETURN (GDGameInputProcessor_PhysicalKey/jnew_1 (JR/sget 'Canvas "KEY_NUM0")))
    (reset! jsv_DIGITS (GDGameInputProcessor/jm_createDigitKeys_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :gameInputStrings nil)
  (JR/fdefault this :heldLetters nil)
  (JR/fdefault this :currentLetters nil)
  (JR/fdefault this :digitEvents nil)
  (JR/fdefault this :physicalSpace nil)
  (JR/fdefault this :physicalControl nil)
  (JR/fdefault this :gameKeyEventList nil)
  (JR/fdefault this :removalGameKeyEventList nil)
  (JR/fdefault this :keyEventList nil)
  (JR/fdefault this :removalKeyEventList nil)
  (JR/fdefault this :playerGameInput nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :gameInputStrings (JR/scall 'GameInputStrings :jm_getInstance_0))
    (JR/fset this :heldLetters (JR/anew "BOOLEAN" 1 26))
    (JR/fset this :currentLetters (GDGameInputProcessor/jstatic_NO_LETTERS))
    (JR/fset this :digitEvents (GDGameInputProcessor/jm_createDigitEvents_0 this))
    (JR/fset this :physicalSpace (JR/scall 'GameKeyEvent :jm_createEvent_3 this 0 (JR/fget (GDGameInputProcessor/jstatic_SPACE) :code)))
    (JR/fset this :physicalControl (JR/scall 'GameKeyEvent :jm_createEvent_3 this 0 (JR/fget (GDGameInputProcessor/jstatic_CONTROL) :code)))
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

    
(defn jm_enqueueBoundLetter_2 [p_letter p_down]
  (let [this nil l_letter p_letter l_down p_down](JR/method
        (if (or (or (< l_letter (JR/c2i \A)) (> l_letter (JR/c2i \Z))) (== (bit-and (GDGameInputProcessor/jstatic_boundLetters) (JR/ishl 1 (unchecked-int (unchecked-subtract l_letter (JR/c2i \A))))) 0))
            (do
            (JR/jreturn false)))
        (GDGameInputProcessor/jm_enqueueLetter_2 l_letter l_down))))

    
(defn jm_registerLetterInput_1 [p_scene]
  (let [this nil l_scene p_scene]
        (locking (GDGameInputProcessor/jstatic_LETTER_SCENES)
            (if (not (JR/invoke (GDGameInputProcessor/jstatic_LETTER_SCENES) :jm_containsKey_1 l_scene))
                (do
                (JR/invoke (GDGameInputProcessor/jstatic_LETTER_SCENES) :jm_put_2 l_scene (JR/jvm-new java.util.concurrent.ConcurrentLinkedQueue)))))))

    
(defn jm_enqueueLetter_2 [p_letter p_down]
  (let [this nil l_letter p_letter l_down p_down l_events (volatile! nil)](JR/method
        (vreset! l_events (GDGameInputProcessor/jstatic_activeLetters))
        (if (or (or (JR/eq @l_events (GDGameInputProcessor/jstatic_NO_LETTERS)) (< l_letter (JR/c2i \A))) (> l_letter (JR/c2i \Z)))
            (do
            (JR/jreturn false)))
        (JR/invoke @l_events :jm_offer_1 (if l_down l_letter (unchecked-int (unchecked-negate (JR/c2i l_letter)))))
        true)))

    
(defn jm_processLetters_2 [this p_globals p_manager]
  (let [ l_globals p_globals l_manager p_manager l_events (volatile! nil) l_polled (volatile! nil) l_key (volatile! nil) l_i (volatile! nil) l_edge (volatile! nil) l_letter (volatile! nil) l_bindings (volatile! nil) l_code (volatile! nil) l_released (volatile! nil)](JR/method
        (vreset! l_events nil)
        (vreset! l_polled (JR/invoke (JR/fget l_globals :instructions) :jm_polledLetterMask_0))
        (locking (GDGameInputProcessor/jstatic_LETTER_SCENES)
            (if (and (not (== @l_polled 0)) (not (JR/invoke (GDGameInputProcessor/jstatic_LETTER_SCENES) :jm_containsKey_1 l_globals)))
                (do
                (GDGameInputProcessor/jm_registerLetterInput_1 l_globals)))
            (if (not (JR/invoke (GDGameInputProcessor/jstatic_LETTER_SCENES) :jm_containsKey_1 l_globals))
                (do
                (do (vreset! l_key (JR/c2i \a))
                    (JR/jfor true false (and (<= @l_key (JR/c2i \z)) (< @l_key (JR/alen (JR/fget l_globals :inputProcessorArray)))) (do (JR/vinc l_key 1 :int false))
                    (if (JR/instance-of (JR/aget* (JR/fget l_globals :inputProcessorArray) @l_key) 'GDRGameInputProcessor)
                        (do
                        (GDGameInputProcessor/jm_registerLetterInput_1 l_globals)
                        (JR/jbreak)))))))
            (vreset! l_events (JR/invoke (GDGameInputProcessor/jstatic_LETTER_SCENES) :jm_getOrDefault_2 l_globals (GDGameInputProcessor/jstatic_NO_LETTERS))))
        (if (not (JR/eq (JR/fget this :currentLetters) @l_events))
            (do
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/alen (JR/fget this :heldLetters))) (do (JR/vinc l_i 1 :int false))
                (JR/aset* (JR/fget this :heldLetters) @l_i false)))
            (JR/fset this :currentLetters @l_events)))
        (GDGameInputProcessor/jstatic_set_activeLetters @l_events)
        (if (JR/eq @l_events (GDGameInputProcessor/jstatic_NO_LETTERS))
            (do
            (GDGameInputProcessor/jstatic_set_boundLetters 0)
            (JR/jreturn)))
        (vreset! l_edge (JR/invoke @l_events :jm_poll_0))
        (if (some? @l_edge)
            (do
            (vreset! l_letter (abs @l_edge))
            (JR/invoke (JR/fget l_globals :instructions) :jm_key_2 @l_letter (> @l_edge 0))
            (JR/aset* (JR/fget this :heldLetters) (unchecked-int (unchecked-subtract @l_letter (JR/c2i \A))) (> @l_edge 0))))
        (vreset! l_bindings @l_polled)
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/alen (JR/fget this :heldLetters))) (do (JR/vinc l_i 1 :int false))
            (vreset! l_code (unchecked-int (unchecked-add (JR/c2i \a) @l_i)))
            (if (or (>= @l_code (JR/alen (JR/fget l_globals :inputProcessorArray))) (not (JR/instance-of (JR/aget* (JR/fget l_globals :inputProcessorArray) @l_code) 'GDRGameInputProcessor)))
                (do
                (JR/jcontinue)))
            (vreset! l_bindings (bit-or @l_bindings (JR/ishl 1 @l_i)))
            (vreset! l_released (and (some? @l_edge) (JR/eq @l_edge (unchecked-int (unchecked-negate (JR/c2i (unchecked-int (unchecked-add (JR/c2i \A) @l_i))))))))
            (if (and (not (JR/aget* (JR/fget this :heldLetters) @l_i)) (not @l_released))
                (do
                (JR/jcontinue)))
            (vreset! l_key (JR/scall 'GameKeyEvent :jm_createEvent_3 this 0 @l_code))
            (if @l_released
                (do
                (JR/invoke (JR/aget* (JR/fget l_globals :inputProcessorArray) @l_code) :jm_processReleasedEvent_2 l_manager @l_key))
                (do
                (JR/invoke (JR/aget* (JR/fget l_globals :inputProcessorArray) @l_code) :jm_processEvent_2 l_manager @l_key)))))
        (GDGameInputProcessor/jstatic_set_boundLetters @l_bindings))))
(JR/signature 'GDGameInputProcessor :jm_processLetters_2 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/layer/AllBinaryLayerManager;" 'jm_processLetters_2)

    
(defn jm_createDigitKeys_0 []
  (let [this nil l_keys (volatile! nil) l_digit (volatile! nil)]
        (vreset! l_keys (JR/anew "Object" 1 10))
        (JR/aset* @l_keys 0 (GDGameInputProcessor/jstatic_RETURN))
        (do (vreset! l_digit 1)
            (JR/jfor false false (< @l_digit (JR/alen @l_keys)) (do (JR/vinc l_digit 1 :int false))
            (JR/aset* @l_keys @l_digit (GDGameInputProcessor_PhysicalKey/jnew_1 (unchecked-int (unchecked-add (JR/sget 'Canvas "KEY_NUM0") @l_digit))))))
        @l_keys))

    
(defn jm_createDigitEvents_0 [this]
  (let [ l_events (volatile! nil) l_digit (volatile! nil)]
        (vreset! l_events (JR/anew "Object" 1 (JR/alen (GDGameInputProcessor/jstatic_DIGITS))))
        (do (vreset! l_digit 0)
            (JR/jfor false false (< @l_digit (JR/alen @l_events)) (do (JR/vinc l_digit 1 :int false))
            (JR/aset* @l_events @l_digit (JR/scall 'GameKeyEvent :jm_createEvent_3 this 0 (JR/fget (JR/aget* (GDGameInputProcessor/jstatic_DIGITS) @l_digit) :code)))))
        @l_events))

    
(defn jm_enqueueDigit_2 [p_digit p_down]
  (let [this nil l_digit p_digit l_down p_down]
        (JR/invoke (JR/aget* (GDGameInputProcessor/jstatic_DIGITS) l_digit) :jm_enqueue_1 l_down)))

    
(defn jm_enqueueControl_1 [p_down]
  (let [this nil l_down p_down]
        (JR/invoke (GDGameInputProcessor/jstatic_CONTROL) :jm_enqueue_1 l_down)))

    
(defn jm_enqueueSpace_1 [p_down]
  (let [this nil l_down p_down]
        (JR/invoke (GDGameInputProcessor/jstatic_SPACE) :jm_enqueue_1 l_down)))

    
(defn jm_enqueueReturn_1 [p_down]
  (let [this nil l_down p_down]
        (JR/invoke (GDGameInputProcessor/jstatic_RETURN) :jm_enqueue_1 l_down)))

    
(defn jm_process_2 [this p_allbinaryLayerManager p_specialAnimation]
  (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_specialAnimation p_specialAnimation l_globals (volatile! nil) l_digit (volatile! nil) l_gameKeyEvent (volatile! nil) l_size (volatile! nil) l_index (volatile! nil) l_size2 (volatile! nil) l_keyAsInteger (volatile! nil) l_size3 (volatile! nil) l_size4 (volatile! nil)](JR/method
        (if (JR/eq l_specialAnimation (JR/scall 'SpecialAnimation :jm_getInstance_0))
            (do
            (JR/jreturn)))
        (vreset! l_globals (JR/invoke l_specialAnimation :jm_getGlobals_0))
        (GDGameInputProcessor/jm_processLetters_2 this @l_globals l_allbinaryLayerManager)
        (JR/invoke (GDGameInputProcessor/jstatic_SPACE) :jm_process_3 @l_globals l_allbinaryLayerManager (JR/fget this :physicalSpace))
        (JR/invoke (GDGameInputProcessor/jstatic_CONTROL) :jm_process_3 @l_globals l_allbinaryLayerManager (JR/fget this :physicalControl))
        (do (vreset! l_digit 0)
            (JR/jfor false false (< @l_digit (JR/alen (GDGameInputProcessor/jstatic_DIGITS))) (do (JR/vinc l_digit 1 :int false))
            (JR/invoke (JR/aget* (GDGameInputProcessor/jstatic_DIGITS) @l_digit) :jm_process_3 @l_globals l_allbinaryLayerManager (JR/aget* (JR/fget this :digitEvents) @l_digit))))
        (vreset! l_gameKeyEvent nil)
        (vreset! l_size (JR/invoke (JR/fget this :gameKeyEventList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameKeyEvent (JR/invoke (JR/fget this :gameKeyEventList) :jm_get_1 @l_index))
            (JR/invoke (JR/fget @l_globals :instructions) :jm_key_2 (JR/invoke @l_gameKeyEvent :jm_getKey_0) true)
            (JR/invoke (JR/aget* (JR/fget @l_globals :inputProcessorArray) (JR/invoke @l_gameKeyEvent :jm_getKey_0)) :jm_processEvent_2 l_allbinaryLayerManager @l_gameKeyEvent)))
        (vreset! l_size2 (JR/invoke (JR/fget this :removalGameKeyEventList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size2) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameKeyEvent (JR/invoke (JR/fget this :removalGameKeyEventList) :jm_get_1 @l_index))
            (JR/invoke (JR/fget @l_globals :instructions) :jm_key_2 (JR/invoke @l_gameKeyEvent :jm_getKey_0) false)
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


;; Deliver physical keys to the active scene, one edge per game tick.
(ns GDGameInputProcessor_PhysicalKey)

(JR/register 'GDGameInputProcessor_PhysicalKey nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :code 0)
  (JR/fdefault this :edges nil)
  (JR/fdefault this :bound false)
  (JR/fdefault this :held false)
        (JR/fset this :edges (JR/jvm-new java.util.concurrent.ConcurrentLinkedQueue))
  this)

        
(defn jinit_1 [this p_code]
  (let [ l_code p_code]
    nil (jinitfields this)
            (JR/fset this :code l_code))
  this)

(defn jnew_1 [p_code ]
  (let [o (JR/alloc 'GDGameInputProcessor_PhysicalKey)] (jinit_1 o p_code) o))

        
(defn jm_enqueue_1 [this p_down]
  (let [ l_down p_down](JR/method
            (if (not (JR/fget this :bound))
                (do
                (JR/jreturn false)))
            (JR/invoke (JR/fget this :edges) :jm_offer_1 l_down)
            true)))
(JR/signature 'GDGameInputProcessor_PhysicalKey :jm_enqueue_1 "Z" 'jm_enqueue_1)

        
(defn jm_process_3 [this p_globals p_manager p_key]
  (let [ l_globals p_globals l_manager p_manager l_key p_key l_hasHandler (volatile! nil) l_edge (volatile! nil)](JR/method
            (vreset! l_hasHandler (JR/instance-of (JR/aget* (JR/fget l_globals :inputProcessorArray) (JR/fget this :code)) 'GDRGameInputProcessor))
            (if (and (not @l_hasHandler) (not (JR/invoke (JR/fget l_globals :instructions) :jm_pollsPhysicalKey_1 (JR/fget this :code))))
                (do
                (if (JR/fget this :bound)
                    (do
                    (JR/fset this :bound false)
                    (JR/invoke (JR/fget this :edges) :jm_clear_0)))
                (JR/fset this :held false)
                (JR/jreturn)))
            (JR/fset this :bound true)
            (vreset! l_edge (JR/invoke (JR/fget this :edges) :jm_poll_0))
            (if (some? @l_edge)
                (do
                (JR/fset this :held @l_edge)
                (JR/invoke (JR/fget l_globals :instructions) :jm_key_2 (JR/fget this :code) (JR/fget this :held))
                (if (and (not (JR/fget this :held)) @l_hasHandler)
                    (do
                    (JR/invoke (JR/aget* (JR/fget l_globals :inputProcessorArray) (JR/fget this :code)) :jm_processReleasedEvent_2 l_manager l_key)))))
            (if (and (JR/fget this :held) @l_hasHandler)
                (do
                (JR/invoke (JR/aget* (JR/fget l_globals :inputProcessorArray) (JR/fget this :code)) :jm_processEvent_2 l_manager l_key))))))
(JR/signature 'GDGameInputProcessor_PhysicalKey :jm_process_3 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/layer/AllBinaryLayerManager;Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_process_3)



