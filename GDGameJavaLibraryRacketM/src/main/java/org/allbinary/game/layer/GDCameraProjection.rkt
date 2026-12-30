#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDCameraProjection%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDCameraProjection")
    (define/public (jm_prepareSprite_1 _animation)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_beginOpacity_2 _graphics _fraction)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 1.0)))))
    (define/public (jm_endOpacity_2 _graphics _previous)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_textBackdrop_2 _layer _resource)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_labelButtons_1 _buttons)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_beginLighting_1 _graphics)
    (let ()
      (let/ec jreturn
        (jreturn _graphics))))
    (define/public (jm_finishLighting_2 _screen _scene)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_publishFrame_1 _scene)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_readFrame_4 _graphics _pixels _width _height)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_clipViewport_5 _graphics _x _y _width _height)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_clipRect_4 _x _y _width _height)
        (jreturn 0))))
    (define/public (jm_restoreViewport_6 _graphics _saved _x _y _width _height)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_setClip_4 _x _y _width _height))))
    (define/public (jm_viewport_5 _graphics _x _y _scaleX _scaleY)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_supportsSliderRotation_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_rotateSlider_5 _graphics _zoom _angle _centerX _centerY)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_supportsWidthScale_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_scaleWidth_3 _graphics _widthScale _originX)
    (let ()
      (let/ec jreturn
        (jreturn _graphics))))
    (define/public (jm_reflect_4 _graphics _zoom _y _height)
    (let ()
      (let/ec jreturn
        (JR.send this jm_transform_2 _graphics _zoom))))
    (define/public (jm_transform_2 _graphics _zoom)
    (let ()
      (let/ec jreturn (void))))))
(define (GDCameraProjection.jclassValue) GDCameraProjection%)
(JR.registerType "GDCameraProjection" GDCameraProjection%)

(define GDCameraProjection.jcell_instance 'jnone)
(define (GDCameraProjection.jstatic_instance)
  (when (eq? GDCameraProjection.jcell_instance 'jnone) (set! GDCameraProjection.jcell_instance (GDCameraProjection.jnew_0)))
  GDCameraProjection.jcell_instance)
(define (GDCameraProjection.jsetstatic_instance value) (set! GDCameraProjection.jcell_instance value))

(define (GDCameraProjection.jinit_0 this)
  (void))
(define (GDCameraProjection.jnew_0)
  (define this (new GDCameraProjection% [jclass "GDCameraProjection"]))
  (GDCameraProjection.jinit_0 this)
  this)

(define (GDCameraProjection.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDCameraProjection.jstatic_instance)))))

(define (GDCameraProjection.jm_install_1 _projection)
    (let ()
      (let/ec jreturn
        (set! GDCameraProjection.jcell_instance _projection))))



