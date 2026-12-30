#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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

(define SoftJoystickInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.SoftJoystickInterface")
    (define/public (jm_setId_1 _id)
      (raise (JR.newException "AbstractMethodError" "setId")))
    (define/public (jm_getId_0)
      (raise (JR.newException "AbstractMethodError" "getId")))
    (define/public (jm_setPoint_1 _point)
      (raise (JR.newException "AbstractMethodError" "setPoint")))
    (define/public (jm_getPoint_0)
      (raise (JR.newException "AbstractMethodError" "getPoint")))
    (define/public (jm_setStickForceX_1 _stickForceX)
      (raise (JR.newException "AbstractMethodError" "setStickForceX")))
    (define/public (jm_setStickForceY_1 _stickForceY)
      (raise (JR.newException "AbstractMethodError" "setStickForceY")))
    (define/public (jm_StickForceX_0)
      (raise (JR.newException "AbstractMethodError" "StickForceX")))
    (define/public (jm_StickForceY_0)
      (raise (JR.newException "AbstractMethodError" "StickForceY")))))
(define (SoftJoystickInterface.jclassValue) SoftJoystickInterface%)
(JR.registerType "SoftJoystickInterface" SoftJoystickInterface%)

(define (SoftJoystickInterface.jinit_0 this)
  (void))
(define (SoftJoystickInterface.jnew_0)
  (define this (new SoftJoystickInterface% [jclass "SoftJoystickInterface"]))
  (SoftJoystickInterface.jinit_0 this)
  this)



