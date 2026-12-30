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
;; package org.allbinary.game.layer.behavior

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./GDBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDBehavior.rkt"))

(define DestroyOutsideBehavior%
  (class GDBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.behavior.DestroyOutsideBehavior")
    (field [f_gdUtil JR.null])
    (define/override (jm_process_3 _gameLayerList _index _graphics)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_process_4 _gameLayerList _index _graphics 0)))))
    (define/public (jm_process_4 _gameLayerList _index _graphics _border)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_process_6 _gameLayerList _index _graphics _border (JR.send this jm_SceneWindowWidth_0) (JR.send this jm_SceneWindowHeight_0))))))
    (define/public (jm_process_6 _gameLayerList _index _graphics _border _sceneWidth _sceneHeight)
    (let ([_gameLayer JR.null][_gdObject JR.null])
      (let/ec jreturn
        (set! _gameLayer (JR.send _gameLayerList jm_get_1 _index))
        (set! _gdObject (JR.get-field f_gdObject _gameLayer))
        (when (JR.null? _gdObject)
            (begin
            (jreturn #f)))
        (when (> (JR.toDouble (JR.get-field f_xP _gdObject)) (+ (JR.toDouble (JR.i32 (+ _sceneWidth (JR.send _gdObject jm_Width_1 _graphics)))) _border))
            (begin
            (jreturn #t)))
        (when (> (JR.toDouble (JR.get-field f_yP _gdObject)) (+ (JR.toDouble (JR.i32 (+ _sceneHeight (JR.send _gdObject jm_Height_1 _graphics)))) _border))
            (begin
            (jreturn #t)))
        (when (< (JR.toDouble (JR.i32 (+ (JR.get-field f_yP _gdObject) (JR.send _gdObject jm_Height_1 _graphics)))) (- _border))
            (begin
            (jreturn #t)))
        (when (< (JR.toDouble (JR.i32 (+ (JR.get-field f_xP _gdObject) (JR.send _gdObject jm_Width_1 _graphics)))) (- _border))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_SceneWindowWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_gdUtil this) jm_SceneWindowWidth_0)))))
    (define/public (jm_SceneWindowHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_gdUtil this) jm_SceneWindowHeight_0)))))))
(define (DestroyOutsideBehavior.jclassValue) DestroyOutsideBehavior%)
(JR.registerType "DestroyOutsideBehavior" DestroyOutsideBehavior%)

(JR.registerClass! DestroyOutsideBehavior% GDBehavior% #f)

(define (DestroyOutsideBehavior.jinit_0 this)
  (GDBehavior.jinit_0 this)
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
  (void))
(define (DestroyOutsideBehavior.jnew_0)
  (JR.clinitChain GDBehavior%)
  (define this (new DestroyOutsideBehavior% [jclass "DestroyOutsideBehavior"]))
  (DestroyOutsideBehavior.jinit_0 this)
  this)



