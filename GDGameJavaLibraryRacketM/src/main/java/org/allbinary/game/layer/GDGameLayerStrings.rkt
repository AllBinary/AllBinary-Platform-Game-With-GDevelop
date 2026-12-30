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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDGameLayerStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDGameLayerStrings")
    (field [f_ADD_FORCE_AL JR.null])
    (field [f_LENGTH JR.null])
    (field [f_MULTIPLE_TIMES JR.null])))
(define (GDGameLayerStrings.jclassValue) GDGameLayerStrings%)
(JR.registerType "GDGameLayerStrings" GDGameLayerStrings%)

(define GDGameLayerStrings.jcell_instance 'jnone)
(define (GDGameLayerStrings.jstatic_instance)
  (when (eq? GDGameLayerStrings.jcell_instance 'jnone) (set! GDGameLayerStrings.jcell_instance (GDGameLayerStrings.jnew_0)))
  GDGameLayerStrings.jcell_instance)
(define (GDGameLayerStrings.jsetstatic_instance value) (set! GDGameLayerStrings.jcell_instance value))

(define (GDGameLayerStrings.jinit_0 this)
    (set-field! f_ADD_FORCE_AL this "AddForceUsingPolarCoordinates")
    (set-field! f_LENGTH this "length: ")
    (set-field! f_MULTIPLE_TIMES this "Attempting to add to cache more than 1 time: ")
  (void))
(define (GDGameLayerStrings.jnew_0)
  (define this (new GDGameLayerStrings% [jclass "GDGameLayerStrings"]))
  (GDGameLayerStrings.jinit_0 this)
  this)

(define (GDGameLayerStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameLayerStrings.jstatic_instance)))))



