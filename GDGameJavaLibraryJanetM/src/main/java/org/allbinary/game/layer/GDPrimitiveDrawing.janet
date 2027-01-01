# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../org/allbinary/animation/Animation :as Animation)
(defn- ARectangleFilledAnimation/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/animation/vector/ARectangleFilledAnimation" "jnew_0" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)

# Java class GDPrimitiveDrawing
(var jproto nil)
(var jnew_0 nil)
(var jm_over nil)
(var jm_paintStrokes nil)
(var jm_drawBand nil)
(var jm_clearShapes nil)
(var jm_rectangle nil)
(var jm_color nil)
(var jm_draw nil)
(var jm_nextFrame nil)
(var jm_addFillColor nil)
(var jm_addFillRectangle nil)
(var jm_paintXY_3 nil)
(var jm_paintThreedXYZ nil)
(JR/aliasClass (curenv) "GDPrimitiveDrawing/")
(var Stroke/jproto nil)
(var Stroke/jnew_0 nil)
(var Stroke/jm_paintWithOutline nil)
(var Stroke/jm_paintFill nil)
(var Stroke/jm_raster nil)
(var Stroke/jm_paintXY_3 nil)
(var Band/jproto nil)
(var Band/jnew_4 nil)
(var Band/jm_paintXY_3 nil)

# Java member class Stroke
(def- jenv_Stroke (make-env (curenv)))
(each jform '[
# Java class Stroke
(var jproto nil)
(var jnew_0 nil)
(var jm_paintWithOutline nil)
(var jm_paintFill nil)
(var jm_raster nil)
(var jm_paintXY_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Stroke" :jname "org.allbinary.game.layer.Stroke" :f_x1 0 :f_y1 0 :f_x2 0 :f_y2 0 :f_size 0 :f_fill 0 :f_outline 0 :f_thickness 0 :f_opacity 0 :f_circle false :f_rectangle false :f_outlineAlpha 0 :f_pixels nil} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
        
        
        
        
        
        
        
        
        
        
        
        
        (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    this))

        
(set jm_paintWithOutline (fn jm_paintWithOutline [this _graphics _ax _ay _bx _by]
    (label jreturn
            (var _sizeRadius (if (this :f_rectangle) 0 (if (this :f_circle) (this :f_size) (* (this :f_size) 0.5))))
            (var _extent (JR/i32 (+ (JR/d2i (math/ceil _sizeRadius)) (this :f_thickness))))
            (var _minX (min _ax _bx))
            (var _minY (min _ay _by))
            (var _maxX (max _ax _bx))
            (var _maxY (max _ay _by))
            (var _left (max (JR/invoke _graphics :jm_getClipX) (JR/i32 (- _minX _extent))))
            (var _top (max (JR/invoke _graphics :jm_getClipY) (JR/i32 (- _minY _extent))))
            (var _right (min (JR/i32 (+ (JR/invoke _graphics :jm_getClipX) (JR/invoke _graphics :jm_getClipWidth))) (JR/i32 (+ (JR/i32 (+ _maxX _extent)) 1))))
            (var _bottom (min (JR/i32 (+ (JR/invoke _graphics :jm_getClipY) (JR/invoke _graphics :jm_getClipHeight))) (JR/i32 (+ (JR/i32 (+ _maxY _extent)) 1))))
            (var _width (JR/i32 (- _right _left)))
            (var _height (JR/i32 (- _bottom _top)))
            (if (or (<= _width 0) (<= _height 0))
                (do
                (return jreturn)))
            (if (< (length (this :f_pixels)) (JR/imul _width _height))
                (do
                (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))))
            (var _inside (if (< (this :f_fill) 0) 0 (JR/bitOr (JR/i32 (blshift (this :f_opacity) 24)) (JR/bitAnd (this :f_fill) 0xffffff))))
            (var _outside (if (< (this :f_outline) 0) 0 (JR/bitOr (JR/i32 (blshift (this :f_outlineAlpha) 24)) (JR/bitAnd (this :f_outline) 0xffffff))))
            (var _dx (JR/i32 (- _bx _ax)))
            (var _dy (JR/i32 (- _by _ay)))
            (var _length (+ (* _dx _dx) (* _dy _dy)))
            (var _edge (+ _sizeRadius (this :f_thickness)))
            (var _index 0)
            (do
                (var _row _top)
                (while (< (let [jv _row] jv) _bottom)
                    (do
                (do
                    (var _col _left)
                    (while (< (let [jv _col] jv) _right)
                        (do
                    (if (this :f_rectangle)
                        (do
                        (var _distance (max (max (JR/i32 (- _minX _col)) (JR/i32 (+ (JR/i32 (- _col _maxX)) 1))) (max (JR/i32 (- _minY _row)) (JR/i32 (+ (JR/i32 (- _row _maxY)) 1)))))
                        (set ((this :f_pixels) (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold)) (if (<= _distance 0) _inside (if (<= _distance (this :f_thickness)) _outside 0))))
                        (do
                        (var _s (if (= _length 0) 0 (min 1 (max 0 (/ (+ (* (JR/i32 (- _col _ax)) _dx) (* (JR/i32 (- _row _ay)) _dy)) _length)))))
                        (var _x (- (JR/i32 (- _col _ax)) (* _s _dx)))
                        (var _y (- (JR/i32 (- _row _ay)) (* _s _dy)))
                        (var _square (+ (* _x _x) (* _y _y)))
                        (set ((this :f_pixels) (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold)) (if (<= _square (* _sizeRadius _sizeRadius)) _inside (if (<= _square (* _edge _edge)) _outside 0))))))
                        (do (set _col (JR/i32 (+ _col 1)))))))
                    (do (set _row (JR/i32 (+ _row 1))))))
            (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 _width _left _top _width _height true))))
        
(set jm_paintFill (fn jm_paintFill [this _graphics _ax _ay _bx _by]
            (if (or (= (this :f_opacity) 0) (< (this :f_fill) 0))
                (do
                (break)))
            (var _radius (if (this :f_circle) (this :f_size) (JR/idiv (JR/i32 (+ (this :f_size) 1)) 2)))
            (var _left (max (JR/invoke _graphics :jm_getClipX) (JR/i32 (- (min _ax _bx) _radius))))
            (var _top (max (JR/invoke _graphics :jm_getClipY) (JR/i32 (- (min _ay _by) _radius))))
            (var _right (min (JR/i32 (+ (JR/invoke _graphics :jm_getClipX) (JR/invoke _graphics :jm_getClipWidth))) (JR/i32 (+ (JR/i32 (+ (max _ax _bx) _radius)) 1))))
            (var _bottom (min (JR/i32 (+ (JR/invoke _graphics :jm_getClipY) (JR/invoke _graphics :jm_getClipHeight))) (JR/i32 (+ (JR/i32 (+ (max _ay _by) _radius)) 1))))
            (var _width (JR/i32 (- _right _left)))
            (var _height (JR/i32 (- _bottom _top)))
            (if (or (<= _width 0) (<= _height 0))
                (do
                (break)))
            (if (< (length (this :f_pixels)) (JR/imul _width _height))
                (do
                (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))))
            (Arrays/jm_fill (this :f_pixels) 0 (JR/imul _width _height) 0)
            (JR/invoke this :jm_raster (this :f_pixels) _left _top _width _height (JR/i32 (- _ax (this :f_x1))) (JR/i32 (- _ay (this :f_y1))))
            (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 _width _left _top _width _height true)))
        
