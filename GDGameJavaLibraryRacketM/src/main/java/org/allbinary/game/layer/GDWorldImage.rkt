#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Graphics.rkt" (Graphics.jstatic_LEFT Graphics.jstatic_TOP)])
(lazy-require ["../../../../javax/microedition/lcdui/Image.rkt" (Image.jm_createImage_1 Image.jm_createRGBImage_4)])
(provide (all-defined-out))

; Unscaled single-frame scene images, projected around the sprite center. 
(define GDWorldImage%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDWorldImage")
    (field [f_source JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_original JR.null])
    (field [f_suppliedFrame #f])
    (field [f_rotated JR.null])
    (field [f_lastWidth 0])
    (field [f_lastHeight 0])
    (field [f_lastAngle 0])
    (field [f_panelPixels JR.null])
    (field [f_panelWidth 0])
    (field [f_panelHeight 0])
    (field [f_panelBorders JR.null])
    (field [f_tiledPanel #f])
    (field [f_lastAlpha 0])
    (field [f_translucent JR.null])
    (field [f_repeated JR.null])
    (field [f_lastTint 0])
    (define/public (jm_setFrame_1 _pixels)
    (let ()
      (let/ec jreturn
        (when (not (= (JR.length _pixels) (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Incorrect frame dimensions"))))
        (when (not (= (JR.length (JR.get-field f_original this)) (JR.length _pixels)))
            (begin
            (JR.set-field! f_original this (JR.newTypedArray #\I 0 (JR.length _pixels)))))
        (JR.arraycopy _pixels 0 (JR.get-field f_original this) 0 (JR.length _pixels))
        (JR.set-field! f_suppliedFrame this #t)
        (JR.set-field! f_lastAngle this (JR.i32 (- 1))))))
    (define/public (jm_getSource_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_source this)))))
    (define/public (jm_filter_3 _type _amount _color)
    (let ([_pixels JR.null][_result JR.null][_size JR.null][_pixelate JR.null][_index JR.null][_col JR.null][_row JR.null][_sx JR.null][_sy JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _pixels (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
        (set! _result (JR.newTypedArray #\I 0 (JR.length _pixels)))
        (JR.send (JR.get-field f_source this) jm_getRGB_7 _pixels 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this))
        (set! _size (max 1 (min _amount (max (JR.get-field f_width this) (JR.get-field f_height this)))))
        (set! _pixelate (equal? _type "Pixelate"))
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (< _y (JR.get-field f_height this))
                (let/ec jcontinue
            (begin
                (set! _x 0)
                (let/ec jbreak (let jloop () (when (< _x (JR.get-field f_width this))
                    (let/ec jcontinue
                (set! _index (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_width this))) _x)))
                (if _pixelate
                    (begin
                    (set! _sx (min (JR.i32 (- (JR.get-field f_width this) 1)) (JR.i32 (+ (JR.i32 (* (JR.idiv _x _size) _size)) (JR.idiv _size 2)))))
                    (set! _sy (min (JR.i32 (- (JR.get-field f_height this) 1)) (JR.i32 (+ (JR.i32 (* (JR.idiv _y _size) _size)) (JR.idiv _size 2)))))
                    (vector-set! _result _index (vector-ref _pixels (JR.i32 (+ (JR.i32 (* _sy (JR.get-field f_width this))) _sx)))))
                    (begin
                    (vector-set! _result _index (vector-ref _pixels _index))
                    (when (> (JR.urshift (vector-ref _pixels _index) 24) 0)
                        (begin
                        (jcontinue (void))))
                    (begin
                        (set! _row (max 0 (JR.i32 (- _y _size))))
                        (let/ec jbreak (let jloop () (when (<= _row (min (JR.i32 (- (JR.get-field f_height this) 1)) (JR.i32 (+ _y _size))))
                            (let/ec jcontinue
                        (begin
                            (set! _col (max 0 (JR.i32 (- _x _size))))
                            (let/ec jbreak (let jloop () (when (<= _col (min (JR.i32 (- (JR.get-field f_width this) 1)) (JR.i32 (+ _x _size))))
                                (let/ec jcontinue
                            (when (and (<= (JR.i32 (+ (JR.i32 (* (JR.i32 (- _col _x)) (JR.i32 (- _col _x)))) (JR.i32 (* (JR.i32 (- _row _y)) (JR.i32 (- _row _y)))))) (JR.i32 (* _size _size))) (> (JR.urshift (vector-ref _pixels (JR.i32 (+ (JR.i32 (* _row (JR.get-field f_width this))) _col))) 24) 0))
                                (begin
                                (vector-set! _result _index _color)
                                (jbreak (void)))))
                                (set! _col (JR.i32 (+ _col 1))) (jloop)))))
                        (when (= (vector-ref _result _index) _color)
                            (begin
                            (jbreak (void)))))
                            (set! _row (JR.i32 (+ _row 1))) (jloop))))))))
                    (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                (set! _y (JR.i32 (+ _y 1))) (jloop)))))
        (jreturn (GDWorldImage.jnew_1 (Image.jm_createRGBImage_4 _result (JR.get-field f_width this) (JR.get-field f_height this) #t))))))
    (define/public (jm_panel_7 _graphics _x _y _w _h _borders _tiled)
    (let ([_sy JR.null][_sx JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
        (when (or (or (<= _w 0) (<= _h 0)) (> (JR.i64 (* (JR.castIntegral 'LONG _w) _h)) 4194304))
            (begin
            (jreturn (void))))
        (when (or (or (or (not (= (JR.get-field f_panelWidth this) _w)) (not (= (JR.get-field f_panelHeight this) _h))) (not (eq? (JR.get-field f_panelBorders this) _borders))) (not (eq? (JR.get-field f_tiledPanel this) _tiled)))
            (begin
            (when (= (JR.length (JR.get-field f_original this)) 0)
                (begin
                (JR.set-field! f_original this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
                (JR.send (JR.get-field f_source this) jm_getRGB_7 (JR.get-field f_original this) 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this))))
            (when (not (= (JR.length (JR.get-field f_panelPixels this)) (JR.i32 (* _w _h))))
                (begin
                (JR.set-field! f_panelPixels this (JR.newTypedArray #\I 0 (JR.i32 (* _w _h))))))
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _h)
                    (let/ec jcontinue
                (set! _sy (GDWorldImage.jm_panelCoordinate_6 _row _h (JR.get-field f_height this) (vector-ref _borders 1) (vector-ref _borders 3) _tiled))
                (begin
                    (set! _col 0)
                    (let/ec jbreak (let jloop () (when (< _col _w)
                        (let/ec jcontinue
                    (set! _sx (GDWorldImage.jm_panelCoordinate_6 _col _w (JR.get-field f_width this) (vector-ref _borders 0) (vector-ref _borders 2) _tiled))
                    (vector-set! (JR.get-field f_panelPixels this) (JR.i32 (+ (JR.i32 (* _row _w)) _col)) (vector-ref (JR.get-field f_original this) (JR.i32 (+ (JR.i32 (* _sy (JR.get-field f_width this))) _sx)))))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop)))))
            (JR.set-field! f_panelWidth this _w)
            (JR.set-field! f_panelHeight this _h)
            (JR.set-field! f_panelBorders this _borders)
            (JR.set-field! f_tiledPanel this _tiled)))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_panelPixels this) 0 _w _x _y _w _h #t))))
    (define/public (jm_tileImage_1 _opacity)
    (let ([_tinted JR.null][_alpha JR.null][_i JR.null])
      (let/ec jreturn
        (when (>= _opacity 255)
            (begin
            (jreturn (JR.get-field f_source this))))
        (when (not (= (JR.get-field f_lastAlpha this) _opacity))
            (begin
            (set! _tinted (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
            (JR.send (JR.get-field f_source this) jm_getRGB_7 _tinted 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length _tinted))
                    (let/ec jcontinue
                (set! _alpha (JR.idiv (JR.i32 (* (JR.urshift (vector-ref _tinted _i) 24) _opacity)) 255))
                (vector-set! _tinted _i (bitwise-ior (bitwise-and (vector-ref _tinted _i) #xffffff) (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.set-field! f_translucent this (vector (Image.jm_createRGBImage_4 _tinted (JR.get-field f_width this) (JR.get-field f_height this) #t)))
            (JR.set-field! f_lastAlpha this _opacity)))
        (jreturn (vector-ref (JR.get-field f_translucent this) 0)))))
    (define/public (jm_repeatedTile_0)
    (let ([_width JR.null][_height JR.null][_sourcePixels JR.null][_pixels JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (when (= (JR.length (JR.get-field f_repeated this)) 0)
            (begin
            (set! _width (JR.i32 (* (JR.idiv 256 (JR.get-field f_width this)) (JR.get-field f_width this))))
            (set! _height (JR.i32 (* (JR.idiv 256 (JR.get-field f_height this)) (JR.get-field f_height this))))
            (set! _sourcePixels (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
            (JR.send (JR.get-field f_source this) jm_getRGB_7 _sourcePixels 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this))
            (set! _pixels (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
            (begin
                (set! _y 0)
                (let/ec jbreak (let jloop () (when (< _y _height)
                    (let/ec jcontinue
                (begin
                    (set! _x 0)
                    (let/ec jbreak (let jloop () (when (< _x _width)
                        (let/ec jcontinue
                    (JR.arraycopy _sourcePixels (JR.i32 (* (JR.irem _y (JR.get-field f_height this)) (JR.get-field f_width this))) _pixels (JR.i32 (+ (JR.i32 (* _y _width)) _x)) (JR.get-field f_width this)))
                        (set! _x (JR.i32 (+ _x (JR.get-field f_width this)))) (jloop))))))
                    (set! _y (JR.i32 (+ _y 1))) (jloop)))))
            (JR.set-field! f_repeated this (vector (Image.jm_createRGBImage_4 _pixels _width _height #t)))))
        (jreturn (vector-ref (JR.get-field f_repeated this) 0)))))
    (define/public (jm_tile_8 _graphics _x _y _w _h _offsetX _offsetY _opacity)
    (let ([_repeat JR.null][_tile JR.null][_tileWidth JR.null][_tileHeight JR.null][_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_sy JR.null][_rows JR.null][_sx JR.null][_columns JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
        (when (<= _opacity 0)
            (begin
            (jreturn (void))))
        (set! _repeat (and (and (and (and (and (and (not (JR.get-field f_suppliedFrame this)) (>= _opacity 255)) (> (JR.get-field f_width this) 0)) (> (JR.get-field f_height this) 0)) (<= (JR.get-field f_width this) 128)) (<= (JR.get-field f_height this) 128)) (> (JR.i64 (* (JR.castIntegral 'LONG _w) _h)) (JR.i64 (* 256 256)))))
        (set! _tile (if (JR.get-field f_suppliedFrame this) (JR.get-field f_source this) (if _repeat (JR.send this jm_repeatedTile_0) (JR.send this jm_tileImage_1 _opacity))))
        (set! _tileWidth (JR.send _tile jm_getWidth_0))
        (set! _tileHeight (JR.send _tile jm_getHeight_0))
        (set! _left (max _x (JR.send _graphics jm_getClipX_0)))
        (set! _top (max _y (JR.send _graphics jm_getClipY_0)))
        (set! _right (min (JR.i32 (+ _x _w)) (JR.i32 (+ (JR.send _graphics jm_getClipX_0) (JR.send _graphics jm_getClipWidth_0)))))
        (set! _bottom (min (JR.i32 (+ _y _h)) (JR.i32 (+ (JR.send _graphics jm_getClipY_0) (JR.send _graphics jm_getClipHeight_0)))))
        (begin
            (set! _row _top)
            (let/ec jbreak (let jloop () (when (< _row _bottom)
                (let/ec jcontinue
            (set! _sy (floorMod (JR.i32 (+ (JR.i32 (- _row _y)) _offsetY)) _tileHeight))
            (set! _rows (min (JR.i32 (- _tileHeight _sy)) (JR.i32 (- _bottom _row))))
            (begin
                (set! _col _left)
                (let/ec jbreak (let jloop () (when (< _col _right)
                    (let/ec jcontinue
                (set! _sx (floorMod (JR.i32 (+ (JR.i32 (- _col _x)) _offsetX)) _tileWidth))
                (set! _columns (min (JR.i32 (- _tileWidth _sx)) (JR.i32 (- _right _col))))
                (if (JR.get-field f_suppliedFrame this)
                    (begin
                    (JR.send _graphics jm_drawRGB_8 (JR.get-field f_original this) (JR.i32 (+ (JR.i32 (* _sy _tileWidth)) _sx)) _tileWidth _col _row _columns _rows #t))
                    (begin
                    (JR.send _graphics jm_drawRegion_9 _tile _sx _sy _columns _rows 0 _col _row (bitwise-ior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP)))))
                (set! _col (JR.i32 (+ _col _columns)))) (jloop)))))
            (set! _row (JR.i32 (+ _row _rows)))) (jloop))))))))
    (define/public (jm_region_7 _graphics _x _y _maskX _maskY _maskWidth _maskHeight)
    (let ([_left JR.null][_top JR.null][_right JR.null][_bottom JR.null])
      (let/ec jreturn
        (set! _left (max _x _maskX))
        (set! _top (max _y _maskY))
        (set! _right (min (JR.i32 (+ _x (JR.get-field f_width this))) (JR.i32 (+ _maskX _maskWidth))))
        (set! _bottom (min (JR.i32 (+ _y (JR.get-field f_height this))) (JR.i32 (+ _maskY _maskHeight))))
        (when (and (< _left _right) (< _top _bottom))
            (begin
            (JR.send _graphics jm_drawRegion_9 (JR.get-field f_source this) (JR.i32 (- _left _x)) (JR.i32 (- _top _y)) (JR.i32 (- _right _left)) (JR.i32 (- _bottom _top)) 0 _left _top (bitwise-ior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP))))))))
    (define/public (jm_draw_6 _graphics _x _y _angle _w _h)
    (let ()
      (let/ec jreturn
        (JR.send this jm_draw_7 _graphics _x _y _angle _w _h (JR.i32 #xffffffff)))))
    (define/public (jm_draw_7 _graphics _x _y _angle _w _h _tint)
    (let ([_heading JR.null][_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_columns JR.null][_rows JR.null][_drawX JR.null][_drawY JR.null][_cos JR.null][_sin JR.null][_dy JR.null][_dx JR.null][_sx JR.null][_sy JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
        (when (or (<= _w 0) (<= _h 0))
            (begin
            (jreturn (void))))
        (set! _heading (floorMod _angle 360))
        (when (and (and (and (and (JR.get-field f_suppliedFrame this) (= _heading 0)) (= _w (JR.get-field f_width this))) (= _h (JR.get-field f_height this))) (= _tint (JR.i32 #xffffffff)))
            (begin
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_original this) 0 _w _x _y _w _h #t)
            (jreturn (void))))
        (when (and (not (JR.get-field f_suppliedFrame this)) (or (and (and (and (= _tint (JR.i32 #xffffffff)) (= _heading 0)) (= _w (JR.get-field f_width this))) (= _h (JR.get-field f_height this))) (> (JR.i64 (* (JR.castIntegral 'LONG _w) _h)) 1048576)))
            (begin
            (set! _left (max _x (JR.send _graphics jm_getClipX_0)))
            (set! _top (max _y (JR.send _graphics jm_getClipY_0)))
            (set! _right (min (JR.i32 (+ _x (JR.get-field f_width this))) (JR.i32 (+ (JR.send _graphics jm_getClipX_0) (JR.send _graphics jm_getClipWidth_0)))))
            (set! _bottom (min (JR.i32 (+ _y (JR.get-field f_height this))) (JR.i32 (+ (JR.send _graphics jm_getClipY_0) (JR.send _graphics jm_getClipHeight_0)))))
            (when (and (< _left _right) (< _top _bottom))
                (begin
                (JR.send _graphics jm_drawRegion_9 (JR.get-field f_source this) (JR.i32 (- _left _x)) (JR.i32 (- _top _y)) (JR.i32 (- _right _left)) (JR.i32 (- _bottom _top)) 0 _left _top (bitwise-ior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP)))))
            (jreturn (void))))
        (set! _columns (if (= _heading 0) _w (JR.castIntegral 'INT (ceil (hypot _w _h)))))
        (set! _rows (if (= _heading 0) _h _columns))
        (set! _drawX (JR.i32 (+ _x (JR.idiv (JR.i32 (- _w _columns)) 2))))
        (set! _drawY (JR.i32 (+ _y (JR.idiv (JR.i32 (- _h _rows)) 2))))
        (when (or (or (or (<= (JR.i32 (+ _drawX _columns)) (JR.send _graphics jm_getClipX_0)) (<= (JR.i32 (+ _drawY _rows)) (JR.send _graphics jm_getClipY_0))) (>= _drawX (JR.i32 (+ (JR.send _graphics jm_getClipX_0) (JR.send _graphics jm_getClipWidth_0))))) (>= _drawY (JR.i32 (+ (JR.send _graphics jm_getClipY_0) (JR.send _graphics jm_getClipHeight_0)))))
            (begin
            (jreturn (void))))
        (when (= (JR.length (JR.get-field f_original this)) 0)
            (begin
            (JR.set-field! f_original this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
            (JR.send (JR.get-field f_source this) jm_getRGB_7 (JR.get-field f_original this) 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this))))
        (when (not (= (JR.length (JR.get-field f_rotated this)) (JR.i32 (* _columns _rows))))
            (begin
            (JR.set-field! f_rotated this (JR.newTypedArray #\I 0 (JR.i32 (* _columns _rows))))))
        (when (or (or (or (not (= (JR.get-field f_lastAngle this) _heading)) (not (= (JR.get-field f_lastWidth this) _w))) (not (= (JR.get-field f_lastHeight this) _h))) (not (= (JR.get-field f_lastTint this) _tint)))
            (begin
            (set! _cos (cos (toRadians _heading)))
            (set! _sin (sin (toRadians _heading)))
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _rows)
                    (let/ec jcontinue
                (set! _dy (- (+ (JR.toDouble _row) 0.5) (* (JR.toDouble _rows) 0.5)))
                (begin
                    (set! _col 0)
                    (let/ec jbreak (let jloop () (when (< _col _columns)
                        (let/ec jcontinue
                    (set! _dx (- (+ (JR.toDouble _col) 0.5) (* (JR.toDouble _columns) 0.5)))
                    (set! _sx (JR.castIntegral 'INT (floor (+ (* (JR.toDouble (JR.get-field f_width this)) 0.5) (JR.fdiv (* (+ (* _cos _dx) (* _sin _dy)) (JR.toDouble (JR.get-field f_width this))) (JR.toDouble _w))))))
                    (set! _sy (JR.castIntegral 'INT (floor (+ (* (JR.toDouble (JR.get-field f_height this)) 0.5) (JR.fdiv (* (+ (* (- _sin) _dx) (* _cos _dy)) (JR.toDouble (JR.get-field f_height this))) (JR.toDouble _h))))))
                    (vector-set! (JR.get-field f_rotated this) (JR.i32 (+ (JR.i32 (* _row _columns)) _col)) (if (or (or (or (< _sx 0) (< _sy 0)) (>= _sx (JR.get-field f_width this))) (>= _sy (JR.get-field f_height this))) 0 (GDWorldImage.jm_tint_2 (vector-ref (JR.get-field f_original this) (JR.i32 (+ (JR.i32 (* _sy (JR.get-field f_width this))) _sx))) _tint))))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop)))))
            (JR.set-field! f_lastWidth this _w)
            (JR.set-field! f_lastHeight this _h)
            (JR.set-field! f_lastAngle this _heading)
            (JR.set-field! f_lastTint this _tint)))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_rotated this) 0 _columns _drawX _drawY _columns _rows #t))))))
(define (GDWorldImage.jclassValue) GDWorldImage%)
(JR.registerType "GDWorldImage" GDWorldImage%)

(define GDWorldImage.jcell_loader 'jnone)
(define (GDWorldImage.jstatic_loader)
  (when (eq? GDWorldImage.jcell_loader 'jnone) (set! GDWorldImage.jcell_loader (GDWorldImage_Source.jnew_0)))
  GDWorldImage.jcell_loader)
(define (GDWorldImage.jsetstatic_loader value) (set! GDWorldImage.jcell_loader value))

(define (GDWorldImage.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_resource)
    
    
    
    (set-field! f_original this (JR.newTypedArray #\I 0 0))
    
    (set-field! f_rotated this (JR.newTypedArray #\I 0 0))
    
    
    (set-field! f_lastAngle this (JR.i32 (- 1)))
    (set-field! f_panelPixels this (JR.newTypedArray #\I 0 0))
    
    
    (set-field! f_panelBorders this (JR.newTypedArray #\I 0 0))
    
    (set-field! f_lastAlpha this 255)
    (set-field! f_translucent this (JR.newArray JR.null 0))
    (set-field! f_repeated this (JR.newArray JR.null 0))
    (set-field! f_lastTint this (JR.i32 #xffffffff))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_source this (GDWorldImage.jm_load_1 _resource))
        (JR.set-field! f_width this (JR.send (JR.get-field f_source this) jm_getWidth_0))
        (JR.set-field! f_height this (JR.send (JR.get-field f_source this) jm_getHeight_0))))) jp1)]
        [else
         ((lambda (_image)
    
    
    
    (set-field! f_original this (JR.newTypedArray #\I 0 0))
    
    (set-field! f_rotated this (JR.newTypedArray #\I 0 0))
    
    
    (set-field! f_lastAngle this (JR.i32 (- 1)))
    (set-field! f_panelPixels this (JR.newTypedArray #\I 0 0))
    
    
    (set-field! f_panelBorders this (JR.newTypedArray #\I 0 0))
    
    (set-field! f_lastAlpha this 255)
    (set-field! f_translucent this (JR.newArray JR.null 0))
    (set-field! f_repeated this (JR.newArray JR.null 0))
    (set-field! f_lastTint this (JR.i32 #xffffffff))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_source this _image)
        (JR.set-field! f_width this (JR.send _image jm_getWidth_0))
        (JR.set-field! f_height this (JR.send _image jm_getHeight_0))))) jp1)]))

(define (GDWorldImage.jnew_1 jp1)
  (define this (new GDWorldImage% [jclass "GDWorldImage"]))
  (GDWorldImage.jinit_1 this jp1)
  this)

(define (GDWorldImage.jm_install_1 _loader)
    (let ()
      (let/ec jreturn
        (set! GDWorldImage.jcell_loader _loader))))

(define (GDWorldImage.jm_load_1 _resource)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GDWorldImage.jstatic_loader) jm_load_1 _resource)))))

(define (GDWorldImage.jm_panelCoordinate_6 _position _span _sourceSpan _start _end _tiled)
    (let ([_first JR.null][_last JR.null][_center JR.null])
      (let/ec jreturn
        (set! _first (max 0 (min _start (min _sourceSpan _span))))
        (set! _last (max 0 (min _end (JR.i32 (- (min _sourceSpan _span) _first)))))
        (when (< _position _first)
            (begin
            (jreturn _position)))
        (when (>= _position (JR.i32 (- _span _last)))
            (begin
            (jreturn (JR.i32 (- _sourceSpan (JR.i32 (- _span _position)))))))
        (set! _center (JR.i32 (- (JR.i32 (- _sourceSpan _first)) _last)))
        (when (<= _center 0)
            (begin
            (jreturn (min _first (JR.i32 (- _sourceSpan 1))))))
        (jreturn (JR.i32 (+ _first (if _tiled (JR.irem (JR.i32 (- _position _first)) _center) (JR.idiv (JR.i32 (* (JR.i32 (- _position _first)) _center)) (JR.i32 (- (JR.i32 (- _span _first)) _last))))))))))

(define (GDWorldImage.jm_tint_2 _pixel _tint)
    (let ([_alpha JR.null][_red JR.null][_green JR.null][_blue JR.null])
      (let/ec jreturn
        (when (= _tint (JR.i32 #xffffffff))
            (begin
            (jreturn _pixel)))
        (set! _alpha (JR.idiv (JR.i32 (* (JR.urshift _pixel 24) (JR.urshift _tint 24))) 255))
        (set! _red (JR.idiv (JR.i32 (* (bitwise-and (arithmetic-shift _pixel (- (bitwise-and 16 31))) 255) (bitwise-and (arithmetic-shift _tint (- (bitwise-and 16 31))) 255))) 255))
        (set! _green (JR.idiv (JR.i32 (* (bitwise-and (arithmetic-shift _pixel (- (bitwise-and 8 31))) 255) (bitwise-and (arithmetic-shift _tint (- (bitwise-and 8 31))) 255))) 255))
        (set! _blue (JR.idiv (JR.i32 (* (bitwise-and _pixel 255) (bitwise-and _tint 255))) 255))
        (jreturn (bitwise-ior (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))) (JR.i32 (arithmetic-shift _red (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift _green (bitwise-and 8 31)))) _blue)))))

(define GDWorldImage_Source%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDWorldImage_Source")
    (define/public (jm_load_1 _resource)
    (let ()
      (let/ec jreturn
            (jreturn (Image.jm_createImage_1 (JR.concat "/" _resource))))))))
(define (GDWorldImage_Source.jclassValue) GDWorldImage_Source%)
(JR.registerType "GDWorldImage_Source" GDWorldImage_Source%)

(define (GDWorldImage_Source.jinit_0 this)
  (void))
(define (GDWorldImage_Source.jnew_0)
  (define this (new GDWorldImage_Source% [jclass "GDWorldImage_Source"]))
  (GDWorldImage_Source.jinit_0 this)
  this)




