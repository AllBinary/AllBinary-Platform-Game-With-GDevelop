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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TouchButtonAllStopResource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonAllStopResource")))
(define (TouchButtonAllStopResource.jclassValue) TouchButtonAllStopResource%)
(JR.registerType "TouchButtonAllStopResource" TouchButtonAllStopResource%)

(define TouchButtonAllStopResource.jcell_RESOURCE 'jnone)
(define (TouchButtonAllStopResource.jstatic_RESOURCE)
  (when (eq? TouchButtonAllStopResource.jcell_RESOURCE 'jnone) (set! TouchButtonAllStopResource.jcell_RESOURCE "/touch_button_all_stop_64_by_64.png"))
  TouchButtonAllStopResource.jcell_RESOURCE)
(define (TouchButtonAllStopResource.jsetstatic_RESOURCE value) (set! TouchButtonAllStopResource.jcell_RESOURCE value))

(define (TouchButtonAllStopResource.jinit_0 this)
  (void))
(define (TouchButtonAllStopResource.jnew_0)
  (define this (new TouchButtonAllStopResource% [jclass "TouchButtonAllStopResource"]))
  (TouchButtonAllStopResource.jinit_0 this)
  this)



