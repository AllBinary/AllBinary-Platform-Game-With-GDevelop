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
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./LinePathAnimation.rkt" (LinePathAnimation.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/Animation.rkt"))

(define GDPrimitiveDrawingLinesOnly%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
    (field [f_logUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_NULL_ALLBINARY_LAYER JR.null])
    (field [f_colorAnimation JR.null])
    (field [f_linePathAnimation JR.null])
    (field [f_pointList JR.null])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pointList this) jm_clear_0))))
    (define/public (jm_addFillColor_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_colorAnimation this) jm_setBasicColorP_1 _basicColor))))
    (define/public (jm_addLineV2_5 _x _y _x2 _y2 _thickness)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pointList this) jm_add_1 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _x _y))
        (JR.send (JR.get-field f_pointList this) jm_add_1 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _x2 _y2)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_size JR.null][_point JR.null][_nextPoint JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_colorAnimation this) jm_paintXY_3 _graphics _x _y)
        (set! _size (JR.send (JR.get-field f_pointList this) jm_size_0))
        (set! _point JR.null)
        (set! _nextPoint JR.null)
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _point (JR.send (JR.get-field f_pointList this) jm_get_1 (JR.i32 (- _index 1))))
            (set! _nextPoint (JR.send (JR.get-field f_pointList this) jm_get_1 _index))
            (JR.send (JR.get-field f_linePathAnimation this) jm_paint_4 _graphics _point _nextPoint (JR.get-field f_NULL_ALLBINARY_LAYER this)))
                (set! _index (JR.i32 (+ _index 2))) (jloop))))))))
    (define/override (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ()
      (let/ec jreturn (void))))))
(define (GDPrimitiveDrawingLinesOnly.jclassValue) GDPrimitiveDrawingLinesOnly%)
(JR.registerType "GDPrimitiveDrawingLinesOnly" GDPrimitiveDrawingLinesOnly%)

(JR.registerClass! GDPrimitiveDrawingLinesOnly% Animation% #f)

(define (GDPrimitiveDrawingLinesOnly.jinit_0 this)
  (Animation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_NULL_ALLBINARY_LAYER this (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    (set-field! f_colorAnimation this (Animation.jnew_0))
    (set-field! f_linePathAnimation this (LinePathAnimation.jnew_0))
    (set-field! f_pointList this (BasicArrayListD.jnew_0))
  (void))
(define (GDPrimitiveDrawingLinesOnly.jnew_0)
  (JR.clinitChain Animation%)
  (define this (new GDPrimitiveDrawingLinesOnly% [jclass "GDPrimitiveDrawingLinesOnly"]))
  (GDPrimitiveDrawingLinesOnly.jinit_0 this)
  this)