(set jm_raster (fn jm_raster [this _buffer _minX _minY _width _height _originX _originY]
    (label jreturn
            (if (or (= (this :f_opacity) 0) (< (this :f_fill) 0))
                (do
                (return jreturn)))
            (var _ax (JR/i32 (+ _originX (this :f_x1))))
            (var _ay (JR/i32 (+ _originY (this :f_y1))))
            (var _bx (if (this :f_circle) _ax (JR/i32 (+ _originX (this :f_x2)))))
            (var _by (if (this :f_circle) _ay (JR/i32 (+ _originY (this :f_y2)))))
            (var _radius (if (this :f_circle) (this :f_size) (JR/idiv (JR/i32 (+ (this :f_size) 1)) 2)))
            (var _left (max _minX (JR/i32 (- (min _ax _bx) _radius))))
            (var _top (max _minY (JR/i32 (- (min _ay _by) _radius))))
            (var _right (min (JR/i32 (+ _minX _width)) (JR/i32 (+ (JR/i32 (+ (max _ax _bx) _radius)) 1))))
            (var _bottom (min (JR/i32 (+ _minY _height)) (JR/i32 (+ (JR/i32 (+ (max _ay _by) _radius)) 1))))
            (var _color (JR/bitOr (JR/i32 (blshift (this :f_opacity) 24)) (JR/bitAnd (this :f_fill) 0xffffff)))
            (var _dx (JR/i32 (- _bx _ax)))
            (var _dy (JR/i32 (- _by _ay)))
            (var _length (+ (* _dx _dx) (* _dy _dy)))
            (var _extent (if (this :f_circle) (this :f_size) (* (this :f_size) 0.5)))
            (do
                (var _row _top)
                (while (< (let [jv _row] jv) _bottom)
                    (do
                (var _index (JR/i32 (- (JR/i32 (+ (JR/imul (JR/i32 (- _row _minY)) _width) _left)) _minX)))
                (do
                    (var _col _left)
                    (while (< (let [jv _col] jv) _right)
                        (do
                    (var _t (if (= _length 0) 0 (max 0 (min 1 (/ (+ (* (JR/i32 (- _col _ax)) _dx) (* (JR/i32 (- _row _ay)) _dy)) _length)))))
                    (var _x (- (JR/i32 (- _col _ax)) (* _t _dx)))
                    (var _y (- (JR/i32 (- _row _ay)) (* _t _dy)))
                    (if (<= (+ (* _x _x) (* _y _y)) (* _extent _extent))
                        (do
                        (set (_buffer _index) (GDPrimitiveDrawing/jm_over _color (_buffer _index)))))
                    (set _index (JR/i32 (+ _index 1))))
                        (do (set _col (JR/i32 (+ _col 1)))))))
                    (do (set _row (JR/i32 (+ _row 1)))))))))
        
