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
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../org/allbinary/animation/Animation.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/animation/vector/ARectangleFilledAnimation.rkt" (ARectangleFilledAnimation.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/Animation.rkt"))

(define GDPrimitiveDrawing%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDPrimitiveDrawing")
    (field [f_logUtil JR.null])
    (field [f_animationListArray JR.null])
    (field [f_circularIndexUtil JR.null])
    (field [f_colorAnimationInUseList JR.null])
    (field [f_colorAnimationCacheList JR.null])
    (field [f_aRetangleFilledAnimationInUseList JR.null])
    (field [f_aRetangleFilledAnimationCacheList JR.null])
    (field [f_animationList JR.null])
    (field [f_composite JR.null])
    (field [f_fill 0])
    (field [f_outline 0])
    (field [f_clearBetweenFrames #f])
    (field [f_strokes JR.null])
    (field [f_strokeIndex 0])
    (field [f_nextStroke 0])
    (field [f_absolute #f])
    (field [f_filled #f])
    (field [f_fillOpacity 0])
    (field [f_outlineSize 0])
    (field [f_outlineOpacity 0])
    (define/public (jm_paintStrokes_5 _graphics _list _start _x _y)
    (let ([_end JR.null][_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_stroke JR.null][_radius JR.null][_bx JR.null][_by JR.null][_width JR.null][_height JR.null][_i JR.null])
      (let/ec jreturn
        (set! _end _start)
        (set! _left (Integer.jstatic_MAX_VALUE))
        (set! _top (Integer.jstatic_MAX_VALUE))
        (set! _right (Integer.jstatic_MIN_VALUE))
        (set! _bottom (Integer.jstatic_MIN_VALUE))
        (let/ec jbreak (let jloop () (when (and (< _end (JR.send _list jm_size_0)) (is-a? (JR.send _list jm_get_1 _end) GDPrimitiveDrawing_Stroke%))
                (let/ec jcontinue
            (set! _stroke (JR.send _list jm_get_1 _end))
            (when (or (or (or (or (JR.get-field f_rectangle _stroke) (< (JR.get-field f_outlineAlpha _stroke) 255)) (and (= (JR.get-field f_opacity _stroke) 255) (JR.get-field f_clearBetweenFrames this))) (> (JR.get-field f_thickness _stroke) 0)) (< (JR.get-field f_fill _stroke) 0))
                (begin
                (jbreak (void))))
            (set! _radius (if (JR.get-field f_circle _stroke) (JR.get-field f_size _stroke) (JR.idiv (JR.i32 (+ (JR.get-field f_size _stroke) 1)) 2)))
            (set! _bx (if (JR.get-field f_circle _stroke) (JR.get-field f_x1 _stroke) (JR.get-field f_x2 _stroke)))
            (set! _by (if (JR.get-field f_circle _stroke) (JR.get-field f_y1 _stroke) (JR.get-field f_y2 _stroke)))
            (set! _left (min _left (JR.i32 (- (JR.i32 (+ _x (min (JR.get-field f_x1 _stroke) _bx))) _radius))))
            (set! _right (max _right (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _x (max (JR.get-field f_x1 _stroke) _bx))) _radius)) 1))))
            (set! _top (min _top (JR.i32 (- (JR.i32 (+ _y (min (JR.get-field f_y1 _stroke) _by))) _radius))))
            (set! _bottom (max _bottom (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _y (max (JR.get-field f_y1 _stroke) _by))) _radius)) 1))))
            (set! _end (JR.i32 (+ _end 1)))) (jloop))))
        (when (<= _end (JR.i32 (+ _start 1)))
            (begin
            (jreturn _start)))
        (set! _left (max _left (JR.send _graphics jm_getClipX_0)))
        (set! _top (max _top (JR.send _graphics jm_getClipY_0)))
        (set! _right (min _right (JR.i32 (+ (JR.send _graphics jm_getClipX_0) (JR.send _graphics jm_getClipWidth_0)))))
        (set! _bottom (min _bottom (JR.i32 (+ (JR.send _graphics jm_getClipY_0) (JR.send _graphics jm_getClipHeight_0)))))
        (set! _width (JR.i32 (- _right _left)))
        (set! _height (JR.i32 (- _bottom _top)))
        (when (or (<= _width 0) (<= _height 0))
            (begin
            (jreturn _end)))
        (when (< (JR.length (JR.get-field f_composite this)) (JR.i32 (* _width _height)))
            (begin
            (JR.set-field! f_composite this (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))))
        (Arrays.jm_fill_4 (JR.get-field f_composite this) 0 (JR.i32 (* _width _height)) 0)
        (begin
            (set! _i _start)
            (let/ec jbreak (let jloop () (when (< _i _end)
                (let/ec jcontinue
            (set! _stroke (JR.send _list jm_get_1 _i))
            (JR.send _stroke jm_raster_7 (JR.get-field f_composite this) _left _top _width _height _x _y))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_composite this) 0 _width _left _top _width _height #t)
        (jreturn _end))))
    (define/public (jm_drawBand_3 _x _upper _lower)
    (let ()
      (let/ec jreturn
        (when (or (or (< (JR.length _x) 2) (not (= (JR.length _x) (JR.length _upper)))) (not (= (JR.length _x) (JR.length _lower))))
            (begin
            (jreturn (void))))
        (JR.send (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_add_1 (GDPrimitiveDrawing_Band.jnew_4 _x _upper _lower this)))))
    (define/public (jm_clearShapes_0)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_clear_0)
        (JR.set-field! f_strokeIndex this (JR.get-field f_nextStroke this)))))
    (define/public (jm_rectangle_4 _x _y _x2 _y2)
    (let ()
      (let/ec jreturn
        (JR.send this jm_draw_6 #f _x _y _x2 _y2 1)
        (JR.set-field! f_rectangle (JR.send (JR.get-field f_strokes this) jm_get_1 (JR.i32 (- (JR.get-field f_strokeIndex this) 2))) #t))))
    (define/public (jm_color_2 _changeFill _value)
    (let ()
      (let/ec jreturn
        (if _changeFill
            (begin
            (JR.set-field! f_fill this _value))
            (begin
            (JR.set-field! f_outline this _value))))))
    (define/public (jm_draw_6 _circle _x _y _endX _endY _size)
    (let ([_stroke JR.null])
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (<= (JR.send (JR.get-field f_strokes this) jm_size_0) (JR.get-field f_strokeIndex this))
                (let/ec jcontinue
            (JR.send (JR.get-field f_strokes this) jm_add_1 (GDPrimitiveDrawing_Stroke.jnew_0))) (jloop))))
        (set! _stroke (JR.send (JR.get-field f_strokes this) jm_get_1 (JR.get-field f_strokeIndex this)))
        (JR.update! (JR.get-field f_strokeIndex this) jold (JR.i32 (+ jold 2)))
        (JR.set-field! f_circle _stroke _circle)
        (JR.set-field! f_rectangle _stroke #f)
        (JR.set-field! f_outlineAlpha _stroke (JR.get-field f_outlineOpacity this))
        (JR.set-field! f_x1 _stroke _x)
        (JR.set-field! f_y1 _stroke _y)
        (JR.set-field! f_x2 _stroke _endX)
        (JR.set-field! f_y2 _stroke _endY)
        (JR.set-field! f_size _stroke (max 1 _size))
        (JR.set-field! f_fill _stroke (if (JR.get-field f_filled this) (JR.get-field f_fill this) (JR.i32 (- 1))))
        (JR.set-field! f_opacity _stroke (JR.get-field f_fillOpacity this))
        (JR.set-field! f_outline _stroke (JR.get-field f_outline this))
        (JR.set-field! f_thickness _stroke (JR.get-field f_outlineSize this))
        (JR.send (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_add_1 _stroke))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (when (not (JR.get-field f_clearBetweenFrames this))
            (begin
            (JR.set-field! f_animationList this (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)))
            (jreturn (void))))
        (JR.update! (JR.get-field f_nextStroke this) jold (bitwise-xor jold 1))
        (JR.set-field! f_strokeIndex this (JR.get-field f_nextStroke this))
        (JR.set-field! f_animationList this (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)))
        (JR.send (JR.get-field f_circularIndexUtil this) jm_next_0)
        (JR.send (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_clear_0)
        (JR.send (JR.get-field f_colorAnimationCacheList this) jm_addAllList_1 (JR.get-field f_colorAnimationInUseList this))
        (JR.send (JR.get-field f_colorAnimationInUseList this) jm_clear_0)
        (JR.send (JR.get-field f_aRetangleFilledAnimationCacheList this) jm_addAllList_1 (JR.get-field f_aRetangleFilledAnimationInUseList this))
        (JR.send (JR.get-field f_aRetangleFilledAnimationInUseList this) jm_clear_0))))
    (define/public (jm_addFillColor_1 _basicColor)
    (let ([_colorAnimation JR.null])
      (let/ec jreturn
        (if (= (JR.send (JR.get-field f_colorAnimationCacheList this) jm_size_0) 0)
            (begin
            (set! _colorAnimation (Animation.jnew_0))
            (JR.send _colorAnimation jm_setBasicColorP_1 _basicColor)
            (JR.send (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_add_1 _colorAnimation)
            (JR.send (JR.get-field f_colorAnimationInUseList this) jm_add_1 _colorAnimation))
            (begin
            (set! _colorAnimation (JR.send (JR.get-field f_colorAnimationCacheList this) jm_removeAt_1 (JR.i32 (- (JR.send (JR.get-field f_colorAnimationCacheList this) jm_size_0) 1))))
            (JR.send _colorAnimation jm_setBasicColorP_1 _basicColor)
            (JR.send (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_add_1 _colorAnimation)
            (JR.send (JR.get-field f_colorAnimationInUseList this) jm_add_1 _colorAnimation))))))
    (define/public (jm_addFillRectangle_4 _x _y _x2 _y2)
    (let ([_rectangleFilledAnimation JR.null])
      (let/ec jreturn
        (if (= (JR.send (JR.get-field f_aRetangleFilledAnimationCacheList this) jm_size_0) 0)
            (begin
            (set! _rectangleFilledAnimation (ARectangleFilledAnimation.jnew_0))
            (JR.set-field! f_x _rectangleFilledAnimation _x)
            (JR.set-field! f_y _rectangleFilledAnimation _y)
            (JR.send _rectangleFilledAnimation jm_setWidth_1 (JR.i32 (- _x2 _x)))
            (JR.send _rectangleFilledAnimation jm_setHeight_1 (JR.i32 (- _y2 _y)))
            (JR.send (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_add_1 _rectangleFilledAnimation)
            (JR.send (JR.get-field f_aRetangleFilledAnimationInUseList this) jm_add_1 _rectangleFilledAnimation))
            (begin
            (set! _rectangleFilledAnimation (JR.send (JR.get-field f_aRetangleFilledAnimationCacheList this) jm_removeAt_1 (JR.i32 (- (JR.send (JR.get-field f_aRetangleFilledAnimationCacheList this) jm_size_0) 1))))
            (JR.set-field! f_x _rectangleFilledAnimation _x)
            (JR.set-field! f_y _rectangleFilledAnimation _y)
            (JR.send _rectangleFilledAnimation jm_setWidth_1 (JR.i32 (- _x2 _x)))
            (JR.send _rectangleFilledAnimation jm_setHeight_1 (JR.i32 (- _y2 _y)))
            (JR.send (vector-ref (JR.get-field f_animationListArray this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)) jm_add_1 _rectangleFilledAnimation)
            (JR.send (JR.get-field f_aRetangleFilledAnimationInUseList this) jm_add_1 _rectangleFilledAnimation))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_animationList JR.null][_size JR.null][_end JR.null][_index JR.null])
      (let/ec jreturn
        (set! _animationList (JR.get-field f_animationList this))
        (set! _size (JR.send _animationList jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (is-a? (JR.send _animationList jm_get_1 _index) GDPrimitiveDrawing_Stroke%)
                (begin
                (set! _end (JR.send this jm_paintStrokes_5 _graphics _animationList _index _x _y))
                (when (> _end _index)
                    (begin
                    (set! _index (JR.i32 (- _end 1)))
                    (jcontinue (void))))))
            (JR.send (JR.send _animationList jm_get_1 _index) jm_paintXY_3 _graphics _x _y))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ([_animationList JR.null][_size JR.null][_animation JR.null][_index JR.null])
      (let/ec jreturn
        (set! _animationList (JR.get-field f_animationList this))
        (set! _size (JR.send _animationList jm_size_0))
        (set! _animation JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _animation (JR.send _animationList jm_get_1 _index))
            (JR.send _animation jm_paintThreedXYZ_4 _graphics _x _y _z))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDPrimitiveDrawing.jclassValue) GDPrimitiveDrawing%)
(JR.registerType "GDPrimitiveDrawing" GDPrimitiveDrawing%)

(JR.registerClass! GDPrimitiveDrawing% Animation% #f)

(define (GDPrimitiveDrawing.jinit_0 this)
  (Animation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_animationListArray this (vector (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0)))
    (set-field! f_circularIndexUtil this (CircularIndexUtil.jm_createInstance_1 (JR.length (JR.get-field f_animationListArray this))))
    (set-field! f_colorAnimationInUseList this (BasicArrayListD.jnew_0))
    (set-field! f_colorAnimationCacheList this (BasicArrayListD.jnew_0))
    (set-field! f_aRetangleFilledAnimationInUseList this (BasicArrayListD.jnew_0))
    (set-field! f_aRetangleFilledAnimationCacheList this (BasicArrayListD.jnew_0))
    (set-field! f_animationList this (vector-ref (JR.get-field f_animationListArray this) (JR.i32 (- (JR.length (JR.get-field f_animationListArray this)) 1))))
    (set-field! f_composite this (JR.newTypedArray #\I 0 0))
    (set-field! f_fill this #xffffff)
    
    (set-field! f_clearBetweenFrames this #t)
    (set-field! f_strokes this (ArrayList.jnew_0))
    
    
    
    (set-field! f_filled this #t)
    (set-field! f_fillOpacity this 255)
    (set-field! f_outlineSize this 1)
    (set-field! f_outlineOpacity this 255)
  (void))
(define (GDPrimitiveDrawing.jnew_0)
  (JR.clinitChain Animation%)
  (define this (new GDPrimitiveDrawing% [jclass "GDPrimitiveDrawing"]))
  (GDPrimitiveDrawing.jinit_0 this)
  this)

(define (GDPrimitiveDrawing.jm_over_2 _foreground _background)
  (JR.clinitChain Animation%)
    (let ([_front JR.null][_back JR.null][_alpha JR.null][_result JR.null][_channel JR.null][_shift JR.null])
      (let/ec jreturn
        (set! _front (JR.urshift _foreground 24))
        (set! _back (JR.idiv (JR.i32 (* (JR.urshift _background 24) (JR.i32 (- 255 _front)))) 255))
        (when (= _back 0)
            (begin
            (jreturn _foreground)))
        (set! _alpha (JR.i32 (+ _front _back)))
        (set! _result (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))))
        (begin
            (set! _shift 0)
            (let/ec jbreak (let jloop () (when (<= _shift 16)
                (let/ec jcontinue
            (set! _channel (JR.idiv (JR.i32 (+ (JR.i32 (* (bitwise-and (arithmetic-shift _foreground (- (bitwise-and _shift 31))) 255) _front)) (JR.i32 (* (bitwise-and (arithmetic-shift _background (- (bitwise-and _shift 31))) 255) _back)))) _alpha))
            (set! _result (bitwise-ior _result (JR.i32 (arithmetic-shift _channel (bitwise-and _shift 31))))))
                (set! _shift (JR.i32 (+ _shift 8))) (jloop)))))
        (jreturn _result))))

(define GDPrimitiveDrawing_Stroke%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDPrimitiveDrawing_Stroke")
    (field [f_x1 0])
    (field [f_y1 0])
    (field [f_x2 0])
    (field [f_y2 0])
    (field [f_size 0])
    (field [f_fill 0])
    (field [f_outline 0])
    (field [f_thickness 0])
    (field [f_opacity 0])
    (field [f_circle #f])
    (field [f_rectangle #f])
    (field [f_outlineAlpha 0])
    (field [f_pixels JR.null])
    (define/public (jm_paintWithOutline_5 _graphics _ax _ay _bx _by)
    (let ([_sizeRadius JR.null][_extent JR.null][_minX JR.null][_minY JR.null][_maxX JR.null][_maxY JR.null][_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_width JR.null][_height JR.null][_inside JR.null][_outside JR.null][_dx JR.null][_dy JR.null][_length JR.null][_edge JR.null][_index JR.null][_s JR.null][_x JR.null][_y JR.null][_square JR.null][_distance JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
            (set! _sizeRadius (if (JR.get-field f_rectangle this) 0 (if (JR.get-field f_circle this) (JR.toDouble (JR.get-field f_size this)) (* (JR.toDouble (JR.get-field f_size this)) 0.5))))
            (set! _extent (JR.i32 (+ (JR.castIntegral 'INT (ceil _sizeRadius)) (JR.get-field f_thickness this))))
            (set! _minX (min _ax _bx))
            (set! _minY (min _ay _by))
            (set! _maxX (max _ax _bx))
            (set! _maxY (max _ay _by))
            (set! _left (max (JR.send _graphics jm_getClipX_0) (JR.i32 (- _minX _extent))))
            (set! _top (max (JR.send _graphics jm_getClipY_0) (JR.i32 (- _minY _extent))))
            (set! _right (min (JR.i32 (+ (JR.send _graphics jm_getClipX_0) (JR.send _graphics jm_getClipWidth_0))) (JR.i32 (+ (JR.i32 (+ _maxX _extent)) 1))))
            (set! _bottom (min (JR.i32 (+ (JR.send _graphics jm_getClipY_0) (JR.send _graphics jm_getClipHeight_0))) (JR.i32 (+ (JR.i32 (+ _maxY _extent)) 1))))
            (set! _width (JR.i32 (- _right _left)))
            (set! _height (JR.i32 (- _bottom _top)))
            (when (or (<= _width 0) (<= _height 0))
                (begin
                (jreturn (void))))
            (when (< (JR.length (JR.get-field f_pixels this)) (JR.i32 (* _width _height)))
                (begin
                (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))))
            (set! _inside (if (< (JR.get-field f_fill this) 0) 0 (bitwise-ior (JR.i32 (arithmetic-shift (JR.get-field f_opacity this) (bitwise-and 24 31))) (bitwise-and (JR.get-field f_fill this) #xffffff))))
            (set! _outside (if (< (JR.get-field f_outline this) 0) 0 (bitwise-ior (JR.i32 (arithmetic-shift (JR.get-field f_outlineAlpha this) (bitwise-and 24 31))) (bitwise-and (JR.get-field f_outline this) #xffffff))))
            (set! _dx (JR.toDouble (JR.i32 (- _bx _ax))))
            (set! _dy (JR.toDouble (JR.i32 (- _by _ay))))
            (set! _length (+ (* _dx _dx) (* _dy _dy)))
            (set! _edge (+ _sizeRadius (JR.toDouble (JR.get-field f_thickness this))))
            (set! _index 0)
            (begin
                (set! _row _top)
                (let/ec jbreak (let jloop () (when (< _row _bottom)
                    (let/ec jcontinue
                (begin
                    (set! _col _left)
                    (let/ec jbreak (let jloop () (when (< _col _right)
                        (let/ec jcontinue
                    (if (JR.get-field f_rectangle this)
                        (begin
                        (set! _distance (max (max (JR.i32 (- _minX _col)) (JR.i32 (+ (JR.i32 (- _col _maxX)) 1))) (max (JR.i32 (- _minY _row)) (JR.i32 (+ (JR.i32 (- _row _maxY)) 1)))))
                        (vector-set! (JR.get-field f_pixels this) (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue) (if (<= _distance 0) _inside (if (<= _distance (JR.get-field f_thickness this)) _outside 0))))
                        (begin
                        (set! _s (if (= _length 0.0) 0 (min 1 (max 0 (JR.fdiv (+ (* (JR.toDouble (JR.i32 (- _col _ax))) _dx) (* (JR.toDouble (JR.i32 (- _row _ay))) _dy)) _length)))))
                        (set! _x (- (JR.toDouble (JR.i32 (- _col _ax))) (* _s _dx)))
                        (set! _y (- (JR.toDouble (JR.i32 (- _row _ay))) (* _s _dy)))
                        (set! _square (+ (* _x _x) (* _y _y)))
                        (vector-set! (JR.get-field f_pixels this) (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue) (if (<= _square (* _sizeRadius _sizeRadius)) _inside (if (<= _square (* _edge _edge)) _outside 0))))))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop)))))
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 _width _left _top _width _height #t))))
    (define/public (jm_paintFill_5 _graphics _ax _ay _bx _by)
    (let ([_radius JR.null][_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_width JR.null][_height JR.null])
      (let/ec jreturn
            (when (or (= (JR.get-field f_opacity this) 0) (< (JR.get-field f_fill this) 0))
                (begin
                (jreturn (void))))
            (set! _radius (if (JR.get-field f_circle this) (JR.get-field f_size this) (JR.idiv (JR.i32 (+ (JR.get-field f_size this) 1)) 2)))
            (set! _left (max (JR.send _graphics jm_getClipX_0) (JR.i32 (- (min _ax _bx) _radius))))
            (set! _top (max (JR.send _graphics jm_getClipY_0) (JR.i32 (- (min _ay _by) _radius))))
            (set! _right (min (JR.i32 (+ (JR.send _graphics jm_getClipX_0) (JR.send _graphics jm_getClipWidth_0))) (JR.i32 (+ (JR.i32 (+ (max _ax _bx) _radius)) 1))))
            (set! _bottom (min (JR.i32 (+ (JR.send _graphics jm_getClipY_0) (JR.send _graphics jm_getClipHeight_0))) (JR.i32 (+ (JR.i32 (+ (max _ay _by) _radius)) 1))))
            (set! _width (JR.i32 (- _right _left)))
            (set! _height (JR.i32 (- _bottom _top)))
            (when (or (<= _width 0) (<= _height 0))
                (begin
                (jreturn (void))))
            (when (< (JR.length (JR.get-field f_pixels this)) (JR.i32 (* _width _height)))
                (begin
                (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))))
            (Arrays.jm_fill_4 (JR.get-field f_pixels this) 0 (JR.i32 (* _width _height)) 0)
            (JR.send this jm_raster_7 (JR.get-field f_pixels this) _left _top _width _height (JR.i32 (- _ax (JR.get-field f_x1 this))) (JR.i32 (- _ay (JR.get-field f_y1 this))))
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 _width _left _top _width _height #t))))
    (define/public (jm_raster_7 _buffer _minX _minY _width _height _originX _originY)
    (let ([_ax JR.null][_ay JR.null][_bx JR.null][_by JR.null][_radius JR.null][_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_color JR.null][_dx JR.null][_dy JR.null][_length JR.null][_extent JR.null][_index JR.null][_t JR.null][_x JR.null][_y JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
            (when (or (= (JR.get-field f_opacity this) 0) (< (JR.get-field f_fill this) 0))
                (begin
                (jreturn (void))))
            (set! _ax (JR.i32 (+ _originX (JR.get-field f_x1 this))))
            (set! _ay (JR.i32 (+ _originY (JR.get-field f_y1 this))))
            (set! _bx (if (JR.get-field f_circle this) _ax (JR.i32 (+ _originX (JR.get-field f_x2 this)))))
            (set! _by (if (JR.get-field f_circle this) _ay (JR.i32 (+ _originY (JR.get-field f_y2 this)))))
            (set! _radius (if (JR.get-field f_circle this) (JR.get-field f_size this) (JR.idiv (JR.i32 (+ (JR.get-field f_size this) 1)) 2)))
            (set! _left (max _minX (JR.i32 (- (min _ax _bx) _radius))))
            (set! _top (max _minY (JR.i32 (- (min _ay _by) _radius))))
            (set! _right (min (JR.i32 (+ _minX _width)) (JR.i32 (+ (JR.i32 (+ (max _ax _bx) _radius)) 1))))
            (set! _bottom (min (JR.i32 (+ _minY _height)) (JR.i32 (+ (JR.i32 (+ (max _ay _by) _radius)) 1))))
            (set! _color (bitwise-ior (JR.i32 (arithmetic-shift (JR.get-field f_opacity this) (bitwise-and 24 31))) (bitwise-and (JR.get-field f_fill this) #xffffff)))
            (set! _dx (JR.toDouble (JR.i32 (- _bx _ax))))
            (set! _dy (JR.toDouble (JR.i32 (- _by _ay))))
            (set! _length (+ (* _dx _dx) (* _dy _dy)))
            (set! _extent (if (JR.get-field f_circle this) (JR.toDouble (JR.get-field f_size this)) (* (JR.toDouble (JR.get-field f_size this)) 0.5)))
            (begin
                (set! _row _top)
                (let/ec jbreak (let jloop () (when (< _row _bottom)
                    (let/ec jcontinue
                (set! _index (JR.i32 (- (JR.i32 (+ (JR.i32 (* (JR.i32 (- _row _minY)) _width)) _left)) _minX)))
                (begin
                    (set! _col _left)
                    (let/ec jbreak (let jloop () (when (< _col _right)
                        (let/ec jcontinue
                    (set! _t (if (= _length 0.0) 0 (max 0 (min 1 (JR.fdiv (+ (* (JR.toDouble (JR.i32 (- _col _ax))) _dx) (* (JR.toDouble (JR.i32 (- _row _ay))) _dy)) _length)))))
                    (set! _x (- (JR.toDouble (JR.i32 (- _col _ax))) (* _t _dx)))
                    (set! _y (- (JR.toDouble (JR.i32 (- _row _ay))) (* _t _dy)))
                    (when (<= (+ (* _x _x) (* _y _y)) (* _extent _extent))
                        (begin
                        (vector-set! _buffer _index (GDPrimitiveDrawing.jm_over_2 _color (vector-ref _buffer _index)))))
                    (set! _index (JR.i32 (+ _index 1))))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_ax JR.null][_ay JR.null][_radius JR.null][_i JR.null][_bx JR.null][_by JR.null][_horizontal JR.null][_first JR.null][_color JR.null][_dx JR.null][_dy JR.null][_index JR.null])
      (let/ec jreturn
            (set! _ax (JR.i32 (+ _x (JR.get-field f_x1 this))))
            (set! _ay (JR.i32 (+ _y (JR.get-field f_y1 this))))
            (when (or (JR.get-field f_rectangle this) (< (JR.get-field f_outlineAlpha this) 255))
                (begin
                (JR.send this jm_paintWithOutline_5 _graphics _ax _ay (if (JR.get-field f_circle this) _ax (JR.i32 (+ _x (JR.get-field f_x2 this)))) (if (JR.get-field f_circle this) _ay (JR.i32 (+ _y (JR.get-field f_y2 this)))))
                (jreturn (void))))
            (when (< (JR.get-field f_opacity this) 255)
                (begin
                (JR.send this jm_paintFill_5 _graphics _ax _ay (if (JR.get-field f_circle this) _ax (JR.i32 (+ _x (JR.get-field f_x2 this)))) (if (JR.get-field f_circle this) _ay (JR.i32 (+ _y (JR.get-field f_y2 this)))))))
            (when (JR.get-field f_circle this)
                (begin
                (when (and (>= (JR.get-field f_fill this) 0) (= (JR.get-field f_opacity this) 255))
                    (begin
                    (JR.send _graphics jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_fill this)))
                    (JR.send _graphics jm_fillArc_6 (JR.i32 (- _ax (JR.get-field f_size this))) (JR.i32 (- _ay (JR.get-field f_size this))) (JR.i32 (* 2 (JR.get-field f_size this))) (JR.i32 (* 2 (JR.get-field f_size this))) 0 360)))
                (when (>= (JR.get-field f_outline this) 0)
                    (begin
                    (JR.send _graphics jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_outline this)))
                    (begin
                        (set! _i 0)
                        (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_thickness this))
                            (let/ec jcontinue
                        (set! _radius (JR.i32 (+ (JR.get-field f_size this) _i)))
                        (JR.send _graphics jm_drawArc_6 (JR.i32 (- _ax _radius)) (JR.i32 (- _ay _radius)) (JR.i32 (* 2 _radius)) (JR.i32 (* 2 _radius)) 0 360))
                            (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
                (jreturn (void))))
            (set! _bx (JR.i32 (+ _x (JR.get-field f_x2 this))))
            (set! _by (JR.i32 (+ _y (JR.get-field f_y2 this))))
            (set! _horizontal (>= (JR.i32 (abs (JR.i32 (- _bx _ax)))) (JR.i32 (abs (JR.i32 (- _by _ay))))))
            (set! _first (JR.i32 (- (JR.idiv (JR.get-field f_size this) 2))))
            (begin
                (set! _index (JR.i32 (- (JR.get-field f_thickness this))))
                (let/ec jbreak (let jloop () (when (< _index (JR.i32 (+ (JR.get-field f_size this) (JR.get-field f_thickness this))))
                    (let/ec jcontinue
                (when (and (and (>= _index 0) (< _index (JR.get-field f_size this))) (< (JR.get-field f_opacity this) 255))
                    (begin
                    (jcontinue (void))))
                (set! _color (if (or (< _index 0) (>= _index (JR.get-field f_size this))) (JR.get-field f_outline this) (JR.get-field f_fill this)))
                (when (< _color 0)
                    (begin
                    (jcontinue (void))))
                (JR.send _graphics jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) _color))
                (set! _dx (if _horizontal 0 (JR.i32 (+ _first _index))))
                (set! _dy (if _horizontal (JR.i32 (+ _first _index)) 0))
                (JR.send _graphics jm_drawLine_4 (JR.i32 (+ _ax _dx)) (JR.i32 (+ _ay _dy)) (JR.i32 (+ _bx _dx)) (JR.i32 (+ _by _dy))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDPrimitiveDrawing_Stroke.jclassValue) GDPrimitiveDrawing_Stroke%)
(JR.registerType "GDPrimitiveDrawing_Stroke" GDPrimitiveDrawing_Stroke%)

(JR.registerClass! GDPrimitiveDrawing_Stroke% Animation% #f)

(define (GDPrimitiveDrawing_Stroke.jinit_0 this)
  (Animation.jinit_0 this)
        
        
        
        
        
        
        
        
        
        
        
        
        (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
  (void))
(define (GDPrimitiveDrawing_Stroke.jnew_0)
  (JR.clinitChain Animation%)
  (define this (new GDPrimitiveDrawing_Stroke% [jclass "GDPrimitiveDrawing_Stroke"]))
  (GDPrimitiveDrawing_Stroke.jinit_0 this)
  this)


; A filled strip between two sampled curves sharing ascending horizontal coordinates. 
(define GDPrimitiveDrawing_Band%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDPrimitiveDrawing_Band")
    (field [f_x JR.null])
    (field [f_upper JR.null])
    (field [f_lower JR.null])
    (field [f_fill 0])
    (field [f_outline 0])
    (field [f_thickness 0])
    (define/override (jm_paintXY_3 _graphics _left _top)
    (let ([_min JR.null][_max JR.null][_start JR.null][_width JR.null][_end JR.null][_fraction JR.null][_a JR.null][_b JR.null][_column JR.null][_i JR.null][_last JR.null][_offset JR.null])
      (let/ec jreturn
            (when (>= (JR.get-field f_fill this) 0)
                (begin
                (JR.send _graphics jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_fill this)))
                (set! _min (JR.i32 (- (JR.send _graphics jm_getClipX_0) _left)))
                (set! _max (JR.i32 (+ _min (JR.send _graphics jm_getClipWidth_0))))
                (begin
                    (set! _i 1)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_x this)))
                        (let/ec jcontinue
                    (set! _start (vector-ref (JR.get-field f_x this) (JR.i32 (- _i 1))))
                    (set! _width (JR.i32 (- (vector-ref (JR.get-field f_x this) _i) _start)))
                    (set! _end (min _max (vector-ref (JR.get-field f_x this) _i)))
                    (begin
                        (set! _column (max _min _start))
                        (let/ec jbreak (let jloop () (when (< _column _end)
                            (let/ec jcontinue
                        (set! _fraction (JR.fdiv (JR.toDouble (JR.i32 (- _column _start))) (JR.toDouble _width)))
                        (set! _a (JR.i32 (+ (vector-ref (JR.get-field f_upper this) (JR.i32 (- _i 1))) (JR.castIntegral 'INT (JR.round JR.d2l (* _fraction (JR.toDouble (JR.i32 (- (vector-ref (JR.get-field f_upper this) _i) (vector-ref (JR.get-field f_upper this) (JR.i32 (- _i 1))))))))))))
                        (set! _b (JR.i32 (+ (vector-ref (JR.get-field f_lower this) (JR.i32 (- _i 1))) (JR.castIntegral 'INT (JR.round JR.d2l (* _fraction (JR.toDouble (JR.i32 (- (vector-ref (JR.get-field f_lower this) _i) (vector-ref (JR.get-field f_lower this) (JR.i32 (- _i 1))))))))))))
                        (JR.send _graphics jm_drawLine_4 (JR.i32 (+ _left _column)) (JR.i32 (+ _top _a)) (JR.i32 (+ _left _column)) (JR.i32 (+ _top _b))))
                            (set! _column (JR.i32 (+ _column 1))) (jloop))))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
            (when (< (JR.get-field f_outline this) 0)
                (begin
                (jreturn (void))))
            (JR.send _graphics jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_outline this)))
            (begin
                (set! _offset 0)
                (let/ec jbreak (let jloop () (when (< _offset (JR.get-field f_thickness this))
                    (let/ec jcontinue
                (begin
                    (set! _i 1)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_x this)))
                        (let/ec jcontinue
                    (JR.send _graphics jm_drawLine_4 (JR.i32 (+ _left (vector-ref (JR.get-field f_x this) (JR.i32 (- _i 1))))) (JR.i32 (- (JR.i32 (+ _top (vector-ref (JR.get-field f_upper this) (JR.i32 (- _i 1))))) _offset)) (JR.i32 (+ _left (vector-ref (JR.get-field f_x this) _i))) (JR.i32 (- (JR.i32 (+ _top (vector-ref (JR.get-field f_upper this) _i))) _offset)))
                    (JR.send _graphics jm_drawLine_4 (JR.i32 (+ _left (vector-ref (JR.get-field f_x this) (JR.i32 (- _i 1))))) (JR.i32 (+ (JR.i32 (+ _top (vector-ref (JR.get-field f_lower this) (JR.i32 (- _i 1))))) _offset)) (JR.i32 (+ _left (vector-ref (JR.get-field f_x this) _i))) (JR.i32 (+ (JR.i32 (+ _top (vector-ref (JR.get-field f_lower this) _i))) _offset))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (set! _last (JR.i32 (- (JR.length (JR.get-field f_x this)) 1)))
                (JR.send _graphics jm_drawLine_4 (JR.i32 (+ (JR.i32 (+ _left (vector-ref (JR.get-field f_x this) _last))) _offset)) (JR.i32 (+ _top (vector-ref (JR.get-field f_upper this) _last))) (JR.i32 (+ (JR.i32 (+ _left (vector-ref (JR.get-field f_x this) _last))) _offset)) (JR.i32 (+ _top (vector-ref (JR.get-field f_lower this) _last)))))
                    (set! _offset (JR.i32 (+ _offset 1))) (jloop))))))))))
(define (GDPrimitiveDrawing_Band.jclassValue) GDPrimitiveDrawing_Band%)
(JR.registerType "GDPrimitiveDrawing_Band" GDPrimitiveDrawing_Band%)

(JR.registerClass! GDPrimitiveDrawing_Band% Animation% #f)

(define (GDPrimitiveDrawing_Band.jinit_4 this _x _upper _lower _painter)
  (Animation.jinit_0 this)
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_x this _x)
            (JR.set-field! f_upper this _upper)
            (JR.set-field! f_lower this _lower)
            (JR.set-field! f_fill this (if (and (JR.get-field f_filled _painter) (> (JR.get-field f_fillOpacity _painter) 0)) (JR.get-field f_fill _painter) (JR.i32 (- 1))))
            (JR.set-field! f_outline this (if (> (JR.get-field f_outlineOpacity _painter) 0) (JR.get-field f_outline _painter) (JR.i32 (- 1))))
            (JR.set-field! f_thickness this (JR.get-field f_outlineSize _painter)))))
(define (GDPrimitiveDrawing_Band.jnew_4 _x _upper _lower _painter)
  (JR.clinitChain Animation%)
  (define this (new GDPrimitiveDrawing_Band% [jclass "GDPrimitiveDrawing_Band"]))
  (GDPrimitiveDrawing_Band.jinit_4 this _x _upper _lower _painter)
  this)




