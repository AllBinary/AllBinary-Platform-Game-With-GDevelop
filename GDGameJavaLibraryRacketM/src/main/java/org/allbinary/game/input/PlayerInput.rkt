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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/input/event/DownKeyEventListenerInterface.rkt"
  "../../../../org/allbinary/game/input/event/UpKeyEventListenerInterface.rkt"
  "../../../../java/lang/Integer.rkt"
  "./PlayerGameInput.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PlayerGameInput.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/input/event/DownKeyEventListenerInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/input/event/UpKeyEventListenerInterface.rkt"))

(define PlayerInput%
  (class PlayerGameInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.PlayerInput")
    (field [f_keyEventList JR.null])
    (field [f_removalKeyEventList JR.null])
    (define/override (jm_onDownKey_1 _keyInteger)
    (let ()
      (let/ec jreturn
        (if (> (JR.i32 (JR.toIntegral _keyInteger)) 0)
            (begin
            (JR.send this jm_addKey_1 _keyInteger))
            (begin
            (void))))))
    (define/override (jm_onUpKeyEvent_1 _keyInteger)
    (let ()
      (let/ec jreturn
        (if (> (JR.i32 (JR.toIntegral _keyInteger)) 0)
            (begin
            (JR.send this jm_addKeyForRemoval_1 _keyInteger))
            (begin
            (void))))))
    (define/public (jm_addKey_1 _keyInteger)
    (let ()
      (let/ec jreturn
        (when (and (JR.get-field f_isRemoveDuplicateKeyPresses this) (JR.send (JR.get-field f_keyEventList this) jm_contains_1 _keyInteger))
            (begin
            (jreturn (void))))
        (if (not (JR.null? _keyInteger))
            (begin
            (JR.send (JR.get-field f_keyEventList this) jm_add_1 _keyInteger))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Danger Passed Null KeyEvent" this (JR.get-field f_ADD (JR.get-field f_commonStrings this))))))))
    (define/public (jm_addKeyForRemoval_1 _keyInteger)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_removalKeyEventList this) jm_add_1 _keyInteger))))
    (define/public (jm_isKeyForRemoval_1 _keyInteger)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_removalKeyEventList this) jm_contains_1 _keyInteger)))))
    (define/override (jm_clear_0)
    (let ()
      (let/ec jreturn
        (super jm_clear_0)
        (JR.send (JR.get-field f_keyEventList this) jm_clear_0))))
    (define/override (jm_removeNonAIInputGameKeyEvents_0)
    (let ([_list JR.null][_index JR.null])
      (let/ec jreturn
        (super jm_removeNonAIInputGameKeyEvents_0)
        (set! _list (JR.get-field f_keyEventList this))
        (begin
            (set! _index (JR.send _list jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send _list jm_removeAt_1 _index)) (jloop))))))))
    (define/override (jm_update_0)
    (let ([_removeList JR.null][_list JR.null][_size JR.null][_anyType JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (super jm_update_0)
        (set! _removeList (JR.get-field f_removalKeyEventList this))
        (set! _list (JR.get-field f_keyEventList this))
        (set! _size (JR.send _removeList jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _anyType (vector-ref (JR.get-field f_objectArray _removeList) _index))
            (begin
                (set! _index2 (JR.send _list jm_size_0))
                (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index2 1))]) (set! _index2 jvalue) jvalue) 0)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_objectArray _list) _index2) _anyType)
                    (begin
                    (JR.send _list jm_removeAt_1 _index2)))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _removeList jm_clear_0))))))
(define (PlayerInput.jclassValue) PlayerInput%)
(JR.registerType "PlayerInput" PlayerInput%)

(JR.registerClass! PlayerInput% PlayerGameInput% #f)

(define (PlayerInput.jinit_5 this _keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId)
  (PlayerGameInput.jinit_3 this _gameKeyEventList _removalGameKeyEventList _playerInputId)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_keyEventList this _keyEventList)
        (JR.set-field! f_removalKeyEventList this _removalKeyEventList))))
(define (PlayerInput.jnew_5 _keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId)
  (JR.clinitChain PlayerGameInput%)
  (define this (new PlayerInput% [jclass "PlayerInput"]))
  (PlayerInput.jinit_5 this _keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId)
  this)