(set jm_paintXY_3 (fn jm_paintXY_3 [this _graphics _x _y]
    (label jreturn
            (var _ax (JR/i32 (+ _x (this :f_x1))))
            (var _ay (JR/i32 (+ _y (this :f_y1))))
            (if (or (this :f_rectangle) (< (this :f_outlineAlpha) 255))
                (do
                (JR/invoke this :jm_paintWithOutline _graphics _ax _ay (if (this :f_circle) _ax (JR/i32 (+ _x (this :f_x2)))) (if (this :f_circle) _ay (JR/i32 (+ _y (this :f_y2)))))
                (return jreturn)))
            (if (< (this :f_opacity) 255)
                (do
                (JR/invoke this :jm_paintFill _graphics _ax _ay (if (this :f_circle) _ax (JR/i32 (+ _x (this :f_x2)))) (if (this :f_circle) _ay (JR/i32 (+ _y (this :f_y2)))))))
            (if (this :f_circle)
                (do
                (if (and (>= (this :f_fill) 0) (= (this :f_opacity) 255))
                    (do
                    (JR/invoke _graphics :jm_setColor (JR/bitOr (JR/i32 0xff000000) (this :f_fill)))
                    (JR/invoke _graphics :jm_fillArc (JR/i32 (- _ax (this :f_size))) (JR/i32 (- _ay (this :f_size))) (JR/i32 (* 2 (this :f_size))) (JR/i32 (* 2 (this :f_size))) 0 360)))
                (if (>= (this :f_outline) 0)
                    (do
                    (JR/invoke _graphics :jm_setColor (JR/bitOr (JR/i32 0xff000000) (this :f_outline)))
                    (do
                        (var _i 0)
                        (while (< (let [jv _i] jv) (this :f_thickness))
                            (do
                        (var _radius (JR/i32 (+ (this :f_size) _i)))
                        (JR/invoke _graphics :jm_drawArc (JR/i32 (- _ax _radius)) (JR/i32 (- _ay _radius)) (JR/i32 (* 2 _radius)) (JR/i32 (* 2 _radius)) 0 360))
                            (do (set _i (JR/i32 (+ _i 1))))))))
                (return jreturn)))
            (var _bx (JR/i32 (+ _x (this :f_x2))))
            (var _by (JR/i32 (+ _y (this :f_y2))))
            (var _horizontal (>= (JR/i32 (math/abs (JR/i32 (- _bx _ax)))) (JR/i32 (math/abs (JR/i32 (- _by _ay))))))
            (var _first (JR/i32 (- (JR/idiv (this :f_size) 2))))
            (do
                (var _index (JR/i32 (- (this :f_thickness))))
                (while (< (let [jv _index] jv) (JR/i32 (+ (this :f_size) (this :f_thickness))))
                    (while true
                (if (and (and (>= _index 0) (< _index (this :f_size))) (< (this :f_opacity) 255))
                    (do
                    (break)))
                (var _color (if (or (< _index 0) (>= _index (this :f_size))) (this :f_outline) (this :f_fill)))
                (if (< _color 0)
                    (do
                    (break)))
                (JR/invoke _graphics :jm_setColor (JR/bitOr (JR/i32 0xff000000) _color))
                (var _dx (if _horizontal 0 (JR/i32 (+ _first _index))))
                (var _dy (if _horizontal (JR/i32 (+ _first _index)) 0))
                (JR/invoke _graphics :jm_drawLine (JR/i32 (+ _ax _dx)) (JR/i32 (+ _ay _dy)) (JR/i32 (+ _bx _dx)) (JR/i32 (+ _by _dy))) (break))
                    (do (set _index (JR/i32 (+ _index 1)))))))))

