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
;; package org.allbinary.game.gd.input

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/mapping/GameInputMapping.rkt" (GameInputMapping.jnew_2)])
(provide (all-defined-out))

(define GDGameGameInputMappingFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.input.GDGameGameInputMappingFactory")
    (field [f_gameInputMappingArray JR.null])
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gameInputMappingArray this)))))))
(define (GDGameGameInputMappingFactory.jclassValue) GDGameGameInputMappingFactory%)
(JR.registerType "GDGameGameInputMappingFactory" GDGameGameInputMappingFactory%)

(define GDGameGameInputMappingFactory.jcell_SINGLETON 'jnone)
(define (GDGameGameInputMappingFactory.jstatic_SINGLETON)
  (when (eq? GDGameGameInputMappingFactory.jcell_SINGLETON 'jnone) (set! GDGameGameInputMappingFactory.jcell_SINGLETON (GDGameGameInputMappingFactory.jnew_0)))
  GDGameGameInputMappingFactory.jcell_SINGLETON)
(define (GDGameGameInputMappingFactory.jsetstatic_SINGLETON value) (set! GDGameGameInputMappingFactory.jcell_SINGLETON value))

(define (GDGameGameInputMappingFactory.jinit_0 this)
    (set-field! f_gameInputMappingArray this (JR.newArray JR.null 7))
    (let ([_gameKeyFactory JR.null])
      (let/ec jreturn
        (set! _gameKeyFactory (GameKeyFactory.jm_getInstance_0))
        (vector-set! (JR.get-field f_gameInputMappingArray this) 0 (GameInputMapping.jnew_2 "Fire" (JR.get-field f_KEY_NUM1 _gameKeyFactory)))
        (vector-set! (JR.get-field f_gameInputMappingArray this) 1 (GameInputMapping.jnew_2 "Up" (JR.get-field f_UP _gameKeyFactory)))
        (vector-set! (JR.get-field f_gameInputMappingArray this) 2 (GameInputMapping.jnew_2 "Left" (JR.get-field f_LEFT _gameKeyFactory)))
        (vector-set! (JR.get-field f_gameInputMappingArray this) 3 (GameInputMapping.jnew_2 "Right" (JR.get-field f_RIGHT _gameKeyFactory)))
        (vector-set! (JR.get-field f_gameInputMappingArray this) 4 (GameInputMapping.jnew_2 "Down" (JR.get-field f_DOWN _gameKeyFactory)))
        (vector-set! (JR.get-field f_gameInputMappingArray this) 5 (GameInputMapping.jnew_2 "Zoom Out" (JR.get-field f_KEY_NUM3 _gameKeyFactory)))
        (vector-set! (JR.get-field f_gameInputMappingArray this) 6 (GameInputMapping.jnew_2 "Zoom In" (JR.get-field f_KEY_NUM0 _gameKeyFactory))))))
(define (GDGameGameInputMappingFactory.jnew_0)
  (define this (new GDGameGameInputMappingFactory% [jclass "GDGameGameInputMappingFactory"]))
  (GDGameGameInputMappingFactory.jinit_0 this)
  this)

(define (GDGameGameInputMappingFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameGameInputMappingFactory.jstatic_SINGLETON)))))



