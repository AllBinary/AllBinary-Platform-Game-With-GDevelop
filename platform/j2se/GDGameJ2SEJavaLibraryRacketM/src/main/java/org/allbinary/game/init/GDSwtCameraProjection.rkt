#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/layer/GDCameraProjection.rkt"
  "../../../../org/microemu/device/swt/SwtDisplayGraphics.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Graphics.rkt" (Graphics.jstatic_RIGHT Graphics.jstatic_HCENTER Graphics.jstatic_BOTTOM Graphics.jstatic_VCENTER)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/eclipse/swt/graphics/Transform.rkt" (Transform.jnew_1)])
(lazy-require ["../../../../org/microemu/device/swt/SwtMutableImage.rkt" (SwtMutableImage.jclassValue)])
(lazy-require ["../../../../org/eclipse/swt/widgets/Display.rkt" (Display.jm_getDefault_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/layer/GDCameraProjection.rkt"))

(define GDSwtCameraProjection%
  (class GDCameraProjection%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDSwtCameraProjection")
    (define/override (jm_readFrame_4 _graphics _pixels _width _height)
    (let ([_display JR.null][_image JR.null][_data JR.null][_y JR.null][_red JR.null][_green JR.null][_blue JR.null][_r JR.null][_g JR.null][_b JR.null][_pixel JR.null][_i JR.null])
      (let/ec jreturn
        (when (not (is-a? _graphics (SwtDisplayGraphics.jclassValue)))
            (begin
            (jreturn #f)))
        (set! _display _graphics)
        (when (not (is-a? (JR.send _display jm_getImage_0) (SwtMutableImage.jclassValue)))
            (begin
            (jreturn #f)))
        (set! _image (JR.send _display jm_getImage_0))
        (when (or (< (JR.send _image jm_getWidth_0) _width) (< (JR.send _image jm_getHeight_0) _height))
            (begin
            (jreturn #f)))
        (set! _data (JR.send (JR.send _image jm_getImage_0) jm_getImageData_0))
        (when (not (JR.get-field f_isDirect (JR.get-field f_palette _data)))
            (begin
            (jreturn #f)))
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (< _y _height)
                (let/ec jcontinue
            (JR.send _data jm_getPixels_5 0 _y _width _pixels (JR.i32 (* _y _width))))
                (set! _y (JR.i32 (+ _y 1))) (jloop)))))
        (set! _red (JR.get-field f_redMask (JR.get-field f_palette _data)))
        (set! _green (JR.get-field f_greenMask (JR.get-field f_palette _data)))
        (set! _blue (JR.get-field f_blueMask (JR.get-field f_palette _data)))
        (when (or (or (not (= _red #xff0000)) (not (= _green #xff00))) (not (= _blue #xff)))
            (begin
            (set! _r (Integer.jm_numberOfTrailingZeros_1 _red))
            (set! _g (Integer.jm_numberOfTrailingZeros_1 _green))
            (set! _b (Integer.jm_numberOfTrailingZeros_1 _blue))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.i32 (* _width _height)))
                    (let/ec jcontinue
                (set! _pixel (vector-ref _pixels _i))
                (vector-set! _pixels _i (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift (JR.urshift (bitwise-and _pixel _red) _r) (bitwise-and 16 31))) (JR.i32 (arithmetic-shift (JR.urshift (bitwise-and _pixel _green) _g) (bitwise-and 8 31)))) (JR.urshift (bitwise-and _pixel _blue) _b))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
        (jreturn #t))))
    (define/override (jm_viewport_5 _graphics _x _y _scaleX _scaleY)
    (let ([_transform JR.null])
      (let/ec jreturn
        (when (not (is-a? _graphics (SwtDisplayGraphics.jclassValue)))
            (begin
            (jreturn #f)))
        (set! _transform (Transform.jnew_1 (Display.jm_getDefault_0)))
        (dynamic-wind void (lambda () (begin
            (JR.send _transform jm_setElements_6 _scaleX 0 0 _scaleY _x _y)
            (JR.send (JR.get-field f_g _graphics) jm_setTransform_1 _transform)))
            (lambda ()
            (JR.send _transform jm_dispose_0)))
        (jreturn #t))))
    (define/override (jm_supportsSliderRotation_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_rotateSlider_5 _graphics _zoom _angle _centerX _centerY)
    (let ([_matrix JR.null][_swt JR.null][_util JR.null][_scale JR.null])
      (let/ec jreturn
        (when (not (is-a? _graphics (SwtDisplayGraphics.jclassValue)))
            (begin
            (jreturn (void))))
        (set! _matrix (Transform.jnew_1 (Display.jm_getDefault_0)))
        (dynamic-wind void (lambda () (begin
            (set! _swt _graphics)
            (set! _util (GDUtil.jm_getInstance_0))
            (set! _scale (JR.f32 _zoom))
            (JR.send _matrix jm_setElements_6 _scale 0 0 _scale (JR.f32 (/ (JR.f32 (* (JR.f32 (JR.send _util jm_SceneWindowWidth_0)) (JR.f32 (- 1.0 _scale)))) 2.0)) (JR.f32 (/ (JR.f32 (* (JR.f32 (JR.send _util jm_SceneWindowHeight_0)) (JR.f32 (- 1.0 _scale)))) 2.0)))
            (JR.send _matrix jm_translate_2 _centerX _centerY)
            (JR.send _matrix jm_rotate_1 _angle)
            (JR.send _matrix jm_translate_2 (JR.i32 (- _centerX)) (JR.i32 (- _centerY)))
            (JR.send (JR.get-field f_g _swt) jm_setTransform_1 _matrix)))
            (lambda ()
            (JR.send _matrix jm_dispose_0))))))
    (define/override (jm_supportsWidthScale_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_scaleWidth_3 _graphics _widthScale _originX)
    (let ()
      (let/ec jreturn
        (when (not (is-a? _graphics (SwtDisplayGraphics.jclassValue)))
            (begin
            (jreturn _graphics)))
        (jreturn (GDSwtCameraProjection_WidthGraphics.jnew_3 _graphics _widthScale _originX)))))
    (define/override (jm_reflect_4 _graphics _zoom _y _height)
    (let ([_matrix JR.null][_util JR.null][_scale JR.null])
      (let/ec jreturn
        (when (not (is-a? _graphics (SwtDisplayGraphics.jclassValue)))
            (begin
            (jreturn (void))))
        (set! _matrix (Transform.jnew_1 (Display.jm_getDefault_0)))
        (dynamic-wind void (lambda () (begin
            (set! _util (GDUtil.jm_getInstance_0))
            (set! _scale (JR.f32 _zoom))
            (JR.send _matrix jm_setElements_6 _scale 0 0 (- _scale) (JR.f32 (/ (JR.f32 (* (JR.f32 (JR.send _util jm_SceneWindowWidth_0)) (JR.f32 (- 1.0 _scale)))) 2.0)) (JR.f32 (+ (JR.f32 (/ (JR.f32 (* (JR.f32 (JR.send _util jm_SceneWindowHeight_0)) (JR.f32 (- 1.0 _scale)))) 2.0)) (JR.f32 (* (JR.f32 (JR.i32 (+ (JR.i32 (* 2 _y)) _height))) _scale)))))
            (JR.send (JR.get-field f_g _graphics) jm_setTransform_1 _matrix)))
            (lambda ()
            (JR.send _matrix jm_dispose_0))))))
    (define/override (jm_transform_2 _graphics _zoom)
    (let ([_matrix JR.null][_util JR.null][_scale JR.null])
      (let/ec jreturn
        (when (not (is-a? _graphics (SwtDisplayGraphics.jclassValue)))
            (begin
            (jreturn (void))))
        (set! _matrix (Transform.jnew_1 (Display.jm_getDefault_0)))
        (dynamic-wind void (lambda () (begin
            (set! _util (GDUtil.jm_getInstance_0))
            (set! _scale (JR.f32 _zoom))
            (JR.send _matrix jm_setElements_6 _scale 0 0 _scale (JR.f32 (/ (JR.f32 (* (JR.f32 (JR.send _util jm_SceneWindowWidth_0)) (JR.f32 (- 1.0 _scale)))) 2.0)) (JR.f32 (/ (JR.f32 (* (JR.f32 (JR.send _util jm_SceneWindowHeight_0)) (JR.f32 (- 1.0 _scale)))) 2.0)))
            (JR.send (JR.get-field f_g _graphics) jm_setTransform_1 _matrix)))
            (lambda ()
            (JR.send _matrix jm_dispose_0))))))))
(define (GDSwtCameraProjection.jclassValue) GDSwtCameraProjection%)
(JR.registerType "GDSwtCameraProjection" GDSwtCameraProjection%)

(JR.registerClass! GDSwtCameraProjection% GDCameraProjection% #f)

(define (GDSwtCameraProjection.jinit_0 this)
  (GDCameraProjection.jinit_0 this)
  (void))
(define (GDSwtCameraProjection.jnew_0)
  (JR.clinitChain GDCameraProjection%)
  (define this (new GDSwtCameraProjection% [jclass "GDSwtCameraProjection"]))
  (GDSwtCameraProjection.jinit_0 this)
  this)

(define GDSwtCameraProjection_WidthGraphics%
  (class SwtDisplayGraphics%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDSwtCameraProjection_WidthGraphics")
    (field [f_scale 0.0])
    (field [f_origin 0])
    (define/override (jm_drawImage_4 _image _x _y _anchor)
    (let ([_sourceWidth JR.null][_height JR.null][_width JR.null][_left JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
            (set! _sourceWidth (JR.send _image jm_getWidth_0))
            (set! _height (JR.send _image jm_getHeight_0))
            (set! _width (JR.round JR.d2i (JR.f32 (* (JR.f32 _sourceWidth) (JR.get-field f_scale this)))))
            (when (<= _width 0)
                (begin
                (jreturn (void))))
            (set! _left (JR.i32 (+ (JR.get-field f_origin this) (JR.round JR.d2i (JR.f32 (* (JR.f32 (JR.i32 (- _x (JR.get-field f_origin this)))) (JR.get-field f_scale this)))))))
            (set! _dx (if (not (= (bitwise-and _anchor (Graphics.jstatic_RIGHT)) 0)) _width (if (not (= (bitwise-and _anchor (Graphics.jstatic_HCENTER)) 0)) (JR.idiv _width 2) 0)))
            (set! _dy (if (not (= (bitwise-and _anchor (Graphics.jstatic_BOTTOM)) 0)) _height (if (not (= (bitwise-and _anchor (Graphics.jstatic_VCENTER)) 0)) (JR.idiv _height 2) 0)))
            (JR.send (JR.get-field f_g this) jm_drawImage_9 (JR.send _image jm_getImage_0) 0 0 _sourceWidth _height (JR.i32 (- _left _dx)) (JR.i32 (- _y _dy)) _width _height))))))
(define (GDSwtCameraProjection_WidthGraphics.jclassValue) GDSwtCameraProjection_WidthGraphics%)
(JR.registerType "GDSwtCameraProjection_WidthGraphics" GDSwtCameraProjection_WidthGraphics%)

(JR.registerClass! GDSwtCameraProjection_WidthGraphics% SwtDisplayGraphics% #f)

(define (GDSwtCameraProjection_WidthGraphics.jinit_3 this _graphics _scale _origin)
  (SwtDisplayGraphics.jinit_2 this (JR.get-field f_g _graphics) (JR.send _graphics jm_getImage_0))
        
        
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_scale this _scale)
            (JR.set-field! f_origin this _origin))))
(define (GDSwtCameraProjection_WidthGraphics.jnew_3 _graphics _scale _origin)
  (JR.clinitChain SwtDisplayGraphics%)
  (define this (new GDSwtCameraProjection_WidthGraphics% [jclass "GDSwtCameraProjection_WidthGraphics"]))
  (GDSwtCameraProjection_WidthGraphics.jinit_3 this _graphics _scale _origin)
  this)