(set jproto (table/setproto @{:java-type "Stroke" :java-interfaces [] :jm_paintWithOutline jm_paintWithOutline :types_jm_paintWithOutline_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_paintWithOutline_5 jm_paintWithOutline :jm_paintFill jm_paintFill :types_jm_paintFill_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_paintFill_5 jm_paintFill :jm_raster jm_raster :jm_raster_7 jm_raster :jm_paintXY_3 jm_paintXY_3 :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ] } Animation/jproto))

] (eval jform jenv_Stroke))
(JR/mergeClass (curenv) jenv_Stroke "Stroke/")

# Java member class Band
(def- jenv_Band (make-env (curenv)))
(each jform '[
# A filled strip between two sampled curves sharing ascending horizontal coordinates. 
# Java class Band
(var jproto nil)
(var jnew_4 nil)
(var jm_paintXY_3 nil)

        
(set jnew_4 (fn jnew_4 [_x _upper _lower _painter]
    (var this (JR/constructorTable @{:jclass "Band" :jname "org.allbinary.game.layer.Band" :f_x nil :f_upper nil :f_lower nil :f_fill 0 :f_outline 0 :f_thickness 0} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
        
        
        
        
        
        
            (set (this :f_x) _x)
            (set (this :f_upper) _upper)
            (set (this :f_lower) _lower)
            (set (this :f_fill) (if (and (_painter :f_filled) (> (_painter :f_fillOpacity) 0)) (_painter :f_fill) (JR/i32 (- 1))))
            (set (this :f_outline) (if (> (_painter :f_outlineOpacity) 0) (_painter :f_outline) (JR/i32 (- 1))))
            (set (this :f_thickness) (_painter :f_outlineSize))
    this))
        
(set jm_paintXY_3 (fn jm_paintXY_3 [this _graphics _left _top]
    (label jreturn
            (if (>= (this :f_fill) 0)
                (do
                (JR/invoke _graphics :jm_setColor (JR/bitOr (JR/i32 0xff000000) (this :f_fill)))
                (var _min (JR/i32 (- (JR/invoke _graphics :jm_getClipX) _left)))
                (var _max (JR/i32 (+ _min (JR/invoke _graphics :jm_getClipWidth))))
                (do
                    (var _i 1)
                    (while (< (let [jv _i] jv) (length (this :f_x)))
                        (do
                    (var _start ((this :f_x) (JR/i32 (- _i 1))))
                    (var _width (JR/i32 (- ((this :f_x) _i) _start)))
                    (var _end (min _max ((this :f_x) _i)))
                    (do
                        (var _column (max _min _start))
                        (while (< (let [jv _column] jv) _end)
                            (do
                        (var _fraction (/ (JR/i32 (- _column _start)) _width))
                        (var _a (JR/i32 (+ ((this :f_upper) (JR/i32 (- _i 1))) (JR/l2i (JR/javaRound (* _fraction (JR/i32 (- ((this :f_upper) _i) ((this :f_upper) (JR/i32 (- _i 1)))))) false)))))
                        (var _b (JR/i32 (+ ((this :f_lower) (JR/i32 (- _i 1))) (JR/l2i (JR/javaRound (* _fraction (JR/i32 (- ((this :f_lower) _i) ((this :f_lower) (JR/i32 (- _i 1)))))) false)))))
                        (JR/invoke _graphics :jm_drawLine (JR/i32 (+ _left _column)) (JR/i32 (+ _top _a)) (JR/i32 (+ _left _column)) (JR/i32 (+ _top _b))))
                            (do (set _column (JR/i32 (+ _column 1)))))))
                        (do (set _i (JR/i32 (+ _i 1))))))))
            (if (< (this :f_outline) 0)
                (do
                (return jreturn)))
            (JR/invoke _graphics :jm_setColor (JR/bitOr (JR/i32 0xff000000) (this :f_outline)))
            (do
                (var _offset 0)
                (while (< (let [jv _offset] jv) (this :f_thickness))
                    (do
                (do
                    (var _i 1)
                    (while (< (let [jv _i] jv) (length (this :f_x)))
                        (do
                    (JR/invoke _graphics :jm_drawLine (JR/i32 (+ _left ((this :f_x) (JR/i32 (- _i 1))))) (JR/i32 (- (JR/i32 (+ _top ((this :f_upper) (JR/i32 (- _i 1))))) _offset)) (JR/i32 (+ _left ((this :f_x) _i))) (JR/i32 (- (JR/i32 (+ _top ((this :f_upper) _i))) _offset)))
                    (JR/invoke _graphics :jm_drawLine (JR/i32 (+ _left ((this :f_x) (JR/i32 (- _i 1))))) (JR/i32 (+ (JR/i32 (+ _top ((this :f_lower) (JR/i32 (- _i 1))))) _offset)) (JR/i32 (+ _left ((this :f_x) _i))) (JR/i32 (+ (JR/i32 (+ _top ((this :f_lower) _i))) _offset))))
                        (do (set _i (JR/i32 (+ _i 1))))))
                (var _last (JR/i32 (- (length (this :f_x)) 1)))
                (JR/invoke _graphics :jm_drawLine (JR/i32 (+ (JR/i32 (+ _left ((this :f_x) _last))) _offset)) (JR/i32 (+ _top ((this :f_upper) _last))) (JR/i32 (+ (JR/i32 (+ _left ((this :f_x) _last))) _offset)) (JR/i32 (+ _top ((this :f_lower) _last)))))
                    (do (set _offset (JR/i32 (+ _offset 1)))))))))

(set jproto (table/setproto @{:java-type "Band" :java-interfaces [] :jm_paintXY_3 jm_paintXY_3 :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ] } Animation/jproto))

] (eval jform jenv_Band))
(JR/mergeClass (curenv) jenv_Band "Band/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPrimitiveDrawing" :jname "org.allbinary.game.layer.GDPrimitiveDrawing" :f_logUtil nil :f_animationListArray nil :f_circularIndexUtil nil :f_colorAnimationInUseList nil :f_colorAnimationCacheList nil :f_aRetangleFilledAnimationInUseList nil :f_aRetangleFilledAnimationCacheList nil :f_animationList nil :f_composite nil :f_fill 0 :f_outline 0 :f_clearBetweenFrames false :f_strokes nil :f_strokeIndex 0 :f_nextStroke 0 :f_absolute false :f_filled false :f_fillOpacity 0 :f_outlineSize 0 :f_outlineOpacity 0} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_animationListArray @[(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)])
    (put this :f_circularIndexUtil (CircularIndexUtil/jm_createInstance (length (this :f_animationListArray))))
    (put this :f_colorAnimationInUseList (BasicArrayListD/jnew_0))
    (put this :f_colorAnimationCacheList (BasicArrayListD/jnew_0))
    (put this :f_aRetangleFilledAnimationInUseList (BasicArrayListD/jnew_0))
    (put this :f_aRetangleFilledAnimationCacheList (BasicArrayListD/jnew_0))
    (put this :f_animationList ((this :f_animationListArray) (JR/i32 (- (length (this :f_animationListArray)) 1))))
    (put this :f_composite (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_fill 0xffffff)
    
    (put this :f_clearBetweenFrames true)
    (put this :f_strokes (ArrayList/jnew_0))
    
    
    
    (put this :f_filled true)
    (put this :f_fillOpacity 255)
    (put this :f_outlineSize 1)
    (put this :f_outlineOpacity 255)
    this))

    
