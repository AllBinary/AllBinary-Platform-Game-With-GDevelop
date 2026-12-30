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
;; package org.allbinary.game.layer.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/input/KeyInterface.rkt"
  "../../../../../org/allbinary/game/input/event/DownGameKeyEventListenerInterface.rkt"
  "../../../../../org/allbinary/game/input/event/DownKeyEventListenerInterface.rkt"
  "../../../../../org/allbinary/game/input/event/RawKeyEventListener.rkt"
  "../../../../../org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.rkt"
  "../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/KeyInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/input/event/DownGameKeyEventListenerInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/input/event/RawKeyEventListener.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/input/event/DownKeyEventListenerInterface.rkt"))

(define GDFormInput%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.form.GDFormInput")
    (define/public (jm_onEventRaw_3 _keyCode _deviceId _repeated)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onPressGameKeyEvent_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onDownGameKeyEvent_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onDownKeyEvent_1 _keyInteger)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onDownKey_1 _keyInteger)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onUpGameKeyEvent_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onScrolledMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyPressed_1 _keyCode)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyReleased_1 _keyCode)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyPressedByDevice_2 _keyCode _deviceId)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyReleasedByDevice_2 _keyCode _deviceId)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDFormInput.jclassValue) GDFormInput%)
(JR.registerType "GDFormInput" GDFormInput%)

(define (GDFormInput.jinit_0 this)
  (void))
(define (GDFormInput.jnew_0)
  (define this (new GDFormInput% [jclass "GDFormInput"]))
  (GDFormInput.jinit_0 this)
  this)



