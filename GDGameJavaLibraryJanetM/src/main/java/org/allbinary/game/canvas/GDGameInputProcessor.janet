# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../java/util/concurrent/ConcurrentLinkedQueue :as ConcurrentLinkedQueue)
(defn- Canvas/jstatic_KEY_NUM0 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM0" args))
(defn- SpecialAnimation/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/special/SpecialAnimation" "jm_getInstance" args))
(defn- GameInputStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/GameInputStrings" "jm_getInstance" args))
(defn- PlayerInput/jnew_5 [& args] (JR/call jfile "../../../../org/allbinary/game/input/PlayerInput" "jnew_5" args))
(defn- GameKeyEvent/jm_createEvent [& args] (JR/call jfile "../../../../org/allbinary/game/input/event/GameKeyEvent" "jm_createEvent" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/Math :as Math)

# Java class GDGameInputProcessor
(var jproto nil)
(var jcell_LETTER_SCENES :jnone)
(var jstatic_LETTER_SCENES nil)
(var jsetstatic_LETTER_SCENES nil)
(var jcell_NO_LETTERS :jnone)
(var jstatic_NO_LETTERS nil)
(var jsetstatic_NO_LETTERS nil)
(var jcell_activeLetters :jnone)
(var jstatic_activeLetters nil)
(var jsetstatic_activeLetters nil)
(var jcell_boundLetters :jnone)
(var jstatic_boundLetters nil)
(var jsetstatic_boundLetters nil)
(var jcell_SPACE :jnone)
(var jstatic_SPACE nil)
(var jsetstatic_SPACE nil)
(var jcell_CONTROL :jnone)
(var jstatic_CONTROL nil)
(var jsetstatic_CONTROL nil)
(var jcell_RETURN :jnone)
(var jstatic_RETURN nil)
(var jsetstatic_RETURN nil)
(var jcell_DIGITS :jnone)
(var jstatic_DIGITS nil)
(var jsetstatic_DIGITS nil)
(var jnew_0 nil)
(var jm_enqueueBoundLetter nil)
(var jm_registerLetterInput nil)
(var jm_enqueueLetter nil)
(var jm_processLetters nil)
(var jm_createDigitKeys nil)
(var jm_createDigitEvents nil)
(var jm_enqueueDigit nil)
(var jm_enqueueControl nil)
(var jm_enqueueSpace nil)
(var jm_enqueueReturn nil)
(var jm_process_2 nil)
(var jm_processInput nil)
(var jm_getPlayerGameInput nil)
(var jm_getGameKeyEventList nil)
(JR/aliasClass (curenv) "GDGameInputProcessor/")
(var PhysicalKey/jproto nil)
(var PhysicalKey/jnew_1 nil)
(var PhysicalKey/jm_enqueue nil)
(var PhysicalKey/jm_process_3 nil)

# Java member class PhysicalKey
(def- jenv_PhysicalKey (make-env (curenv)))
(each jform '[
# Deliver physical keys to the active scene, one edge per game tick.
# Java class PhysicalKey
(var jproto nil)
(var jnew_1 nil)
(var jm_enqueue nil)
(var jm_process_3 nil)

        
(set jnew_1 (fn jnew_1 [_code]
    (var this (JR/constructorTable @{:jclass "PhysicalKey" :jname "org.allbinary.game.canvas.PhysicalKey" :f_code 0 :f_edges nil :f_bound false :f_held false} jproto))
        
        (put this :f_edges (ConcurrentLinkedQueue/jnew_0))
        
        
            (set (this :f_code) _code)
    this))
        
(set jm_enqueue (fn jm_enqueue [this _down]
            (if (not (this :f_bound))
                (do
                (break false)))
            (JR/invoke (this :f_edges) :jm_offer _down)
            (break true)))
        
(set jm_process_3 (fn jm_process_3 [this _globals _manager _key]
            (var _hasHandler (JR/instanceOf ((_globals :f_inputProcessorArray) (this :f_code)) "GDRGameInputProcessor"))
            (if (and (not _hasHandler) (not (JR/invoke (_globals :f_instructions) :jm_pollsPhysicalKey (this :f_code))))
                (do
                (if (this :f_bound)
                    (do
                    (set (this :f_bound) false)
                    (JR/invoke (this :f_edges) :jm_clear)))
                (set (this :f_held) false)
                (break)))
            (set (this :f_bound) true)
            (var _edge (JR/invoke (this :f_edges) :jm_poll))
            (if (not (nil? _edge))
                (do
                (set (this :f_held) _edge)
                (JR/invoke (_globals :f_instructions) :jm_key (this :f_code) (this :f_held))
                (if (and (not (this :f_held)) _hasHandler)
                    (do
                    (JR/invoke ((_globals :f_inputProcessorArray) (this :f_code)) :jm_processReleasedEvent _manager _key)))))
            (if (and (this :f_held) _hasHandler)
                (do
                (JR/invoke ((_globals :f_inputProcessorArray) (this :f_code)) :jm_processEvent _manager _key)))))

(set jproto @{:java-type "PhysicalKey" :java-interfaces [] :jm_enqueue jm_enqueue :jm_enqueue_1 jm_enqueue :jm_process_3 jm_process_3 :types_jm_process_3 ["Any" "GDSceneGlobals" "AllBinaryLayerManager" "GameKeyEvent" ] })

] (eval jform jenv_PhysicalKey))
(JR/mergeClass (curenv) jenv_PhysicalKey "PhysicalKey/")

(set jstatic_LETTER_SCENES (fn jstatic_LETTER_SCENES []
  (when (= jcell_LETTER_SCENES :jnone) (set jcell_LETTER_SCENES (WeakHashMap/jnew_0)))
  jcell_LETTER_SCENES))
(set jsetstatic_LETTER_SCENES (fn jsetstatic_LETTER_SCENES [value] (set jcell_LETTER_SCENES value)))

(set jstatic_NO_LETTERS (fn jstatic_NO_LETTERS []
  (when (= jcell_NO_LETTERS :jnone) (set jcell_NO_LETTERS (ConcurrentLinkedQueue/jnew_0)))
  jcell_NO_LETTERS))
(set jsetstatic_NO_LETTERS (fn jsetstatic_NO_LETTERS [value] (set jcell_NO_LETTERS value)))

(set jstatic_activeLetters (fn jstatic_activeLetters []
  (when (= jcell_activeLetters :jnone) (set jcell_activeLetters (jstatic_NO_LETTERS)))
  jcell_activeLetters))
(set jsetstatic_activeLetters (fn jsetstatic_activeLetters [value] (set jcell_activeLetters value)))

(set jstatic_boundLetters (fn jstatic_boundLetters []
  (when (= jcell_boundLetters :jnone) (set jcell_boundLetters 0))
  jcell_boundLetters))
(set jsetstatic_boundLetters (fn jsetstatic_boundLetters [value] (set jcell_boundLetters value)))

(set jstatic_SPACE (fn jstatic_SPACE []
  (when (= jcell_SPACE :jnone) (set jcell_SPACE (PhysicalKey/jnew_1 32)))
  jcell_SPACE))
(set jsetstatic_SPACE (fn jsetstatic_SPACE [value] (set jcell_SPACE value)))

(set jstatic_CONTROL (fn jstatic_CONTROL []
  (when (= jcell_CONTROL :jnone) (set jcell_CONTROL (PhysicalKey/jnew_1 17)))
  jcell_CONTROL))
(set jsetstatic_CONTROL (fn jsetstatic_CONTROL [value] (set jcell_CONTROL value)))

(set jstatic_RETURN (fn jstatic_RETURN []
  (when (= jcell_RETURN :jnone) (set jcell_RETURN (PhysicalKey/jnew_1 (Canvas/jstatic_KEY_NUM0))))
  jcell_RETURN))
(set jsetstatic_RETURN (fn jsetstatic_RETURN [value] (set jcell_RETURN value)))

(set jstatic_DIGITS (fn jstatic_DIGITS []
  (when (= jcell_DIGITS :jnone) (set jcell_DIGITS (jm_createDigitKeys)))
  jcell_DIGITS))
(set jsetstatic_DIGITS (fn jsetstatic_DIGITS [value] (set jcell_DIGITS value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameInputProcessor" :jname "org.allbinary.game.canvas.GDGameInputProcessor" :f_logUtil nil :f_gameInputStrings nil :f_heldLetters nil :f_currentLetters nil :f_digitEvents nil :f_physicalSpace nil :f_physicalControl nil :f_gameKeyEventList nil :f_removalGameKeyEventList nil :f_keyEventList nil :f_removalKeyEventList nil :f_playerGameInput nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_gameInputStrings (GameInputStrings/jm_getInstance))
    (put this :f_heldLetters (JR/tagArray "Z" (array/new-filled 26 false)))
    (put this :f_currentLetters (jstatic_NO_LETTERS))
    (put this :f_digitEvents (JR/invoke this :jm_createDigitEvents))
    (put this :f_physicalSpace (GameKeyEvent/jm_createEvent this 0 ((jstatic_SPACE) :f_code)))
    (put this :f_physicalControl (GameKeyEvent/jm_createEvent this 0 ((jstatic_CONTROL) :f_code)))
    (put this :f_gameKeyEventList (BasicArrayListD/jnew_0))
    (put this :f_removalGameKeyEventList (BasicArrayListD/jnew_0))
    (put this :f_keyEventList (BasicArrayListD/jnew_0))
    (put this :f_removalKeyEventList (BasicArrayListD/jnew_0))
    (put this :f_playerGameInput (PlayerInput/jnew_5 (this :f_keyEventList) (this :f_removalKeyEventList) (this :f_gameKeyEventList) (this :f_removalGameKeyEventList) 0))
    this))

    
(set jm_enqueueBoundLetter (fn jm_enqueueBoundLetter [_letter _down]
        (if (or (or (< _letter (get "A" 0)) (> _letter (get "Z" 0))) (= (JR/bitAnd (jstatic_boundLetters) (JR/i32 (blshift 1 (JR/i32 (- _letter (get "A" 0)))))) 0))
            (do
            (break false)))
        (break (jm_enqueueLetter _letter _down))))
    
(set jm_registerLetterInput (fn jm_registerLetterInput [_scene]
        (do
            (if (not (JR/invoke (jstatic_LETTER_SCENES) :jm_containsKey _scene))
                (do
                (JR/invoke (jstatic_LETTER_SCENES) :jm_put _scene (ConcurrentLinkedQueue/jnew_0)))))))
    
(set jm_enqueueLetter (fn jm_enqueueLetter [_letter _down]
        (var _events (jstatic_activeLetters))
        (if (or (or (= _events (jstatic_NO_LETTERS)) (< _letter (get "A" 0))) (> _letter (get "Z" 0)))
            (do
            (break false)))
        (JR/invoke _events :jm_offer (if _down _letter (JR/i32 (- _letter))))
        (break true)))
    
(set jm_processLetters (fn jm_processLetters [this _globals _manager]
    (label jreturn
        (var _events nil)
        (var _polled (JR/invoke (_globals :f_instructions) :jm_polledLetterMask))
        (do
            (if (and (not= _polled 0) (not (JR/invoke (jstatic_LETTER_SCENES) :jm_containsKey _globals)))
                (do
                (jm_registerLetterInput _globals)))
            (if (not (JR/invoke (jstatic_LETTER_SCENES) :jm_containsKey _globals))
                (do
                (do
                    (var _key (get "a" 0))
                    (var jbreak false)
                    (while (and (not jbreak) (and (<= (let [jv _key] jv) (get "z" 0)) (< (let [jv _key] jv) (length (_globals :f_inputProcessorArray)))))
                        (while true
                    (if (JR/instanceOf ((_globals :f_inputProcessorArray) _key) "GDRGameInputProcessor")
                        (do
                        (jm_registerLetterInput _globals)
                        (do (set jbreak true) (break)))) (break))
                        (unless jbreak (set _key (JR/i32 (+ _key 1))))))))
            (set _events (JR/invoke (jstatic_LETTER_SCENES) :jm_getOrDefault _globals (jstatic_NO_LETTERS))))
        (if (not= (this :f_currentLetters) _events)
            (do
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length (this :f_heldLetters)))
                    (do
                (set ((this :f_heldLetters) _i) false))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (set (this :f_currentLetters) _events)))
        (set jcell_activeLetters _events)
        (if (= _events (jstatic_NO_LETTERS))
            (do
            (set jcell_boundLetters 0)
            (return jreturn)))
        (var _edge (JR/invoke _events :jm_poll))
        (if (not (nil? _edge))
            (do
            (var _letter (math/abs _edge))
            (JR/invoke (_globals :f_instructions) :jm_key _letter (> _edge 0))
            (set ((this :f_heldLetters) (JR/i32 (- _letter (get "A" 0)))) (> _edge 0))))
        (var _bindings _polled)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length (this :f_heldLetters)))
                (while true
            (var _code (JR/i32 (+ (get "a" 0) _i)))
            (if (or (>= _code (length (_globals :f_inputProcessorArray))) (not (JR/instanceOf ((_globals :f_inputProcessorArray) _code) "GDRGameInputProcessor")))
                (do
                (break)))
            (set _bindings (JR/bitOr _bindings (JR/i32 (blshift 1 _i))))
            (var _released (and (not (nil? _edge)) (= _edge (JR/i32 (- (JR/i32 (+ (get "A" 0) _i)))))))
            (if (and (not ((this :f_heldLetters) _i)) (not _released))
                (do
                (break)))
            (var _key (GameKeyEvent/jm_createEvent this 0 _code))
            (if _released
                (do
                (JR/invoke ((_globals :f_inputProcessorArray) _code) :jm_processReleasedEvent _manager _key))
                (do
                (JR/invoke ((_globals :f_inputProcessorArray) _code) :jm_processEvent _manager _key))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set jcell_boundLetters _bindings))))
    
(set jm_createDigitKeys (fn jm_createDigitKeys []
        (var _keys (array/new-filled 10 nil))
        (set (_keys 0) (jstatic_RETURN))
        (do
            (var _digit 1)
            (while (< (let [jv _digit] jv) (length _keys))
                (do
            (set (_keys _digit) (PhysicalKey/jnew_1 (JR/i32 (+ (Canvas/jstatic_KEY_NUM0) _digit)))))
                (do (set _digit (JR/i32 (+ _digit 1))))))
        _keys))
    
(set jm_createDigitEvents (fn jm_createDigitEvents [this]
        (var _events (array/new-filled (length (jstatic_DIGITS)) nil))
        (do
            (var _digit 0)
            (while (< (let [jv _digit] jv) (length _events))
                (do
            (set (_events _digit) (GameKeyEvent/jm_createEvent this 0 (((jstatic_DIGITS) _digit) :f_code))))
                (do (set _digit (JR/i32 (+ _digit 1))))))
        _events))
    
(set jm_enqueueDigit (fn jm_enqueueDigit [_digit _down]
        (JR/invoke ((jstatic_DIGITS) _digit) :jm_enqueue _down)))
    
(set jm_enqueueControl (fn jm_enqueueControl [_down]
        (JR/invoke (jstatic_CONTROL) :jm_enqueue _down)))
    
(set jm_enqueueSpace (fn jm_enqueueSpace [_down]
        (JR/invoke (jstatic_SPACE) :jm_enqueue _down)))
    
(set jm_enqueueReturn (fn jm_enqueueReturn [_down]
        (JR/invoke (jstatic_RETURN) :jm_enqueue _down)))
    
(set jm_process_2 (fn jm_process_2 [this _allbinaryLayerManager _specialAnimation]
    (label jreturn
        (if (= _specialAnimation (SpecialAnimation/jm_getInstance))
            (do
            (return jreturn)))
        (var _globals (JR/invoke _specialAnimation :jm_getGlobals))
        (JR/invoke this :jm_processLetters _globals _allbinaryLayerManager)
        (JR/invoke (jstatic_SPACE) :jm_process _globals _allbinaryLayerManager (this :f_physicalSpace))
        (JR/invoke (jstatic_CONTROL) :jm_process _globals _allbinaryLayerManager (this :f_physicalControl))
        (do
            (var _digit 0)
            (while (< (let [jv _digit] jv) (length (jstatic_DIGITS)))
                (do
            (JR/invoke ((jstatic_DIGITS) _digit) :jm_process _globals _allbinaryLayerManager ((this :f_digitEvents) _digit)))
                (do (set _digit (JR/i32 (+ _digit 1))))))
        (var _gameKeyEvent nil)
        (var _size (JR/invoke (this :f_gameKeyEventList) :jm_size))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set _gameKeyEvent (JR/invoke (this :f_gameKeyEventList) :jm_get _index))
            (JR/invoke (_globals :f_instructions) :jm_key (JR/invoke _gameKeyEvent :jm_getKey) true)
            (JR/invoke ((_globals :f_inputProcessorArray) (JR/invoke _gameKeyEvent :jm_getKey)) :jm_processEvent _allbinaryLayerManager _gameKeyEvent))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _size2 (JR/invoke (this :f_removalGameKeyEventList) :jm_size))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size2)
                (do
            (set _gameKeyEvent (JR/invoke (this :f_removalGameKeyEventList) :jm_get _index))
            (JR/invoke (_globals :f_instructions) :jm_key (JR/invoke _gameKeyEvent :jm_getKey) false)
            (JR/invoke ((_globals :f_inputProcessorArray) (JR/invoke _gameKeyEvent :jm_getKey)) :jm_processReleasedEvent _allbinaryLayerManager _gameKeyEvent))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _keyAsInteger nil)
        (var _size3 (JR/invoke (this :f_keyEventList) :jm_size))
        (if (> _size3 0)
            (do
            (set _keyAsInteger (JR/invoke (this :f_keyEventList) :jm_get 0))
            (JR/invoke ((_globals :f_anyKeyProcessorArray) 0) :jm_process _allbinaryLayerManager _keyAsInteger)))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size3)
                (do
            (set _keyAsInteger (JR/invoke (this :f_keyEventList) :jm_get _index))
            (JR/invoke ((_globals :f_unmappedInputProcessorArray) (JR/invoke _keyAsInteger :jm_intValue)) :jm_process _allbinaryLayerManager _keyAsInteger))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _size4 (JR/invoke (this :f_removalKeyEventList) :jm_size))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size4)
                (do
            (set _keyAsInteger (JR/invoke (this :f_removalKeyEventList) :jm_get _index))
            (JR/invoke ((_globals :f_unmappedInputProcessorArray) (JR/invoke _keyAsInteger :jm_intValue)) :jm_processReleased _allbinaryLayerManager _keyAsInteger))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke this :jm_processInput _allbinaryLayerManager))))
    
