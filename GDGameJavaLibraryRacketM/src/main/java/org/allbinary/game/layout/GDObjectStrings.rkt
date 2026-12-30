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
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDObjectStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDObjectStrings")
    (field [f_GDOBJECT JR.null])
    (field [f_NAME JR.null])
    (field [f_GD_GAME_LAYER_WAS_NULL JR.null])
    (field [f_CALLING_GDNODE JR.null])))
(define (GDObjectStrings.jclassValue) GDObjectStrings%)
(JR.registerType "GDObjectStrings" GDObjectStrings%)

(define GDObjectStrings.jcell_instance 'jnone)
(define (GDObjectStrings.jstatic_instance)
  (when (eq? GDObjectStrings.jcell_instance 'jnone) (set! GDObjectStrings.jcell_instance (GDObjectStrings.jnew_0)))
  GDObjectStrings.jcell_instance)
(define (GDObjectStrings.jsetstatic_instance value) (set! GDObjectStrings.jcell_instance value))

(define (GDObjectStrings.jinit_0 this)
    (set-field! f_GDOBJECT this "GDObject")
    (set-field! f_NAME this "name")
    (set-field! f_GD_GAME_LAYER_WAS_NULL this "GDGameLayer was null")
    (set-field! f_CALLING_GDNODE this " calling GDNode: ")
  (void))
(define (GDObjectStrings.jnew_0)
  (define this (new GDObjectStrings% [jclass "GDObjectStrings"]))
  (GDObjectStrings.jinit_0 this)
  this)

(define (GDObjectStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDObjectStrings.jstatic_instance)))))



