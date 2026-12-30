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
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BaseGDNodeStats%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.BaseGDNodeStats")
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_push_2 _index _name)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_log_2 _stringBuilder _anyType)
    (let ()
      (let/ec jreturn (void))))))
(define (BaseGDNodeStats.jclassValue) BaseGDNodeStats%)
(JR.registerType "BaseGDNodeStats" BaseGDNodeStats%)

(define (BaseGDNodeStats.jinit_0 this)
  (void))
(define (BaseGDNodeStats.jnew_0)
  (define this (new BaseGDNodeStats% [jclass "BaseGDNodeStats"]))
  (BaseGDNodeStats.jinit_0 this)
  this)



