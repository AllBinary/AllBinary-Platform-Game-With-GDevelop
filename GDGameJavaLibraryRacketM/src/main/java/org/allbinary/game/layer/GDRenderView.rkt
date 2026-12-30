#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["./AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jm_getNullInstance_0)])
(lazy-require ["./GDCameraProjection.rkt" (GDCameraProjection.jm_getInstance_0)])
(lazy-require ["./GDGameLayer.rkt" (GDGameLayer.jclassValue)])
(provide (all-defined-out))

; Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
(define GDRenderView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDRenderView")
    (field [f_layers JR.null])
    (field [f_left 0])
    (field [f_top 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_excluded JR.null])
    (define/public (jm_capture_6 _layers _left _top _width _height _excluded)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layers this _layers)
        (JR.set-field! f_left this _left)
        (JR.set-field! f_top this _top)
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_excluded this _excluded))))
    (define/public (jm_paint_5 _graphics _x _y _width _height)
    (let ([_clipX JR.null][_clipY JR.null][_clipW JR.null][_clipH JR.null][_projection JR.null][_saved JR.null][_mapped JR.null][_item JR.null][_i JR.null])
      (let/ec jreturn
        (when (or (or (or (<= (JR.get-field f_width this) 0) (<= (JR.get-field f_height this) 0)) (<= _width 0)) (<= _height 0))
            (begin
            (jreturn #f)))
        (set! _clipX (JR.send _graphics jm_getClipX_0))
        (set! _clipY (JR.send _graphics jm_getClipY_0))
        (set! _clipW (JR.send _graphics jm_getClipWidth_0))
        (set! _clipH (JR.send _graphics jm_getClipHeight_0))
        (when (or (or (or (>= _x (JR.i32 (+ _clipX _clipW))) (>= _y (JR.i32 (+ _clipY _clipH)))) (<= (JR.i32 (+ _x _width)) _clipX)) (<= (JR.i32 (+ _y _height)) _clipY))
            (begin
            (jreturn #t)))
        (set! _projection (GDCameraProjection.jm_getInstance_0))
        (set! _saved (JR.send _projection jm_clipViewport_5 _graphics _x _y _width _height))
        (set! _mapped #f)
        (dynamic-wind void (lambda () (begin
            (set! _mapped (JR.send _projection jm_viewport_5 _graphics _x _y (JR.f32 (JR.fdiv (JR.f32 _width) (JR.f32 (JR.get-field f_width this)))) (JR.f32 (JR.fdiv (JR.f32 _height) (JR.f32 (JR.get-field f_height this))))))
            (when (not _mapped)
                (begin
                (jreturn #f)))
            (begin
                (set! _i (JR.i32 (- (JR.send (JR.get-field f_layers this) jm_getSize_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _i 0)
                    (let/ec jcontinue
                (when (not (is-a? (JR.send (JR.get-field f_layers this) jm_getLayerAt_1 _i) (GDGameLayer.jclassValue)))
                    (begin
                    (jcontinue (void))))
                (set! _item (JR.send (JR.get-field f_layers this) jm_getLayerAt_1 _i))
                (when (or (or (or (not (JR.send _item jm_isVisible_0)) (JR.send _item jm_isDestroyed_0)) (not (eq? (JR.get-field f_renderView _item) (GDRenderView.jstatic_EMPTY)))) (equal? (JR.get-field f_excluded this) (JR.get-field f_name (JR.get-field f_gdObject _item))))
                    (begin
                    (jcontinue (void))))
                (JR.send _item jm_paintView_4 _graphics (JR.get-field f_left this) (JR.get-field f_top this) #t))
                    (set! _i (JR.i32 (- _i 1))) (jloop)))))))
            (lambda ()
            (when _mapped
                (begin
                (JR.send _projection jm_transform_2 _graphics 1.0)))
            (JR.send _projection jm_restoreViewport_6 _graphics _saved _clipX _clipY _clipW _clipH)))
        (jreturn #t))))))
(define (GDRenderView.jclassValue) GDRenderView%)
(JR.registerType "GDRenderView" GDRenderView%)

(define GDRenderView.jcell_EMPTY 'jnone)
(define (GDRenderView.jstatic_EMPTY)
  (when (eq? GDRenderView.jcell_EMPTY 'jnone) (set! GDRenderView.jcell_EMPTY (GDRenderView.jnew_0)))
  GDRenderView.jcell_EMPTY)
(define (GDRenderView.jsetstatic_EMPTY value) (set! GDRenderView.jcell_EMPTY value))

(define (GDRenderView.jinit_0 this)
    (set-field! f_layers this (AllBinaryGameLayerManager.jm_getNullInstance_0))
    
    
    
    
    (set-field! f_excluded this "")
  (void))
(define (GDRenderView.jnew_0)
  (define this (new GDRenderView% [jclass "GDRenderView"]))
  (GDRenderView.jinit_0 this)
  this)



