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
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["./GDGameSounds.rkt" (GDGameSounds.jnew_0)])
(provide (all-defined-out))

(define GDGameSoundsFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GDGameSoundsFactory")))
(define (GDGameSoundsFactory.jclassValue) GDGameSoundsFactory%)
(JR.registerType "GDGameSoundsFactory" GDGameSoundsFactory%)

(define GDGameSoundsFactory.jcell_STATIC 'jnone)
(define (GDGameSoundsFactory.jstatic_STATIC)
  (when (eq? GDGameSoundsFactory.jcell_STATIC 'jnone) (set! GDGameSoundsFactory.jcell_STATIC (GDGameSounds.jnew_0)))
  GDGameSoundsFactory.jcell_STATIC)
(define (GDGameSoundsFactory.jsetstatic_STATIC value) (set! GDGameSoundsFactory.jcell_STATIC value))

(define (GDGameSoundsFactory.jinit_0 this)
  (void))
(define (GDGameSoundsFactory.jnew_0)
  (define this (new GDGameSoundsFactory% [jclass "GDGameSoundsFactory"]))
  (GDGameSoundsFactory.jinit_0 this)
  this)

(define (GDGameSoundsFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameSoundsFactory.jstatic_STATIC)))))