(set jm_over (fn jm_over [_foreground _background]
    (label jreturn
        (var _front (JR/urshift _foreground 24))
        (var _back (JR/idiv (JR/imul (JR/urshift _background 24) (JR/i32 (- 255 _front))) 255))
        (if (= _back 0)
            (do
            (return jreturn _foreground)))
        (var _alpha (JR/i32 (+ _front _back)))
        (var _result (JR/i32 (blshift _alpha 24)))
        (do
            (var _shift 0)
            (while (<= (let [jv _shift] jv) 16)
                (do
            (var _channel (JR/idiv (JR/i32 (+ (JR/imul (JR/bitAnd (brshift _foreground _shift) 255) _front) (JR/imul (JR/bitAnd (brshift _background _shift) 255) _back))) _alpha))
            (set _result (JR/bitOr _result (JR/i32 (blshift _channel _shift)))))
                (do (set _shift (JR/i32 (+ _shift 8))))))
        (return jreturn _result))))
    
(set jm_paintStrokes (fn jm_paintStrokes [this _graphics _list _start _x _y]
    (label jreturn
        (var _end _start)
        (var _left (Integer/jstatic_MAX_VALUE))
        (var _top (Integer/jstatic_MAX_VALUE))
        (var _right (Integer/jstatic_MIN_VALUE))
        (var _bottom (Integer/jstatic_MIN_VALUE))
        (do
            (var jbreak false)
            (while (and (not jbreak) (and (< _end (JR/invoke _list :jm_size)) (JR/instanceOf (JR/invoke _list :jm_get _end) "Stroke")))
                (while true
            (var _stroke (JR/invoke _list :jm_get _end))
            (if (or (or (or (or (_stroke :f_rectangle) (< (_stroke :f_outlineAlpha) 255)) (and (= (_stroke :f_opacity) 255) (this :f_clearBetweenFrames))) (> (_stroke :f_thickness) 0)) (< (_stroke :f_fill) 0))
                (do
                (do (set jbreak true) (break))))
            (var _radius (if (_stroke :f_circle) (_stroke :f_size) (JR/idiv (JR/i32 (+ (_stroke :f_size) 1)) 2)))
            (var _bx (if (_stroke :f_circle) (_stroke :f_x1) (_stroke :f_x2)))
            (var _by (if (_stroke :f_circle) (_stroke :f_y1) (_stroke :f_y2)))
            (set _left (min _left (JR/i32 (- (JR/i32 (+ _x (min (_stroke :f_x1) _bx))) _radius))))
            (set _right (max _right (JR/i32 (+ (JR/i32 (+ (JR/i32 (+ _x (max (_stroke :f_x1) _bx))) _radius)) 1))))
            (set _top (min _top (JR/i32 (- (JR/i32 (+ _y (min (_stroke :f_y1) _by))) _radius))))
            (set _bottom (max _bottom (JR/i32 (+ (JR/i32 (+ (JR/i32 (+ _y (max (_stroke :f_y1) _by))) _radius)) 1))))
            (set _end (JR/i32 (+ _end 1))) (break))))
        (if (<= _end (JR/i32 (+ _start 1)))
            (do
            (return jreturn _start)))
        (set _left (max _left (JR/invoke _graphics :jm_getClipX)))
        (set _top (max _top (JR/invoke _graphics :jm_getClipY)))
        (set _right (min _right (JR/i32 (+ (JR/invoke _graphics :jm_getClipX) (JR/invoke _graphics :jm_getClipWidth)))))
        (set _bottom (min _bottom (JR/i32 (+ (JR/invoke _graphics :jm_getClipY) (JR/invoke _graphics :jm_getClipHeight)))))
        (var _width (JR/i32 (- _right _left)))
        (var _height (JR/i32 (- _bottom _top)))
        (if (or (<= _width 0) (<= _height 0))
            (do
            (return jreturn _end)))
        (if (< (length (this :f_composite)) (JR/imul _width _height))
            (do
            (set (this :f_composite) (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))))
        (Arrays/jm_fill (this :f_composite) 0 (JR/imul _width _height) 0)
        (do
            (var _i _start)
            (while (< (let [jv _i] jv) _end)
                (do
            (var _stroke (JR/invoke _list :jm_get _i))
            (JR/invoke _stroke :jm_raster (this :f_composite) _left _top _width _height _x _y))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_composite) 0 _width _left _top _width _height true)
        (return jreturn _end))))
    
