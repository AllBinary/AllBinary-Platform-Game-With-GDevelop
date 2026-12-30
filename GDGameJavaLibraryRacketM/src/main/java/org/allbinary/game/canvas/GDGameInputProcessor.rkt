#lang racket/base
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

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/WeakHashMap.rkt"
  "../../../../java/util/concurrent/ConcurrentLinkedQueue.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_NUM0)])
(lazy-require ["../../../../org/allbinary/game/input/GDRGameInputProcessor.rkt" (GDRGameInputProcessor.jclassValue)])
(lazy-require ["../../../../org/allbinary/animation/special/SpecialAnimation.rkt" (SpecialAnimation.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/GameInputStrings.rkt" (GameInputStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/PlayerInput.rkt" (PlayerInput.jnew_5)])
(lazy-require ["../../../../org/allbinary/game/input/event/GameKeyEvent.rkt" (GameKeyEvent.jm_createEvent_3)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define GDGameInputProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameInputProcessor")
    (field [f_logUtil JR.null])
    (field [f_gameInputStrings JR.null])
    (field [f_heldLetters JR.null])
    (field [f_currentLetters JR.null])
    (field [f_digitEvents JR.null])
    (field [f_physicalSpace JR.null])
    (field [f_physicalControl JR.null])
    (field [f_gameKeyEventList JR.null])
    (field [f_removalGameKeyEventList JR.null])
    (field [f_keyEventList JR.null])
    (field [f_removalKeyEventList JR.null])
    (field [f_playerGameInput JR.null])
    (define/public (jm_processLetters_2 _globals _manager)
    (let ([_events JR.null][_polled JR.null][_key JR.null][_i JR.null][_edge JR.null][_letter JR.null][_bindings JR.null][_code JR.null][_released JR.null])
      (let/ec jreturn
        (set! _events JR.null)
        (set! _polled (JR.send (JR.get-field f_instructions _globals) jm_polledLetterMask_0))
        (JR.synchronized (GDGameInputProcessor.jstatic_LETTER_SCENES) (lambda () (void)
            (when (and (not (= _polled 0)) (not (JR.send (GDGameInputProcessor.jstatic_LETTER_SCENES) jm_containsKey_1 _globals)))
                (begin
                (GDGameInputProcessor.jm_registerLetterInput_1 _globals)))
            (when (not (JR.send (GDGameInputProcessor.jstatic_LETTER_SCENES) jm_containsKey_1 _globals))
                (begin
                (begin
                    (set! _key (char->integer #\a))
                    (let/ec jbreak (let jloop () (when (and (<= _key (char->integer #\z)) (< _key (JR.length (JR.get-field f_inputProcessorArray _globals))))
                        (let/ec jcontinue
                    (when (is-a? (vector-ref (JR.get-field f_inputProcessorArray _globals) _key) (GDRGameInputProcessor.jclassValue))
                        (begin
                        (GDGameInputProcessor.jm_registerLetterInput_1 _globals)
                        (jbreak (void)))))
                        (set! _key (JR.i32 (+ _key 1))) (jloop)))))))
            (set! _events (JR.send (GDGameInputProcessor.jstatic_LETTER_SCENES) jm_getOrDefault_2 _globals (GDGameInputProcessor.jstatic_NO_LETTERS)))))
        (when (not (eq? (JR.get-field f_currentLetters this) _events))
            (begin
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_heldLetters this)))
                    (let/ec jcontinue
                (vector-set! (JR.get-field f_heldLetters this) _i #f))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.set-field! f_currentLetters this _events)))
        (set! GDGameInputProcessor.jcell_activeLetters _events)
        (when (eq? _events (GDGameInputProcessor.jstatic_NO_LETTERS))
            (begin
            (set! GDGameInputProcessor.jcell_boundLetters 0)
            (jreturn (void))))
        (set! _edge (JR.send _events jm_poll_0))
        (when (not (JR.null? _edge))
            (begin
            (set! _letter (abs _edge))
            (JR.send (JR.get-field f_instructions _globals) jm_key_2 _letter (> _edge 0))
            (vector-set! (JR.get-field f_heldLetters this) (JR.i32 (- _letter (char->integer #\A))) (> _edge 0))))
        (set! _bindings _polled)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_heldLetters this)))
                (let/ec jcontinue
            (set! _code (JR.i32 (+ (char->integer #\a) _i)))
            (when (or (>= _code (JR.length (JR.get-field f_inputProcessorArray _globals))) (not (is-a? (vector-ref (JR.get-field f_inputProcessorArray _globals) _code) (GDRGameInputProcessor.jclassValue))))
                (begin
                (jcontinue (void))))
            (set! _bindings (bitwise-ior _bindings (JR.i32 (arithmetic-shift 1 (bitwise-and _i 31)))))
            (set! _released (and (not (JR.null? _edge)) (eq? _edge (JR.i32 (- (JR.i32 (+ (char->integer #\A) _i)))))))
            (when (and (not (vector-ref (JR.get-field f_heldLetters this) _i)) (not _released))
                (begin
                (jcontinue (void))))
            (set! _key (GameKeyEvent.jm_createEvent_3 this 0 _code))
            (if _released
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray _globals) _code) jm_processReleasedEvent_2 _manager _key))
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray _globals) _code) jm_processEvent_2 _manager _key))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (set! GDGameInputProcessor.jcell_boundLetters _bindings))))
    (define/public (jm_createDigitEvents_0)
    (let ([_events JR.null][_digit JR.null])
      (let/ec jreturn
        (set! _events (JR.newArray JR.null (JR.length (GDGameInputProcessor.jstatic_DIGITS))))
        (begin
            (set! _digit 0)
            (let/ec jbreak (let jloop () (when (< _digit (JR.length _events))
                (let/ec jcontinue
            (vector-set! _events _digit (GameKeyEvent.jm_createEvent_3 this 0 (JR.get-field f_code (vector-ref (GDGameInputProcessor.jstatic_DIGITS) _digit)))))
                (set! _digit (JR.i32 (+ _digit 1))) (jloop)))))
        (jreturn _events))))
    (define/public (jm_process_2 _allbinaryLayerManager _specialAnimation)
    (let ([_globals JR.null][_digit JR.null][_gameKeyEvent JR.null][_size JR.null][_index JR.null][_size2 JR.null][_keyAsInteger JR.null][_size3 JR.null][_size4 JR.null])
      (let/ec jreturn
        (when (eq? _specialAnimation (SpecialAnimation.jm_getInstance_0))
            (begin
            (jreturn (void))))
        (set! _globals (JR.send _specialAnimation jm_getGlobals_0))
        (JR.send this jm_processLetters_2 _globals _allbinaryLayerManager)
        (JR.send (GDGameInputProcessor.jstatic_SPACE) jm_process_3 _globals _allbinaryLayerManager (JR.get-field f_physicalSpace this))
        (JR.send (GDGameInputProcessor.jstatic_CONTROL) jm_process_3 _globals _allbinaryLayerManager (JR.get-field f_physicalControl this))
        (begin
            (set! _digit 0)
            (let/ec jbreak (let jloop () (when (< _digit (JR.length (GDGameInputProcessor.jstatic_DIGITS)))
                (let/ec jcontinue
            (JR.send (vector-ref (GDGameInputProcessor.jstatic_DIGITS) _digit) jm_process_3 _globals _allbinaryLayerManager (vector-ref (JR.get-field f_digitEvents this) _digit)))
                (set! _digit (JR.i32 (+ _digit 1))) (jloop)))))
        (set! _gameKeyEvent JR.null)
        (set! _size (JR.send (JR.get-field f_gameKeyEventList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _gameKeyEvent (JR.send (JR.get-field f_gameKeyEventList this) jm_get_1 _index))
            (JR.send (JR.get-field f_instructions _globals) jm_key_2 (JR.send _gameKeyEvent jm_getKey_0) #t)
            (JR.send (vector-ref (JR.get-field f_inputProcessorArray _globals) (JR.send _gameKeyEvent jm_getKey_0)) jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size2 (JR.send (JR.get-field f_removalGameKeyEventList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (set! _gameKeyEvent (JR.send (JR.get-field f_removalGameKeyEventList this) jm_get_1 _index))
            (JR.send (JR.get-field f_instructions _globals) jm_key_2 (JR.send _gameKeyEvent jm_getKey_0) #f)
            (JR.send (vector-ref (JR.get-field f_inputProcessorArray _globals) (JR.send _gameKeyEvent jm_getKey_0)) jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _keyAsInteger JR.null)
        (set! _size3 (JR.send (JR.get-field f_keyEventList this) jm_size_0))
        (when (> _size3 0)
            (begin
            (set! _keyAsInteger (JR.send (JR.get-field f_keyEventList this) jm_get_1 0))
            (JR.send (vector-ref (JR.get-field f_anyKeyProcessorArray _globals) 0) jm_process_2 _allbinaryLayerManager _keyAsInteger)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size3)
                (let/ec jcontinue
            (set! _keyAsInteger (JR.send (JR.get-field f_keyEventList this) jm_get_1 _index))
            (JR.send (vector-ref (JR.get-field f_unmappedInputProcessorArray _globals) (JR.i32 (JR.toIntegral _keyAsInteger))) jm_process_2 _allbinaryLayerManager _keyAsInteger))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size4 (JR.send (JR.get-field f_removalKeyEventList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size4)
                (let/ec jcontinue
            (set! _keyAsInteger (JR.send (JR.get-field f_removalKeyEventList this) jm_get_1 _index))
            (JR.send (vector-ref (JR.get-field f_unmappedInputProcessorArray _globals) (JR.i32 (JR.toIntegral _keyAsInteger))) jm_processReleased_2 _allbinaryLayerManager _keyAsInteger))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_processInput_1 _allbinaryLayerManager))))
    (define/public (jm_processInput_1 _allbinaryLayerManager)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_PROCESS_INPUT (JR.get-field f_gameInputStrings this)))))])
            (JR.send (JR.get-field f_playerGameInput this) jm_update_0)))))
    (define/public (jm_getPlayerGameInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_playerGameInput this)))))
    (define/public (jm_getGameKeyEventList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gameKeyEventList this)))))))
(define (GDGameInputProcessor.jclassValue) GDGameInputProcessor%)
(JR.registerType "GDGameInputProcessor" GDGameInputProcessor%)

(define GDGameInputProcessor.jcell_LETTER_SCENES 'jnone)
(define (GDGameInputProcessor.jstatic_LETTER_SCENES)
  (when (eq? GDGameInputProcessor.jcell_LETTER_SCENES 'jnone) (set! GDGameInputProcessor.jcell_LETTER_SCENES (WeakHashMap.jnew_0)))
  GDGameInputProcessor.jcell_LETTER_SCENES)
(define (GDGameInputProcessor.jsetstatic_LETTER_SCENES value) (set! GDGameInputProcessor.jcell_LETTER_SCENES value))

(define GDGameInputProcessor.jcell_NO_LETTERS 'jnone)
(define (GDGameInputProcessor.jstatic_NO_LETTERS)
  (when (eq? GDGameInputProcessor.jcell_NO_LETTERS 'jnone) (set! GDGameInputProcessor.jcell_NO_LETTERS (ConcurrentLinkedQueue.jnew_0)))
  GDGameInputProcessor.jcell_NO_LETTERS)
(define (GDGameInputProcessor.jsetstatic_NO_LETTERS value) (set! GDGameInputProcessor.jcell_NO_LETTERS value))

(define GDGameInputProcessor.jcell_activeLetters 'jnone)
(define (GDGameInputProcessor.jstatic_activeLetters)
  (when (eq? GDGameInputProcessor.jcell_activeLetters 'jnone) (set! GDGameInputProcessor.jcell_activeLetters (GDGameInputProcessor.jstatic_NO_LETTERS)))
  GDGameInputProcessor.jcell_activeLetters)
(define (GDGameInputProcessor.jsetstatic_activeLetters value) (set! GDGameInputProcessor.jcell_activeLetters value))

(define GDGameInputProcessor.jcell_boundLetters 'jnone)
(define (GDGameInputProcessor.jstatic_boundLetters)
  (when (eq? GDGameInputProcessor.jcell_boundLetters 'jnone) (set! GDGameInputProcessor.jcell_boundLetters 0))
  GDGameInputProcessor.jcell_boundLetters)
(define (GDGameInputProcessor.jsetstatic_boundLetters value) (set! GDGameInputProcessor.jcell_boundLetters value))

(define GDGameInputProcessor.jcell_SPACE 'jnone)
(define (GDGameInputProcessor.jstatic_SPACE)
  (when (eq? GDGameInputProcessor.jcell_SPACE 'jnone) (set! GDGameInputProcessor.jcell_SPACE (GDGameInputProcessor_PhysicalKey.jnew_1 32)))
  GDGameInputProcessor.jcell_SPACE)
(define (GDGameInputProcessor.jsetstatic_SPACE value) (set! GDGameInputProcessor.jcell_SPACE value))

(define GDGameInputProcessor.jcell_CONTROL 'jnone)
(define (GDGameInputProcessor.jstatic_CONTROL)
  (when (eq? GDGameInputProcessor.jcell_CONTROL 'jnone) (set! GDGameInputProcessor.jcell_CONTROL (GDGameInputProcessor_PhysicalKey.jnew_1 17)))
  GDGameInputProcessor.jcell_CONTROL)
(define (GDGameInputProcessor.jsetstatic_CONTROL value) (set! GDGameInputProcessor.jcell_CONTROL value))

(define GDGameInputProcessor.jcell_RETURN 'jnone)
(define (GDGameInputProcessor.jstatic_RETURN)
  (when (eq? GDGameInputProcessor.jcell_RETURN 'jnone) (set! GDGameInputProcessor.jcell_RETURN (GDGameInputProcessor_PhysicalKey.jnew_1 (Canvas.jstatic_KEY_NUM0))))
  GDGameInputProcessor.jcell_RETURN)
(define (GDGameInputProcessor.jsetstatic_RETURN value) (set! GDGameInputProcessor.jcell_RETURN value))

(define GDGameInputProcessor.jcell_DIGITS 'jnone)
(define (GDGameInputProcessor.jstatic_DIGITS)
  (when (eq? GDGameInputProcessor.jcell_DIGITS 'jnone) (set! GDGameInputProcessor.jcell_DIGITS (GDGameInputProcessor.jm_createDigitKeys_0)))
  GDGameInputProcessor.jcell_DIGITS)
(define (GDGameInputProcessor.jsetstatic_DIGITS value) (set! GDGameInputProcessor.jcell_DIGITS value))

(define (GDGameInputProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_gameInputStrings this (GameInputStrings.jm_getInstance_0))
    (set-field! f_heldLetters this (JR.newTypedArray #\Z #f 26))
    (set-field! f_currentLetters this (GDGameInputProcessor.jstatic_NO_LETTERS))
    (set-field! f_digitEvents this (JR.send this jm_createDigitEvents_0))
    (set-field! f_physicalSpace this (GameKeyEvent.jm_createEvent_3 this 0 (JR.get-field f_code (GDGameInputProcessor.jstatic_SPACE))))
    (set-field! f_physicalControl this (GameKeyEvent.jm_createEvent_3 this 0 (JR.get-field f_code (GDGameInputProcessor.jstatic_CONTROL))))
    (set-field! f_gameKeyEventList this (BasicArrayListD.jnew_0))
    (set-field! f_removalGameKeyEventList this (BasicArrayListD.jnew_0))
    (set-field! f_keyEventList this (BasicArrayListD.jnew_0))
    (set-field! f_removalKeyEventList this (BasicArrayListD.jnew_0))
    (set-field! f_playerGameInput this (PlayerInput.jnew_5 (JR.get-field f_keyEventList this) (JR.get-field f_removalKeyEventList this) (JR.get-field f_gameKeyEventList this) (JR.get-field f_removalGameKeyEventList this) 0))
  (void))
(define (GDGameInputProcessor.jnew_0)
  (define this (new GDGameInputProcessor% [jclass "GDGameInputProcessor"]))
  (GDGameInputProcessor.jinit_0 this)
  this)

(define (GDGameInputProcessor.jm_enqueueBoundLetter_2 _letter _down)
    (let ()
      (let/ec jreturn
        (when (or (or (< _letter (char->integer #\A)) (> _letter (char->integer #\Z))) (= (bitwise-and (GDGameInputProcessor.jstatic_boundLetters) (JR.i32 (arithmetic-shift 1 (bitwise-and (JR.i32 (- _letter (char->integer #\A))) 31)))) 0))
            (begin
            (jreturn #f)))
        (jreturn (GDGameInputProcessor.jm_enqueueLetter_2 _letter _down)))))

(define (GDGameInputProcessor.jm_registerLetterInput_1 _scene)
    (let ()
      (let/ec jreturn
        (JR.synchronized (GDGameInputProcessor.jstatic_LETTER_SCENES) (lambda () (void)
            (when (not (JR.send (GDGameInputProcessor.jstatic_LETTER_SCENES) jm_containsKey_1 _scene))
                (begin
                (JR.send (GDGameInputProcessor.jstatic_LETTER_SCENES) jm_put_2 _scene (ConcurrentLinkedQueue.jnew_0)))))))))

(define (GDGameInputProcessor.jm_enqueueLetter_2 _letter _down)
    (let ([_events JR.null])
      (let/ec jreturn
        (set! _events (GDGameInputProcessor.jstatic_activeLetters))
        (when (or (or (eq? _events (GDGameInputProcessor.jstatic_NO_LETTERS)) (< _letter (char->integer #\A))) (> _letter (char->integer #\Z)))
            (begin
            (jreturn #f)))
        (JR.send _events jm_offer_1 (if _down _letter (JR.i32 (- _letter))))
        (jreturn #t))))

(define (GDGameInputProcessor.jm_createDigitKeys_0)
    (let ([_keys JR.null][_digit JR.null])
      (let/ec jreturn
        (set! _keys (JR.newArray JR.null 10))
        (vector-set! _keys 0 (GDGameInputProcessor.jstatic_RETURN))
        (begin
            (set! _digit 1)
            (let/ec jbreak (let jloop () (when (< _digit (JR.length _keys))
                (let/ec jcontinue
            (vector-set! _keys _digit (GDGameInputProcessor_PhysicalKey.jnew_1 (JR.i32 (+ (Canvas.jstatic_KEY_NUM0) _digit)))))
                (set! _digit (JR.i32 (+ _digit 1))) (jloop)))))
        (jreturn _keys))))

(define (GDGameInputProcessor.jm_enqueueDigit_2 _digit _down)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (GDGameInputProcessor.jstatic_DIGITS) _digit) jm_enqueue_1 _down)))))

(define (GDGameInputProcessor.jm_enqueueControl_1 _down)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GDGameInputProcessor.jstatic_CONTROL) jm_enqueue_1 _down)))))

(define (GDGameInputProcessor.jm_enqueueSpace_1 _down)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GDGameInputProcessor.jstatic_SPACE) jm_enqueue_1 _down)))))

(define (GDGameInputProcessor.jm_enqueueReturn_1 _down)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GDGameInputProcessor.jstatic_RETURN) jm_enqueue_1 _down)))))

; Deliver physical keys to the active scene, one edge per game tick.
(define GDGameInputProcessor_PhysicalKey%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameInputProcessor_PhysicalKey")
    (field [f_code 0])
    (field [f_edges JR.null])
    (field [f_bound #f])
    (field [f_held #f])
    (define/public (jm_enqueue_1 _down)
    (let ()
      (let/ec jreturn
            (when (not (JR.get-field f_bound this))
                (begin
                (jreturn #f)))
            (JR.send (JR.get-field f_edges this) jm_offer_1 _down)
            (jreturn #t))))
    (define/public (jm_process_3 _globals _manager _key)
    (let ([_hasHandler JR.null][_edge JR.null])
      (let/ec jreturn
            (set! _hasHandler (is-a? (vector-ref (JR.get-field f_inputProcessorArray _globals) (JR.get-field f_code this)) (GDRGameInputProcessor.jclassValue)))
            (when (and (not _hasHandler) (not (JR.send (JR.get-field f_instructions _globals) jm_pollsPhysicalKey_1 (JR.get-field f_code this))))
                (begin
                (when (JR.get-field f_bound this)
                    (begin
                    (JR.set-field! f_bound this #f)
                    (JR.send (JR.get-field f_edges this) jm_clear_0)))
                (JR.set-field! f_held this #f)
                (jreturn (void))))
            (JR.set-field! f_bound this #t)
            (set! _edge (JR.send (JR.get-field f_edges this) jm_poll_0))
            (when (not (JR.null? _edge))
                (begin
                (JR.set-field! f_held this _edge)
                (JR.send (JR.get-field f_instructions _globals) jm_key_2 (JR.get-field f_code this) (JR.get-field f_held this))
                (when (and (not (JR.get-field f_held this)) _hasHandler)
                    (begin
                    (JR.send (vector-ref (JR.get-field f_inputProcessorArray _globals) (JR.get-field f_code this)) jm_processReleasedEvent_2 _manager _key)))))
            (when (and (JR.get-field f_held this) _hasHandler)
                (begin
                (JR.send (vector-ref (JR.get-field f_inputProcessorArray _globals) (JR.get-field f_code this)) jm_processEvent_2 _manager _key))))))))
(define (GDGameInputProcessor_PhysicalKey.jclassValue) GDGameInputProcessor_PhysicalKey%)
(JR.registerType "GDGameInputProcessor_PhysicalKey" GDGameInputProcessor_PhysicalKey%)

(define (GDGameInputProcessor_PhysicalKey.jinit_1 this _code)
        
        (set-field! f_edges this (ConcurrentLinkedQueue.jnew_0))
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_code this _code))))
(define (GDGameInputProcessor_PhysicalKey.jnew_1 _code)
  (define this (new GDGameInputProcessor_PhysicalKey% [jclass "GDGameInputProcessor_PhysicalKey"]))
  (GDGameInputProcessor_PhysicalKey.jinit_1 this _code)
  this)




