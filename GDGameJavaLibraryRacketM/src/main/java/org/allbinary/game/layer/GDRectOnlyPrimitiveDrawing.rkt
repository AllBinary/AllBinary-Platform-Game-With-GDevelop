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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/Animation.rkt")
(lazy-require ["../../../../org/allbinary/animation/vector/ARectangleFilledAnimation.rkt" (ARectangleFilledAnimation.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/Animation.rkt"))

(define GDRectOnlyPrimitiveDrawing%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
    (field [f_logUtil JR.null])
    (field [f_rectangleFilledAnimation JR.null])
    (field [f_x 0])
    (field [f_y 0])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addFillColor_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rectangleFilledAnimation this) jm_setBasicColorP_1 _basicColor))))
    (define/public (jm_addFillRectangle_4 _x _y _x2 _y2)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_x (JR.get-field f_rectangleFilledAnimation this) _x)
        (JR.set-field! f_y (JR.get-field f_rectangleFilledAnimation this) _y)
        (JR.send (JR.get-field f_rectangleFilledAnimation this) jm_setWidth_1 (JR.i32 (- _x2 _x)))
        (JR.send (JR.get-field f_rectangleFilledAnimation this) jm_setHeight_1 (JR.i32 (- _y2 _y))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rectangleFilledAnimation this) jm_paintXY_3 _graphics (JR.get-field f_x this) (JR.get-field f_y this)))))
    (define/override (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ()
      (let/ec jreturn (void))))))
(define (GDRectOnlyPrimitiveDrawing.jclassValue) GDRectOnlyPrimitiveDrawing%)
(JR.registerType "GDRectOnlyPrimitiveDrawing" GDRectOnlyPrimitiveDrawing%)

(JR.registerClass! GDRectOnlyPrimitiveDrawing% Animation% #f)

(define (GDRectOnlyPrimitiveDrawing.jinit_0 this)
  (Animation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_rectangleFilledAnimation this (ARectangleFilledAnimation.jnew_0))
    
    
  (void))
(define (GDRectOnlyPrimitiveDrawing.jnew_0)
  (JR.clinitChain Animation%)
  (define this (new GDRectOnlyPrimitiveDrawing% [jclass "GDRectOnlyPrimitiveDrawing"]))
  (GDRectOnlyPrimitiveDrawing.jinit_0 this)
  this)