(set jm_processInput (fn jm_processInput [this _allbinaryLayerManager]
        (try
            (do
            (JR/invoke (this :f_playerGameInput) :jm_update))
            ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "Exception"))
            (do (var _e jexception)
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_putF (_commonStrings :f_EXCEPTION) this ((this :f_gameInputStrings) :f_PROCESS_INPUT))) (propagate jerror jfiber)))))))
    
(set jm_getPlayerGameInput (fn jm_getPlayerGameInput [this]
        (this :f_playerGameInput)))
    
(set jm_getGameKeyEventList (fn jm_getGameKeyEventList [this]
        (this :f_gameKeyEventList)))

(set jproto @{:java-type "GDGameInputProcessor" :java-interfaces [] :jm_processLetters jm_processLetters :types_jm_processLetters_2 ["Any" "GDSceneGlobals" "AllBinaryLayerManager" ]  :jm_processLetters_2 jm_processLetters :jm_createDigitEvents jm_createDigitEvents :jm_createDigitEvents_0 jm_createDigitEvents :jm_process_2 jm_process_2 :types_jm_process_2 ["Any" "AllBinaryLayerManager" "Animation" ]  :jm_processInput jm_processInput :types_jm_processInput_1 ["Any" "AllBinaryLayerManager" ]  :jm_processInput_1 jm_processInput :jm_getPlayerGameInput jm_getPlayerGameInput :jm_getPlayerGameInput_0 jm_getPlayerGameInput :jm_getGameKeyEventList jm_getGameKeyEventList :jm_getGameKeyEventList_0 jm_getGameKeyEventList})


