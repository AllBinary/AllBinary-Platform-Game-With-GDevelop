;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDPrimitiveDrawing (Animation)
  ((f_logUtil :initform nil)
   (f_animationListArray :initform nil)
   (f_circularIndexUtil :initform nil)
   (f_colorAnimationInUseList :initform nil)
   (f_colorAnimationCacheList :initform nil)
   (f_aRetangleFilledAnimationInUseList :initform nil)
   (f_aRetangleFilledAnimationCacheList :initform nil)
   (f_animationList :initform nil)
   (f_composite :initform nil)
   (f_fill :initform 0)
   (f_outline :initform 0)
   (f_clearBetweenFrames :initform nil)
   (f_strokes :initform nil)
   (f_strokeIndex :initform 0)
   (f_nextStroke :initform 0)
   (f_absolute :initform nil)
   (f_filled :initform nil)
   (f_fillOpacity :initform 0)
   (f_outlineSize :initform 0)
   (f_outlineOpacity :initform 0)))

(defclass GDPrimitiveDrawing_Stroke (Animation)
  ((f_x1 :initform 0)
   (f_y1 :initform 0)
   (f_x2 :initform 0)
   (f_y2 :initform 0)
   (f_size :initform 0)
   (f_fill :initform 0)
   (f_outline :initform 0)
   (f_thickness :initform 0)
   (f_opacity :initform 0)
   (f_circle :initform nil)
   (f_rectangle :initform nil)
   (f_outlineAlpha :initform 0)
   (f_pixels :initform nil)))