(set jm_drawBand (fn jm_drawBand [this _x _upper _lower]
        (if (or (or (< (length _x) 2) (not= (length _x) (length _upper))) (not= (length _x) (length _lower)))
            (do
            (break)))
        (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add (Band/jnew_4 _x _upper _lower this))))
    
(set jm_clearShapes (fn jm_clearShapes [this]
        (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_clear)
        (set (this :f_strokeIndex) (this :f_nextStroke))))
    
(set jm_rectangle (fn jm_rectangle [this _x _y _x2 _y2]
        (JR/invoke this :jm_draw false _x _y _x2 _y2 1)
        (set ((JR/invoke (this :f_strokes) :jm_get (JR/i32 (- (this :f_strokeIndex) 2))) :f_rectangle) true)))
    
(set jm_color (fn jm_color [this _changeFill _value]
        (if _changeFill
            (do
            (set (this :f_fill) _value))
            (do
            (set (this :f_outline) _value)))))
    
(set jm_draw (fn jm_draw [this _circle _x _y _endX _endY _size]
        (do
            (while (<= (JR/invoke (this :f_strokes) :jm_size) (this :f_strokeIndex))
                (do
            (JR/invoke (this :f_strokes) :jm_add (Stroke/jnew_0)))))
        (var _stroke (JR/invoke (this :f_strokes) :jm_get (this :f_strokeIndex)))
        (set (this :f_strokeIndex) (JR/i32 (+ (this :f_strokeIndex) 2)))
        (set (_stroke :f_circle) _circle)
        (set (_stroke :f_rectangle) false)
        (set (_stroke :f_outlineAlpha) (this :f_outlineOpacity))
        (set (_stroke :f_x1) _x)
        (set (_stroke :f_y1) _y)
        (set (_stroke :f_x2) _endX)
        (set (_stroke :f_y2) _endY)
        (set (_stroke :f_size) (max 1 _size))
        (set (_stroke :f_fill) (if (this :f_filled) (this :f_fill) (JR/i32 (- 1))))
        (set (_stroke :f_opacity) (this :f_fillOpacity))
        (set (_stroke :f_outline) (this :f_outline))
        (set (_stroke :f_thickness) (this :f_outlineSize))
        (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _stroke)))
    
