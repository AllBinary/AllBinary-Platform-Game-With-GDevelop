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
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/ThreadLocal.rkt")
(lazy-require ["../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["./GDInstructionState.rkt" (GDInstructionState.jnew_0)])
(provide (all-defined-out))

(define GDSceneGlobals%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSceneGlobals")
    (field [f_instructions JR.null])
    (field [f_anyKeyProcessorArray JR.null])
    (field [f_inputProcessorArray JR.null])
    (field [f_unmappedInputProcessorArray JR.null])
    (define/public (jm_deactivate_0)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.send (GDSceneGlobals.jstatic_ACTIVE) jm_get_0) this)
            (begin
            (JR.send (GDSceneGlobals.jstatic_ACTIVE) jm_remove_0))))))
    (define/public (jm_activate_0)
    (let ()
      (let/ec jreturn
        (JR.send (GDSceneGlobals.jstatic_ACTIVE) jm_set_1 this))))))
(define (GDSceneGlobals.jclassValue) GDSceneGlobals%)
(JR.registerType "GDSceneGlobals" GDSceneGlobals%)

(define GDSceneGlobals.jcell_ACTIVE 'jnone)
(define (GDSceneGlobals.jstatic_ACTIVE)
  (when (eq? GDSceneGlobals.jcell_ACTIVE 'jnone) (set! GDSceneGlobals.jcell_ACTIVE (ThreadLocal.jnew_0)))
  GDSceneGlobals.jcell_ACTIVE)
(define (GDSceneGlobals.jsetstatic_ACTIVE value) (set! GDSceneGlobals.jcell_ACTIVE value))

(define (GDSceneGlobals.jinit_0 this)
    (set-field! f_instructions this (GDInstructionState.jnew_0))
    (set-field! f_anyKeyProcessorArray this (JR.newArray JR.null 1))
    (set-field! f_inputProcessorArray this (JR.newArray JR.null (JR.get-field f_MAX (InputFactory.jm_getInstance_0))))
    (set-field! f_unmappedInputProcessorArray this (JR.newArray JR.null (JR.get-field f_MAX (InputFactory.jm_getInstance_0))))
  (void))
(define (GDSceneGlobals.jnew_0)
  (define this (new GDSceneGlobals% [jclass "GDSceneGlobals"]))
  (GDSceneGlobals.jinit_0 this)
  this)

(define (GDSceneGlobals.jm_hasCurrent_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.null? (JR.send (GDSceneGlobals.jstatic_ACTIVE) jm_get_0)))))))

(define (GDSceneGlobals.jm_current_0)
    (let ([_globals JR.null])
      (let/ec jreturn
        (set! _globals (JR.send (GDSceneGlobals.jstatic_ACTIVE) jm_get_0))
        (when (JR.null? _globals)
            (begin
            (raise (JR.newException "IllegalStateException" "No active GDevelop scene"))))
        (jreturn _globals))))

; Public field names match the named children in a GDevelop coordinate array. 
(define GDSceneGlobals_VariablePoint%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSceneGlobals_VariablePoint")
    (field [f_X 0.0])
    (field [f_Y 0.0])))
(define (GDSceneGlobals_VariablePoint.jclassValue) GDSceneGlobals_VariablePoint%)
(JR.registerType "GDSceneGlobals_VariablePoint" GDSceneGlobals_VariablePoint%)

(define (GDSceneGlobals_VariablePoint.jinit_2 this _x _y)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_X this _x)
            (JR.set-field! f_Y this _y))))
(define (GDSceneGlobals_VariablePoint.jnew_2 _x _y)
  (define this (new GDSceneGlobals_VariablePoint% [jclass "GDSceneGlobals_VariablePoint"]))
  (GDSceneGlobals_VariablePoint.jinit_2 this _x _y)
  this)