(defun GDPrimitiveDrawing_Stroke.jnew_0 ()
  (let ((this (make-instance 'GDPrimitiveDrawing_Stroke)))
    (JR.rememberOuter this)
    (GDPrimitiveDrawing_Stroke.jinit_0 this)
    this))

(defun GDPrimitiveDrawing_Stroke.jinit_0 (this)
  (JR.superInit "Animation" 0 this)
        
        
        
        
        
        
        
        
        
        
        
        
        (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
  this)

        
(unless (fboundp 'jm_paintWithOutline_5) (defgeneric jm_paintWithOutline_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paintWithOutline_5 ((this GDPrimitiveDrawing_Stroke) _graphics _ax _ay _bx _by)
  (declare (ignorable this _graphics _ax _ay _bx _by))
  (let (_sizeRadius _extent _minX _minY _maxX _maxY _left _top _right _bottom _width _height _inside _outside _dx _dy _length _edge _index _s _x _y _square _distance _col _row)
  (declare (ignorable _sizeRadius _extent _minX _minY _maxX _maxY _left _top _right _bottom _width _height _inside _outside _dx _dy _length _edge _index _s _x _y _square _distance _col _row))
    (block jreturn
            (setf _sizeRadius (if (JR.lexicalField this 'f_rectangle) 0 (if (JR.lexicalField this 'f_circle) (JR.lexicalField this 'f_size) (* (coerce (JR.lexicalField this 'f_size) 'double-float) 0.5d0))))
            (setf _extent (JR.i32 (+ (JR.i32 (fceiling _sizeRadius)) (JR.lexicalField this 'f_thickness))))
            (setf _minX (min _ax _bx))
            (setf _minY (min _ay _by))
            (setf _maxX (max _ax _bx))
            (setf _maxY (max _ay _by))
            (setf _left (max (jm_getClipX_0 _graphics) (JR.i32 (- _minX _extent))))
            (setf _top (max (jm_getClipY_0 _graphics) (JR.i32 (- _minY _extent))))
            (setf _right (min (JR.i32 (+ (jm_getClipX_0 _graphics) (jm_getClipWidth_0 _graphics))) (JR.i32 (+ (JR.i32 (+ _maxX _extent)) 1))))
            (setf _bottom (min (JR.i32 (+ (jm_getClipY_0 _graphics) (jm_getClipHeight_0 _graphics))) (JR.i32 (+ (JR.i32 (+ _maxY _extent)) 1))))
            (setf _width (JR.i32 (- _right _left)))
            (setf _height (JR.i32 (- _bottom _top)))
            (if (or (<= _width 0) (<= _height 0))
                (progn
                (return-from jreturn)))
            (if (< (length (JR.lexicalField this 'f_pixels)) (JR.i32 (* _width _height)))
                (progn
                (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))))
            (setf _inside (if (< (JR.lexicalField this 'f_fill) 0) 0 (logior (JR.i32 (ash (JR.lexicalField this 'f_opacity) (logand 24 31))) (logand (JR.lexicalField this 'f_fill) #xffffff))))
            (setf _outside (if (< (JR.lexicalField this 'f_outline) 0) 0 (logior (JR.i32 (ash (JR.lexicalField this 'f_outlineAlpha) (logand 24 31))) (logand (JR.lexicalField this 'f_outline) #xffffff))))
            (setf _dx (coerce (JR.i32 (- _bx _ax)) 'double-float))
            (setf _dy (coerce (JR.i32 (- _by _ay)) 'double-float))
            (setf _length (+ (* _dx _dx) (* _dy _dy)))
            (setf _edge (+ _sizeRadius (coerce (JR.lexicalField this 'f_thickness) 'double-float)))
            (setf _index 0)
            (progn
                (setf _row _top)
                (block jbreak (loop while (< _row _bottom) do
                    (block jcontinue
                (progn
                    (setf _col _left)
                    (block jbreak (loop while (< _col _right) do
                        (block jcontinue
                    (if (JR.lexicalField this 'f_rectangle)
                        (progn
                        (setf _distance (max (max (JR.i32 (- _minX _col)) (JR.i32 (+ (JR.i32 (- _col _maxX)) 1))) (max (JR.i32 (- _minY _row)) (JR.i32 (+ (JR.i32 (- _row _maxY)) 1)))))
                        (setf (aref (JR.lexicalField this 'f_pixels) (prog1 _index (setf _index (JR.i32 (+ _index 1))))) (if (<= _distance 0) _inside (if (<= _distance (JR.lexicalField this 'f_thickness)) _outside 0))))
                        (progn
                        (setf _s (if (= _length 0.0d0) 0 (min 1 (max 0 (/ (+ (* (coerce (JR.i32 (- _col _ax)) 'double-float) _dx) (* (coerce (JR.i32 (- _row _ay)) 'double-float) _dy)) _length)))))
                        (setf _x (- (coerce (JR.i32 (- _col _ax)) 'double-float) (* _s _dx)))
                        (setf _y (- (coerce (JR.i32 (- _row _ay)) 'double-float) (* _s _dy)))
                        (setf _square (+ (* _x _x) (* _y _y)))
                        (setf (aref (JR.lexicalField this 'f_pixels) (prog1 _index (setf _index (JR.i32 (+ _index 1))))) (if (<= _square (* _sizeRadius _sizeRadius)) _inside (if (<= _square (* _edge _edge)) _outside 0))))))
                        (setf _col (JR.i32 (+ _col 1)))))))
                    (setf _row (JR.i32 (+ _row 1))))))
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 _width _left _top _width _height t))))

        
(unless (fboundp 'jm_paintFill_5) (defgeneric jm_paintFill_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paintFill_5 ((this GDPrimitiveDrawing_Stroke) _graphics _ax _ay _bx _by)
  (declare (ignorable this _graphics _ax _ay _bx _by))
  (let (_radius _left _top _right _bottom _width _height)
  (declare (ignorable _radius _left _top _right _bottom _width _height))
    (block jreturn
            (if (or (= (JR.lexicalField this 'f_opacity) 0) (< (JR.lexicalField this 'f_fill) 0))
                (progn
                (return-from jreturn)))
            (setf _radius (if (JR.lexicalField this 'f_circle) (JR.lexicalField this 'f_size) (JR.idiv (JR.i32 (+ (JR.lexicalField this 'f_size) 1)) 2)))
            (setf _left (max (jm_getClipX_0 _graphics) (JR.i32 (- (min _ax _bx) _radius))))
            (setf _top (max (jm_getClipY_0 _graphics) (JR.i32 (- (min _ay _by) _radius))))
            (setf _right (min (JR.i32 (+ (jm_getClipX_0 _graphics) (jm_getClipWidth_0 _graphics))) (JR.i32 (+ (JR.i32 (+ (max _ax _bx) _radius)) 1))))
            (setf _bottom (min (JR.i32 (+ (jm_getClipY_0 _graphics) (jm_getClipHeight_0 _graphics))) (JR.i32 (+ (JR.i32 (+ (max _ay _by) _radius)) 1))))
            (setf _width (JR.i32 (- _right _left)))
            (setf _height (JR.i32 (- _bottom _top)))
            (if (or (<= _width 0) (<= _height 0))
                (progn
                (return-from jreturn)))
            (if (< (length (JR.lexicalField this 'f_pixels)) (JR.i32 (* _width _height)))
                (progn
                (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))))
            (Arrays.jm_fill_4 (JR.lexicalField this 'f_pixels) 0 (JR.i32 (* _width _height)) 0)
            (jm_raster_7 this (JR.lexicalField this 'f_pixels) _left _top _width _height (JR.i32 (- _ax (JR.lexicalField this 'f_x1))) (JR.i32 (- _ay (JR.lexicalField this 'f_y1))))
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 _width _left _top _width _height t))))

        
(unless (fboundp 'jm_raster_7) (defgeneric jm_raster_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_raster_7 ((this GDPrimitiveDrawing_Stroke) _buffer _minX _minY _width _height _originX _originY)
  (declare (ignorable this _buffer _minX _minY _width _height _originX _originY))
  (let (_ax _ay _bx _by _radius _left _top _right _bottom _color _dx _dy _length _extent _index _t _x _y _col _row)
  (declare (ignorable _ax _ay _bx _by _radius _left _top _right _bottom _color _dx _dy _length _extent _index _t _x _y _col _row))
    (block jreturn
            (if (or (= (JR.lexicalField this 'f_opacity) 0) (< (JR.lexicalField this 'f_fill) 0))
                (progn
                (return-from jreturn)))
            (setf _ax (JR.i32 (+ _originX (JR.lexicalField this 'f_x1))))
            (setf _ay (JR.i32 (+ _originY (JR.lexicalField this 'f_y1))))
            (setf _bx (if (JR.lexicalField this 'f_circle) _ax (JR.i32 (+ _originX (JR.lexicalField this 'f_x2)))))
            (setf _by (if (JR.lexicalField this 'f_circle) _ay (JR.i32 (+ _originY (JR.lexicalField this 'f_y2)))))
            (setf _radius (if (JR.lexicalField this 'f_circle) (JR.lexicalField this 'f_size) (JR.idiv (JR.i32 (+ (JR.lexicalField this 'f_size) 1)) 2)))
            (setf _left (max _minX (JR.i32 (- (min _ax _bx) _radius))))
            (setf _top (max _minY (JR.i32 (- (min _ay _by) _radius))))
            (setf _right (min (JR.i32 (+ _minX _width)) (JR.i32 (+ (JR.i32 (+ (max _ax _bx) _radius)) 1))))
            (setf _bottom (min (JR.i32 (+ _minY _height)) (JR.i32 (+ (JR.i32 (+ (max _ay _by) _radius)) 1))))
            (setf _color (logior (JR.i32 (ash (JR.lexicalField this 'f_opacity) (logand 24 31))) (logand (JR.lexicalField this 'f_fill) #xffffff)))
            (setf _dx (coerce (JR.i32 (- _bx _ax)) 'double-float))
            (setf _dy (coerce (JR.i32 (- _by _ay)) 'double-float))
            (setf _length (+ (* _dx _dx) (* _dy _dy)))
            (setf _extent (if (JR.lexicalField this 'f_circle) (JR.lexicalField this 'f_size) (* (coerce (JR.lexicalField this 'f_size) 'double-float) 0.5d0)))
            (progn
                (setf _row _top)
                (block jbreak (loop while (< _row _bottom) do
                    (block jcontinue
                (setf _index (JR.i32 (- (JR.i32 (+ (JR.i32 (* (JR.i32 (- _row _minY)) _width)) _left)) _minX)))
                (progn
                    (setf _col _left)
                    (block jbreak (loop while (< _col _right) do
                        (block jcontinue
                    (setf _t (if (= _length 0.0d0) 0 (max 0 (min 1 (/ (+ (* (coerce (JR.i32 (- _col _ax)) 'double-float) _dx) (* (coerce (JR.i32 (- _row _ay)) 'double-float) _dy)) _length)))))
                    (setf _x (- (coerce (JR.i32 (- _col _ax)) 'double-float) (* _t _dx)))
                    (setf _y (- (coerce (JR.i32 (- _row _ay)) 'double-float) (* _t _dy)))
                    (if (<= (+ (* _x _x) (* _y _y)) (* _extent _extent))
                        (progn
                        (setf (aref _buffer _index) (GDPrimitiveDrawing.jm_over_2 _color (aref _buffer _index)))))
                    (setf _index (JR.i32 (+ _index 1))))
                        (setf _col (JR.i32 (+ _col 1)))))))
                    (setf _row (JR.i32 (+ _row 1)))))))))

        
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this GDPrimitiveDrawing_Stroke) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintXY_3 (call-next-method)))
  (let (_ax _ay _radius _i _bx _by _horizontal _first _color _dx _dy _index)
  (declare (ignorable _ax _ay _radius _i _bx _by _horizontal _first _color _dx _dy _index))
    (block jreturn
            (setf _ax (JR.i32 (+ _x (JR.lexicalField this 'f_x1))))
            (setf _ay (JR.i32 (+ _y (JR.lexicalField this 'f_y1))))
            (if (or (JR.lexicalField this 'f_rectangle) (< (JR.lexicalField this 'f_outlineAlpha) 255))
                (progn
                (jm_paintWithOutline_5 this _graphics _ax _ay (if (JR.lexicalField this 'f_circle) _ax (JR.i32 (+ _x (JR.lexicalField this 'f_x2)))) (if (JR.lexicalField this 'f_circle) _ay (JR.i32 (+ _y (JR.lexicalField this 'f_y2)))))
                (return-from jreturn)))
            (if (< (JR.lexicalField this 'f_opacity) 255)
                (progn
                (jm_paintFill_5 this _graphics _ax _ay (if (JR.lexicalField this 'f_circle) _ax (JR.i32 (+ _x (JR.lexicalField this 'f_x2)))) (if (JR.lexicalField this 'f_circle) _ay (JR.i32 (+ _y (JR.lexicalField this 'f_y2)))))))
            (if (JR.lexicalField this 'f_circle)
                (progn
                (if (and (>= (JR.lexicalField this 'f_fill) 0) (= (JR.lexicalField this 'f_opacity) 255))
                    (progn
                    (jm_setColor_1 _graphics (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_fill)))
                    (jm_fillArc_6 _graphics (JR.i32 (- _ax (JR.lexicalField this 'f_size))) (JR.i32 (- _ay (JR.lexicalField this 'f_size))) (JR.i32 (* 2 (JR.lexicalField this 'f_size))) (JR.i32 (* 2 (JR.lexicalField this 'f_size))) 0 360)))
                (if (>= (JR.lexicalField this 'f_outline) 0)
                    (progn
                    (jm_setColor_1 _graphics (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_outline)))
                    (progn
                        (setf _i 0)
                        (block jbreak (loop while (< _i (JR.lexicalField this 'f_thickness)) do
                            (block jcontinue
                        (setf _radius (JR.i32 (+ (JR.lexicalField this 'f_size) _i)))
                        (jm_drawArc_6 _graphics (JR.i32 (- _ax _radius)) (JR.i32 (- _ay _radius)) (JR.i32 (* 2 _radius)) (JR.i32 (* 2 _radius)) 0 360))
                            (setf _i (JR.i32 (+ _i 1))))))))
                (return-from jreturn)))
            (setf _bx (JR.i32 (+ _x (JR.lexicalField this 'f_x2))))
            (setf _by (JR.i32 (+ _y (JR.lexicalField this 'f_y2))))
            (setf _horizontal (>= (abs (JR.i32 (- _bx _ax))) (abs (JR.i32 (- _by _ay)))))
            (setf _first (JR.i32 (- (JR.idiv (JR.lexicalField this 'f_size) 2))))
            (progn
                (setf _index (JR.i32 (- (JR.lexicalField this 'f_thickness))))
                (block jbreak (loop while (< _index (JR.i32 (+ (JR.lexicalField this 'f_size) (JR.lexicalField this 'f_thickness)))) do
                    (block jcontinue
                (if (and (and (>= _index 0) (< _index (JR.lexicalField this 'f_size))) (< (JR.lexicalField this 'f_opacity) 255))
                    (progn
                    (return-from jcontinue)))
                (setf _color (if (or (< _index 0) (>= _index (JR.lexicalField this 'f_size))) (JR.lexicalField this 'f_outline) (JR.lexicalField this 'f_fill)))
                (if (< _color 0)
                    (progn
                    (return-from jcontinue)))
                (jm_setColor_1 _graphics (logior (JR.i32 #xff000000) _color))
                (setf _dx (if _horizontal 0 (JR.i32 (+ _first _index))))
                (setf _dy (if _horizontal (JR.i32 (+ _first _index)) 0))
                (jm_drawLine_4 _graphics (JR.i32 (+ _ax _dx)) (JR.i32 (+ _ay _dy)) (JR.i32 (+ _bx _dx)) (JR.i32 (+ _by _dy))))
                    (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GDPrimitiveDrawing_Stroke" "Animation")


; A filled strip between two sampled curves sharing ascending horizontal coordinates. 
(defclass GDPrimitiveDrawing_Band (Animation)
  ((f_x :initform nil)
   (f_upper :initform nil)
   (f_lower :initform nil)
   (f_fill :initform 0)
   (f_outline :initform 0)
   (f_thickness :initform 0)))

        
(defun GDPrimitiveDrawing_Band.jnew_4 (_x _upper _lower _painter)
  (declare (ignorable _x _upper _lower _painter))
  (let ((this (make-instance 'GDPrimitiveDrawing_Band)))
    (JR.rememberOuter this)
    (GDPrimitiveDrawing_Band.jinit_4 this _x _upper _lower _painter)
    this))

(defun GDPrimitiveDrawing_Band.jinit_4 (this _x _upper _lower _painter)
  (declare (ignorable this _x _upper _lower _painter))
  (JR.superInit "Animation" 0 this)
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_x) _x)
            (setf (JR.lexicalField this 'f_upper) _upper)
            (setf (JR.lexicalField this 'f_lower) _lower)
            (setf (JR.lexicalField this 'f_fill) (if (and (slot-value _painter 'f_filled) (> (slot-value _painter 'f_fillOpacity) 0)) (slot-value _painter 'f_fill) (JR.i32 (- 1))))
            (setf (JR.lexicalField this 'f_outline) (if (> (slot-value _painter 'f_outlineOpacity) 0) (slot-value _painter 'f_outline) (JR.i32 (- 1))))
            (setf (JR.lexicalField this 'f_thickness) (slot-value _painter 'f_outlineSize))))
  this)

        
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this GDPrimitiveDrawing_Band) _graphics _left _top)
  (declare (ignorable this _graphics _left _top))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintXY_3 (call-next-method)))
  (let (_min _max _start _width _end _fraction _a _b _column _i _last _offset)
  (declare (ignorable _min _max _start _width _end _fraction _a _b _column _i _last _offset))
    (block jreturn
            (if (>= (JR.lexicalField this 'f_fill) 0)
                (progn
                (jm_setColor_1 _graphics (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_fill)))
                (setf _min (JR.i32 (- (jm_getClipX_0 _graphics) _left)))
                (setf _max (JR.i32 (+ _min (jm_getClipWidth_0 _graphics))))
                (progn
                    (setf _i 1)
                    (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_x))) do
                        (block jcontinue
                    (setf _start (aref (JR.lexicalField this 'f_x) (JR.i32 (- _i 1))))
                    (setf _width (JR.i32 (- (aref (JR.lexicalField this 'f_x) _i) _start)))
                    (setf _end (min _max (aref (JR.lexicalField this 'f_x) _i)))
                    (progn
                        (setf _column (max _min _start))
                        (block jbreak (loop while (< _column _end) do
                            (block jcontinue
                        (setf _fraction (/ (coerce (JR.i32 (- _column _start)) 'double-float) (coerce _width 'double-float)))
                        (setf _a (JR.i32 (+ (aref (JR.lexicalField this 'f_upper) (JR.i32 (- _i 1))) (JR.i32 (JR.round (* _fraction (coerce (JR.i32 (- (aref (JR.lexicalField this 'f_upper) _i) (aref (JR.lexicalField this 'f_upper) (JR.i32 (- _i 1))))) 'double-float)))))))
                        (setf _b (JR.i32 (+ (aref (JR.lexicalField this 'f_lower) (JR.i32 (- _i 1))) (JR.i32 (JR.round (* _fraction (coerce (JR.i32 (- (aref (JR.lexicalField this 'f_lower) _i) (aref (JR.lexicalField this 'f_lower) (JR.i32 (- _i 1))))) 'double-float)))))))
                        (jm_drawLine_4 _graphics (JR.i32 (+ _left _column)) (JR.i32 (+ _top _a)) (JR.i32 (+ _left _column)) (JR.i32 (+ _top _b))))
                            (setf _column (JR.i32 (+ _column 1)))))))
                        (setf _i (JR.i32 (+ _i 1))))))))
            (if (< (JR.lexicalField this 'f_outline) 0)
                (progn
                (return-from jreturn)))
            (jm_setColor_1 _graphics (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_outline)))
            (progn
                (setf _offset 0)
                (block jbreak (loop while (< _offset (JR.lexicalField this 'f_thickness)) do
                    (block jcontinue
                (progn
                    (setf _i 1)
                    (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_x))) do
                        (block jcontinue
                    (jm_drawLine_4 _graphics (JR.i32 (+ _left (aref (JR.lexicalField this 'f_x) (JR.i32 (- _i 1))))) (JR.i32 (- (JR.i32 (+ _top (aref (JR.lexicalField this 'f_upper) (JR.i32 (- _i 1))))) _offset)) (JR.i32 (+ _left (aref (JR.lexicalField this 'f_x) _i))) (JR.i32 (- (JR.i32 (+ _top (aref (JR.lexicalField this 'f_upper) _i))) _offset)))
                    (jm_drawLine_4 _graphics (JR.i32 (+ _left (aref (JR.lexicalField this 'f_x) (JR.i32 (- _i 1))))) (JR.i32 (+ (JR.i32 (+ _top (aref (JR.lexicalField this 'f_lower) (JR.i32 (- _i 1))))) _offset)) (JR.i32 (+ _left (aref (JR.lexicalField this 'f_x) _i))) (JR.i32 (+ (JR.i32 (+ _top (aref (JR.lexicalField this 'f_lower) _i))) _offset))))
                        (setf _i (JR.i32 (+ _i 1))))))
                (setf _last (JR.i32 (- (length (JR.lexicalField this 'f_x)) 1)))
                (jm_drawLine_4 _graphics (JR.i32 (+ (JR.i32 (+ _left (aref (JR.lexicalField this 'f_x) _last))) _offset)) (JR.i32 (+ _top (aref (JR.lexicalField this 'f_upper) _last))) (JR.i32 (+ (JR.i32 (+ _left (aref (JR.lexicalField this 'f_x) _last))) _offset)) (JR.i32 (+ _top (aref (JR.lexicalField this 'f_lower) _last)))))
                    (setf _offset (JR.i32 (+ _offset 1)))))))))
(JR.inheritStatics "GDPrimitiveDrawing_Band" "Animation")


(defun GDPrimitiveDrawing.jnew_0 ()
  (let ((this (make-instance 'GDPrimitiveDrawing)))
    (GDPrimitiveDrawing.jinit_0 this)
    this))

(defun GDPrimitiveDrawing.jinit_0 (this)
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_animationListArray) (vector (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0)))
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (length (JR.lexicalField this 'f_animationListArray))))
    (setf (slot-value this 'f_colorAnimationInUseList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_colorAnimationCacheList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_aRetangleFilledAnimationInUseList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_aRetangleFilledAnimationCacheList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_animationList) (aref (JR.lexicalField this 'f_animationListArray) (JR.i32 (- (length (JR.lexicalField this 'f_animationListArray)) 1))))
    (setf (slot-value this 'f_composite) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_fill) #xffffff)
    
    (setf (slot-value this 'f_clearBetweenFrames) t)
    (setf (slot-value this 'f_strokes) (ArrayList.jnew_0))
    
    
    
    (setf (slot-value this 'f_filled) t)
    (setf (slot-value this 'f_fillOpacity) 255)
    (setf (slot-value this 'f_outlineSize) 1)
    (setf (slot-value this 'f_outlineOpacity) 255)
  this)

    
(defun GDPrimitiveDrawing.jm_over_2 (_foreground _background)
  (declare (ignorable _foreground _background))
  (let (_front _back _alpha _result _channel _shift)
  (declare (ignorable _front _back _alpha _result _channel _shift))
    (block jreturn
        (setf _front (JR.urshift _foreground 24))
        (setf _back (JR.idiv (JR.i32 (* (JR.urshift _background 24) (JR.i32 (- 255 _front)))) 255))
        (if (= _back 0)
            (progn
            (return-from jreturn _foreground)))
        (setf _alpha (JR.i32 (+ _front _back)))
        (setf _result (JR.i32 (ash _alpha (logand 24 31))))
        (progn
            (setf _shift 0)
            (block jbreak (loop while (<= _shift 16) do
                (block jcontinue
            (setf _channel (JR.idiv (JR.i32 (+ (JR.i32 (* (logand (ash _foreground (- (logand _shift 31))) 255) _front)) (JR.i32 (* (logand (ash _background (- (logand _shift 31))) 255) _back)))) _alpha))
            (setf _result (logior _result (JR.i32 (ash _channel (logand _shift 31))))))
                (setf _shift (JR.i32 (+ _shift 8))))))
        (return-from jreturn _result))))

    
(unless (fboundp 'jm_paintStrokes_5) (defgeneric jm_paintStrokes_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paintStrokes_5 ((this GDPrimitiveDrawing) _graphics _list _start _x _y)
  (declare (ignorable this _graphics _list _start _x _y))
  (let (_end _left _top _right _bottom _stroke _radius _bx _by _width _height _i)
  (declare (ignorable _end _left _top _right _bottom _stroke _radius _bx _by _width _height _i))
    (block jreturn
        (setf _end _start)
        (setf _left (Integer.jstatic_MAX_VALUE))
        (setf _top (Integer.jstatic_MAX_VALUE))
        (setf _right (Integer.jstatic_MIN_VALUE))
        (setf _bottom (Integer.jstatic_MIN_VALUE))
        (block jbreak (loop while (and (< _end (jm_size_0 _list)) (typep (jm_get_1 _list _end) 'GDPrimitiveDrawing_Stroke)) do
                (block jcontinue
            (setf _stroke (jm_get_1 _list _end))
            (if (or (or (or (or (slot-value _stroke 'f_rectangle) (< (slot-value _stroke 'f_outlineAlpha) 255)) (and (eq (slot-value _stroke 'f_opacity) 255) (JR.lexicalField this 'f_clearBetweenFrames))) (> (slot-value _stroke 'f_thickness) 0)) (< (slot-value _stroke 'f_fill) 0))
                (progn
                (return-from jbreak)))
            (setf _radius (if (slot-value _stroke 'f_circle) (slot-value _stroke 'f_size) (JR.idiv (JR.i32 (+ (slot-value _stroke 'f_size) 1)) 2)))
            (setf _bx (if (slot-value _stroke 'f_circle) (slot-value _stroke 'f_x1) (slot-value _stroke 'f_x2)))
            (setf _by (if (slot-value _stroke 'f_circle) (slot-value _stroke 'f_y1) (slot-value _stroke 'f_y2)))
            (setf _left (min _left (JR.i32 (- (JR.i32 (+ _x (min (slot-value _stroke 'f_x1) _bx))) _radius))))
            (setf _right (max _right (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _x (max (slot-value _stroke 'f_x1) _bx))) _radius)) 1))))
            (setf _top (min _top (JR.i32 (- (JR.i32 (+ _y (min (slot-value _stroke 'f_y1) _by))) _radius))))
            (setf _bottom (max _bottom (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _y (max (slot-value _stroke 'f_y1) _by))) _radius)) 1))))
            (setf _end (JR.i32 (+ _end 1))))))
        (if (<= _end (JR.i32 (+ _start 1)))
            (progn
            (return-from jreturn _start)))
        (setf _left (max _left (jm_getClipX_0 _graphics)))
        (setf _top (max _top (jm_getClipY_0 _graphics)))
        (setf _right (min _right (JR.i32 (+ (jm_getClipX_0 _graphics) (jm_getClipWidth_0 _graphics)))))
        (setf _bottom (min _bottom (JR.i32 (+ (jm_getClipY_0 _graphics) (jm_getClipHeight_0 _graphics)))))
        (setf _width (JR.i32 (- _right _left)))
        (setf _height (JR.i32 (- _bottom _top)))
        (if (or (<= _width 0) (<= _height 0))
            (progn
            (return-from jreturn _end)))
        (if (< (length (JR.lexicalField this 'f_composite)) (JR.i32 (* _width _height)))
            (progn
            (setf (JR.lexicalField this 'f_composite) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))))
        (Arrays.jm_fill_4 (JR.lexicalField this 'f_composite) 0 (JR.i32 (* _width _height)) 0)
        (progn
            (setf _i _start)
            (block jbreak (loop while (< _i _end) do
                (block jcontinue
            (setf _stroke (jm_get_1 _list _i))
            (jm_raster_7 _stroke (JR.lexicalField this 'f_composite) _left _top _width _height _x _y))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_composite) 0 _width _left _top _width _height t)
        (return-from jreturn _end))))

    
(unless (fboundp 'jm_drawBand_3) (defgeneric jm_drawBand_3 (this p1 p2 p3)))
(defmethod jm_drawBand_3 ((this GDPrimitiveDrawing) _x _upper _lower)
  (declare (ignorable this _x _upper _lower))
  (let ()
    (block jreturn
        (if (or (or (< (length _x) 2) (/= (length _x) (length _upper))) (/= (length _x) (length _lower)))
            (progn
            (return-from jreturn)))
        (jm_add_1 (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))) (let ((*JR.enclosingInstance* this)) (GDPrimitiveDrawing_Band.jnew_4 _x _upper _lower this))))))

    
(unless (fboundp 'jm_clearShapes_0) (defgeneric jm_clearShapes_0 (this)))
(defmethod jm_clearShapes_0 ((this GDPrimitiveDrawing))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
        (setf (JR.lexicalField this 'f_strokeIndex) (JR.lexicalField this 'f_nextStroke)))))

    
(unless (fboundp 'jm_rectangle_4) (defgeneric jm_rectangle_4 (this p1 p2 p3 p4)))
(defmethod jm_rectangle_4 ((this GDPrimitiveDrawing) _x _y _x2 _y2)
  (declare (ignorable this _x _y _x2 _y2))
  (let ()
    (block jreturn
        (jm_draw_6 this nil _x _y _x2 _y2 1)
        (setf (slot-value (jm_get_1 (JR.lexicalField this 'f_strokes) (JR.i32 (- (JR.lexicalField this 'f_strokeIndex) 2))) 'f_rectangle) t))))

    
(unless (fboundp 'jm_color_2) (defgeneric jm_color_2 (this p1 p2)))
(defmethod jm_color_2 ((this GDPrimitiveDrawing) _changeFill _value)
  (declare (ignorable this _changeFill _value))
  (let ()
    (block jreturn
        (if _changeFill
            (progn
            (setf (JR.lexicalField this 'f_fill) _value))
            (progn
            (setf (JR.lexicalField this 'f_outline) _value))))))

    
(unless (fboundp 'jm_draw_6) (defgeneric jm_draw_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_draw_6 ((this GDPrimitiveDrawing) _circle _x _y _endX _endY _size)
  (declare (ignorable this _circle _x _y _endX _endY _size))
  (let (_stroke)
  (declare (ignorable _stroke))
    (block jreturn
        (block jbreak (loop while (<= (jm_size_0 (JR.lexicalField this 'f_strokes)) (JR.lexicalField this 'f_strokeIndex)) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_strokes) (let ((*JR.enclosingInstance* this)) (GDPrimitiveDrawing_Stroke.jnew_0))))))
        (setf _stroke (jm_get_1 (JR.lexicalField this 'f_strokes) (JR.lexicalField this 'f_strokeIndex)))
        (setf (JR.lexicalField this 'f_strokeIndex) (JR.i32 (+ (JR.lexicalField this 'f_strokeIndex) 2)))
        (setf (slot-value _stroke 'f_circle) _circle)
        (setf (slot-value _stroke 'f_rectangle) nil)
        (setf (slot-value _stroke 'f_outlineAlpha) (JR.lexicalField this 'f_outlineOpacity))
        (setf (slot-value _stroke 'f_x1) _x)
        (setf (slot-value _stroke 'f_y1) _y)
        (setf (slot-value _stroke 'f_x2) _endX)
        (setf (slot-value _stroke 'f_y2) _endY)
        (setf (slot-value _stroke 'f_size) (max 1 _size))
        (setf (slot-value _stroke 'f_fill) (if (JR.lexicalField this 'f_filled) (JR.lexicalField this 'f_fill) (JR.i32 (- 1))))
        (setf (slot-value _stroke 'f_opacity) (JR.lexicalField this 'f_fillOpacity))
        (setf (slot-value _stroke 'f_outline) (JR.lexicalField this 'f_outline))
        (setf (slot-value _stroke 'f_thickness) (JR.lexicalField this 'f_outlineSize))
        (jm_add_1 (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))) _stroke))))

    
(unless (fboundp 'jm_nextFrame_0) (defgeneric jm_nextFrame_0 (this)))
(defmethod jm_nextFrame_0 ((this GDPrimitiveDrawing))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (not (JR.lexicalField this 'f_clearBetweenFrames))
            (progn
            (setf (JR.lexicalField this 'f_animationList) (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_nextStroke) (logxor (JR.lexicalField this 'f_nextStroke) 1))
        (setf (JR.lexicalField this 'f_strokeIndex) (JR.lexicalField this 'f_nextStroke))
        (setf (JR.lexicalField this 'f_animationList) (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))
        (jm_clear_0 (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
        (jm_addAllList_1 (JR.lexicalField this 'f_colorAnimationCacheList) (JR.lexicalField this 'f_colorAnimationInUseList))
        (jm_clear_0 (JR.lexicalField this 'f_colorAnimationInUseList))
        (jm_addAllList_1 (JR.lexicalField this 'f_aRetangleFilledAnimationCacheList) (JR.lexicalField this 'f_aRetangleFilledAnimationInUseList))
        (jm_clear_0 (JR.lexicalField this 'f_aRetangleFilledAnimationInUseList)))))

    
(unless (fboundp 'jm_addFillColor_1) (defgeneric jm_addFillColor_1 (this p1)))
(defmethod jm_addFillColor_1 ((this GDPrimitiveDrawing) _basicColor)
  (declare (ignorable this _basicColor))
  (let (_colorAnimation)
  (declare (ignorable _colorAnimation))
    (block jreturn
        (if (= (jm_size_0 (JR.lexicalField this 'f_colorAnimationCacheList)) 0)
            (progn
            (setf _colorAnimation (Animation.jnew_0))
            (jm_setBasicColorP_1 _colorAnimation _basicColor)
            (jm_add_1 (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))) _colorAnimation)
            (jm_add_1 (JR.lexicalField this 'f_colorAnimationInUseList) _colorAnimation))
            (progn
            (setf _colorAnimation (jm_removeAt_1 (JR.lexicalField this 'f_colorAnimationCacheList) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_colorAnimationCacheList)) 1))))
            (jm_setBasicColorP_1 _colorAnimation _basicColor)
            (jm_add_1 (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))) _colorAnimation)
            (jm_add_1 (JR.lexicalField this 'f_colorAnimationInUseList) _colorAnimation))))))

    
(unless (fboundp 'jm_addFillRectangle_4) (defgeneric jm_addFillRectangle_4 (this p1 p2 p3 p4)))
(defmethod jm_addFillRectangle_4 ((this GDPrimitiveDrawing) _x _y _x2 _y2)
  (declare (ignorable this _x _y _x2 _y2))
  (let (_rectangleFilledAnimation)
  (declare (ignorable _rectangleFilledAnimation))
    (block jreturn
        (if (= (jm_size_0 (JR.lexicalField this 'f_aRetangleFilledAnimationCacheList)) 0)
            (progn
            (setf _rectangleFilledAnimation (ARectangleFilledAnimation.jnew_0))
            (setf (slot-value _rectangleFilledAnimation 'f_x) _x)
            (setf (slot-value _rectangleFilledAnimation 'f_y) _y)
            (jm_setWidth_1 _rectangleFilledAnimation (JR.i32 (- _x2 _x)))
            (jm_setHeight_1 _rectangleFilledAnimation (JR.i32 (- _y2 _y)))
            (jm_add_1 (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))) _rectangleFilledAnimation)
            (jm_add_1 (JR.lexicalField this 'f_aRetangleFilledAnimationInUseList) _rectangleFilledAnimation))
            (progn
            (setf _rectangleFilledAnimation (jm_removeAt_1 (JR.lexicalField this 'f_aRetangleFilledAnimationCacheList) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_aRetangleFilledAnimationCacheList)) 1))))
            (setf (slot-value _rectangleFilledAnimation 'f_x) _x)
            (setf (slot-value _rectangleFilledAnimation 'f_y) _y)
            (jm_setWidth_1 _rectangleFilledAnimation (JR.i32 (- _x2 _x)))
            (jm_setHeight_1 _rectangleFilledAnimation (JR.i32 (- _y2 _y)))
            (jm_add_1 (aref (JR.lexicalField this 'f_animationListArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))) _rectangleFilledAnimation)
            (jm_add_1 (JR.lexicalField this 'f_aRetangleFilledAnimationInUseList) _rectangleFilledAnimation))))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this GDPrimitiveDrawing) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintXY_3 (call-next-method)))
  (let (_animationList _size _end _index)
  (declare (ignorable _animationList _size _end _index))
    (block jreturn
        (setf _animationList (JR.lexicalField this 'f_animationList))
        (setf _size (jm_size_0 _animationList))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (if (typep (jm_get_1 _animationList _index) 'GDPrimitiveDrawing_Stroke)
                (progn
                (setf _end (jm_paintStrokes_5 this _graphics _animationList _index _x _y))
                (if (> _end _index)
                    (progn
                    (setf _index (JR.i32 (- _end 1)))
                    (return-from jcontinue)))))
            (jm_paintXY_3 (jm_get_1 _animationList _index) _graphics _x _y))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(defmethod jm_paintThreedXYZ_4 ((this GDPrimitiveDrawing) _graphics _x _y _z)
  (declare (ignorable this _graphics _x _y _z))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintThreedXYZ_4 (call-next-method)))
  (let (_animationList _size _animation _index)
  (declare (ignorable _animationList _size _animation _index))
    (block jreturn
        (setf _animationList (JR.lexicalField this 'f_animationList))
        (setf _size (jm_size_0 _animationList))
        (setf _animation nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _animation (jm_get_1 _animationList _index))
            (jm_paintThreedXYZ_4 _animation _graphics _x _y _z))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GDPrimitiveDrawing" "Animation")


(JR.classPackage "GDPrimitiveDrawing" "org.allbinary.game.layer")