(set jm_nextFrame (fn jm_nextFrame [this]
        (if (not (this :f_clearBetweenFrames))
            (do
            (set (this :f_animationList) ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)))
            (break)))
        (set (this :f_nextStroke) (JR/bitXor (this :f_nextStroke) 1))
        (set (this :f_strokeIndex) (this :f_nextStroke))
        (set (this :f_animationList) ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)))
        (JR/invoke (this :f_circularIndexUtil) :jm_next)
        (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_clear)
        (JR/invoke (this :f_colorAnimationCacheList) :jm_addAllList (this :f_colorAnimationInUseList))
        (JR/invoke (this :f_colorAnimationInUseList) :jm_clear)
        (JR/invoke (this :f_aRetangleFilledAnimationCacheList) :jm_addAllList (this :f_aRetangleFilledAnimationInUseList))
        (JR/invoke (this :f_aRetangleFilledAnimationInUseList) :jm_clear)))
    
(set jm_addFillColor (fn jm_addFillColor [this _basicColor]
        (if (= (JR/invoke (this :f_colorAnimationCacheList) :jm_size) 0)
            (do
            (var _colorAnimation (Animation/jnew_0))
            (JR/invoke _colorAnimation :jm_setBasicColorP _basicColor)
            (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _colorAnimation)
            (JR/invoke (this :f_colorAnimationInUseList) :jm_add _colorAnimation))
            (do
            (var _colorAnimation (JR/invoke (this :f_colorAnimationCacheList) :jm_removeAt (JR/i32 (- (JR/invoke (this :f_colorAnimationCacheList) :jm_size) 1))))
            (JR/invoke _colorAnimation :jm_setBasicColorP _basicColor)
            (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _colorAnimation)
            (JR/invoke (this :f_colorAnimationInUseList) :jm_add _colorAnimation)))))
    
