#lang racket/base
;; 
;; To change this template, choose Tools | Templates 
;; and open the template in the editor.  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/layer/waypoint/FlagGameResources.rkt")
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/layer/waypoint/FlagGameResources.rkt"))

(define GDFlagResources%
  (class FlagGameResources%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDFlagResources")
    (define/public (jcsuper_GDFlagResources_jm_init_2 . jcargs) (super jm_init_2 . jcargs))
    (inherit/super jm_init_2)))
(define (GDFlagResources.jclassValue) GDFlagResources%)
(JR.registerType "GDFlagResources" GDFlagResources%)

(JR.registerClass! GDFlagResources% FlagGameResources% #f)

(define GDFlagResources.jcell_instance 'jnone)
(define (GDFlagResources.jstatic_instance)
  (JR.clinitChain FlagGameResources%)
  (when (eq? GDFlagResources.jcell_instance 'jnone) (set! GDFlagResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GDFlagResources.jcell_instance)
(define (GDFlagResources.jsetstatic_instance value)
  (JR.clinitChain FlagGameResources%) (set! GDFlagResources.jcell_instance value))

(define (GDFlagResources.jinit_0 this)
  (FlagGameResources.jinit_0 this)
    (let ([_ROOT JR.null][_SMALL JR.null][_MEDIUM JR.null][_SIZE_FOUR JR.null][_SIZE_FIVE JR.null][_SIZE_SIX JR.null][_SIZE JR.null])
      (let/ec jreturn
        (set! _ROOT "/gd_flag")
        (set! _SMALL "_64_by_64.png")
        (set! _MEDIUM _SMALL)
        (set! _SIZE_FOUR _SMALL)
        (set! _SIZE_FIVE _SMALL)
        (set! _SIZE_SIX _SMALL)
        (set! _SIZE (vector _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX))
        (send this jcsuper_GDFlagResources_jm_init_2 _ROOT _SIZE)
        (JR.set-field! f_NAME this "Player Waypoint"))))
(define (GDFlagResources.jnew_0)
  (JR.clinitChain FlagGameResources%)
  (define this (new GDFlagResources% [jclass "GDFlagResources"]))
  (GDFlagResources.jinit_0 this)
  this)

(define (GDFlagResources.jm_getInstance_0)
  (JR.clinitChain FlagGameResources%)
    (let ()
      (let/ec jreturn
        (when (eq? (GDFlagResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GDFlagResources.jcell_instance (GDFlagResources.jnew_0))))
        (jreturn (GDFlagResources.jstatic_instance)))))



