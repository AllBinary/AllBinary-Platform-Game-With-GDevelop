#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
  "../../../../org/allbinary/animation/AnimationInterface.rkt"
  "../../../../org/allbinary/game/paint/help/InputMappingHelpPaintable.rkt")
(lazy-require ["../../../../org/allbinary/game/gd/input/GDGameGameInputMappingFactory.rkt" (GDGameGameInputMappingFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/paint/help/InputMappingHelpPaintable.rkt"))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterface.rkt"))

(define GDGameInputMappingHelpPaintable%
  (class InputMappingHelpPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable")
    (define/public (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDGameInputMappingHelpPaintable.jclassValue) GDGameInputMappingHelpPaintable%)
(JR.registerType "GDGameInputMappingHelpPaintable" GDGameInputMappingHelpPaintable%)

(JR.registerClass! GDGameInputMappingHelpPaintable% InputMappingHelpPaintable% #f)

(define GDGameInputMappingHelpPaintable.jcell_SINGLETON 'jnone)
(define (GDGameInputMappingHelpPaintable.jstatic_SINGLETON)
  (JR.clinitChain InputMappingHelpPaintable%)
  (when (eq? GDGameInputMappingHelpPaintable.jcell_SINGLETON 'jnone) (set! GDGameInputMappingHelpPaintable.jcell_SINGLETON (GDGameInputMappingHelpPaintable.jnew_0)))
  GDGameInputMappingHelpPaintable.jcell_SINGLETON)
(define (GDGameInputMappingHelpPaintable.jsetstatic_SINGLETON value)
  (JR.clinitChain InputMappingHelpPaintable%) (set! GDGameInputMappingHelpPaintable.jcell_SINGLETON value))

(define (GDGameInputMappingHelpPaintable.jinit_0 this)
  (InputMappingHelpPaintable.jinit_3 this (JR.send (GDGameGameInputMappingFactory.jm_getInstance_0) jm_get_0) (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGameInputMappingHelpPaintable.jnew_0)
  (JR.clinitChain InputMappingHelpPaintable%)
  (define this (new GDGameInputMappingHelpPaintable% [jclass "GDGameInputMappingHelpPaintable"]))
  (GDGameInputMappingHelpPaintable.jinit_0 this)
  this)

(define (GDGameInputMappingHelpPaintable.jm_getInstance_0)
  (JR.clinitChain InputMappingHelpPaintable%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameInputMappingHelpPaintable.jstatic_SINGLETON)))))



