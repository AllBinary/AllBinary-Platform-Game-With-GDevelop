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
  "../../../../org/allbinary/game/paint/help/HelpPaintable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/paint/help/HelpPaintable.rkt"))

(define GDGameHelpPaintable%
  (class HelpPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameHelpPaintable")))
(define (GDGameHelpPaintable.jclassValue) GDGameHelpPaintable%)
(JR.registerType "GDGameHelpPaintable" GDGameHelpPaintable%)

(JR.registerClass! GDGameHelpPaintable% HelpPaintable% #f)

(define GDGameHelpPaintable.jcell_SINGLETON 'jnone)
(define (GDGameHelpPaintable.jstatic_SINGLETON)
  (JR.clinitChain HelpPaintable%)
  (when (eq? GDGameHelpPaintable.jcell_SINGLETON 'jnone) (set! GDGameHelpPaintable.jcell_SINGLETON (GDGameHelpPaintable.jnew_0)))
  GDGameHelpPaintable.jcell_SINGLETON)
(define (GDGameHelpPaintable.jsetstatic_SINGLETON value)
  (JR.clinitChain HelpPaintable%) (set! GDGameHelpPaintable.jcell_SINGLETON value))

(define (GDGameHelpPaintable.jinit_0 this)
  (HelpPaintable.jinit_3 this "Help Screen" (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setInputInfoP_1 (vector "Line 1" "Line 2")))))
(define (GDGameHelpPaintable.jnew_0)
  (JR.clinitChain HelpPaintable%)
  (define this (new GDGameHelpPaintable% [jclass "GDGameHelpPaintable"]))
  (GDGameHelpPaintable.jinit_0 this)
  this)

(define (GDGameHelpPaintable.jm_getInstance_0)
  (JR.clinitChain HelpPaintable%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameHelpPaintable.jstatic_SINGLETON)))))



