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
  "../../../../org/allbinary/game/paint/GameScrollMenuPaintable.rkt")
(lazy-require ["../../../../org/allbinary/game/paint/MainGameDemoStatePaintable.rkt" (MainGameDemoStatePaintable.jnew_2)])
(lazy-require ["../../../../org/allbinary/game/paint/OwnershipPaintable.rkt" (OwnershipPaintable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["./GDGameHelpPaintable.rkt" (GDGameHelpPaintable.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/paint/GameScrollMenuPaintable.rkt"))

(define GDGameMenuPaintable%
  (class GameScrollMenuPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameMenuPaintable")))
(define (GDGameMenuPaintable.jclassValue) GDGameMenuPaintable%)
(JR.registerType "GDGameMenuPaintable" GDGameMenuPaintable%)

(JR.registerClass! GDGameMenuPaintable% GameScrollMenuPaintable% #f)

(define (GDGameMenuPaintable.jinit_1 this _paintable)
  (GameScrollMenuPaintable.jinit_4 this (MainGameDemoStatePaintable.jnew_2 (OwnershipPaintable.jm_getInstance_0) _paintable) (OwnershipPaintable.jm_getInstance_0) (GDGameHelpPaintable.jm_getInstance_0) (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGameMenuPaintable.jnew_1 _paintable)
  (JR.clinitChain GameScrollMenuPaintable%)
  (define this (new GDGameMenuPaintable% [jclass "GDGameMenuPaintable"]))
  (GDGameMenuPaintable.jinit_1 this _paintable)
  this)



