#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/GDAnimationBehaviorBase.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/GDAnimationBehaviorBase.rkt"))

(define GDItemAnimationBehavior%
  (class GDAnimationBehaviorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.form.GDItemAnimationBehavior")
    (field [f_gameKeyFactory JR.null])
    (field [f_hasFocus #f])
    (define/public (jm_select_2 _gameKey _keyCode)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_onMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyPressed_1 _keyCode)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isFocusable_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_setFocus_1 _hasFocus)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hasFocus this _hasFocus))))
    (define/override (jm_hasFocus_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hasFocus this)))))
    (define/public (jm_traverse_4 _gameKeyCode _top _bottom _action)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (GDItemAnimationBehavior.jclassValue) GDItemAnimationBehavior%)
(JR.registerType "GDItemAnimationBehavior" GDItemAnimationBehavior%)

(JR.registerClass! GDItemAnimationBehavior% GDAnimationBehaviorBase% #f)

(define (GDItemAnimationBehavior.jinit_0 this)
  (GDAnimationBehaviorBase.jinit_0 this)
    (set-field! f_gameKeyFactory this (GameKeyFactory.jm_getInstance_0))
    
  (void))
(define (GDItemAnimationBehavior.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBase%)
  (define this (new GDItemAnimationBehavior% [jclass "GDItemAnimationBehavior"]))
  (GDItemAnimationBehavior.jinit_0 this)
  this)



