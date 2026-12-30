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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDVariableNames%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDVariableNames")
    (define/public (jm_getVariableByName_1 _name)
      (raise (JR.newException "AbstractMethodError" "getVariableByName")))
    (define/public (jm_setVariableByName_2 _name _value)
      (raise (JR.newException "AbstractMethodError" "setVariableByName")))))
(define (GDVariableNames.jclassValue) GDVariableNames%)
(JR.registerType "GDVariableNames" GDVariableNames%)

(define (GDVariableNames.jinit_0 this)
  (void))
(define (GDVariableNames.jnew_0)
  (define this (new GDVariableNames% [jclass "GDVariableNames"]))
  (GDVariableNames.jinit_0 this)
  this)