(set jm_addFillRectangle (fn jm_addFillRectangle [this _x _y _x2 _y2]
        (if (= (JR/invoke (this :f_aRetangleFilledAnimationCacheList) :jm_size) 0)
            (do
            (var _rectangleFilledAnimation (ARectangleFilledAnimation/jnew_0))
            (set (_rectangleFilledAnimation :f_x) _x)
            (set (_rectangleFilledAnimation :f_y) _y)
            (JR/invoke _rectangleFilledAnimation :jm_setWidth (JR/i32 (- _x2 _x)))
            (JR/invoke _rectangleFilledAnimation :jm_setHeight (JR/i32 (- _y2 _y)))
            (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _rectangleFilledAnimation)
            (JR/invoke (this :f_aRetangleFilledAnimationInUseList) :jm_add _rectangleFilledAnimation))
            (do
            (var _rectangleFilledAnimation (JR/invoke (this :f_aRetangleFilledAnimationCacheList) :jm_removeAt (JR/i32 (- (JR/invoke (this :f_aRetangleFilledAnimationCacheList) :jm_size) 1))))
            (set (_rectangleFilledAnimation :f_x) _x)
            (set (_rectangleFilledAnimation :f_y) _y)
            (JR/invoke _rectangleFilledAnimation :jm_setWidth (JR/i32 (- _x2 _x)))
            (JR/invoke _rectangleFilledAnimation :jm_setHeight (JR/i32 (- _y2 _y)))
            (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _rectangleFilledAnimation)
            (JR/invoke (this :f_aRetangleFilledAnimationInUseList) :jm_add _rectangleFilledAnimation)))))
    
(set jm_paintXY_3 (fn jm_paintXY_3 [this _graphics _x _y]
        (var _animationList (this :f_animationList))
        (var _size (JR/invoke _animationList :jm_size))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (while true
            (if (JR/instanceOf (JR/invoke _animationList :jm_get _index) "Stroke")
                (do
                (var _end (JR/invoke this :jm_paintStrokes _graphics _animationList _index _x _y))
                (if (> _end _index)
                    (do
                    (set _index (JR/i32 (- _end 1)))
                    (break)))))
            (JR/invoke (JR/invoke _animationList :jm_get _index) :jm_paintXY _graphics _x _y) (break))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_paintThreedXYZ (fn jm_paintThreedXYZ [this _graphics _x _y _z]
        (var _animationList (this :f_animationList))
        (var _size (JR/invoke _animationList :jm_size))
        (var _animation nil)
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set _animation (JR/invoke _animationList :jm_get _index))
            (JR/invoke _animation :jm_paintThreedXYZ _graphics _x _y _z))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GDPrimitiveDrawing" :java-interfaces [] :jm_paintStrokes jm_paintStrokes :types_jm_paintStrokes_5 ["Any" "Graphics" "BasicArrayList" "INT" "INT" "INT" ]  :jm_paintStrokes_5 jm_paintStrokes :jm_drawBand jm_drawBand :jm_drawBand_3 jm_drawBand :jm_clearShapes jm_clearShapes :jm_clearShapes_0 jm_clearShapes :jm_rectangle jm_rectangle :jm_rectangle_4 jm_rectangle :jm_color jm_color :jm_color_2 jm_color :jm_draw jm_draw :jm_draw_6 jm_draw :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_addFillColor jm_addFillColor :types_jm_addFillColor_1 ["Any" "BasicColor" ]  :jm_addFillColor_1 jm_addFillColor :jm_addFillRectangle jm_addFillRectangle :jm_addFillRectangle_4 jm_addFillRectangle :jm_paintXY_3 jm_paintXY_3 :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintThreedXYZ jm_paintThreedXYZ :types_jm_paintThreedXYZ_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintThreedXYZ_4 jm_paintThreedXYZ} Animation/jproto))


