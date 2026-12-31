;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
(defclass GDStrokeSurface (JObject)
  ((f_stride :initform 0)
   (f_rows :initform 0)
   (f_pixels :initform nil)
   (f_left :initform 0)
   (f_top :initform 0)
   (f_right :initform 0)
   (f_bottom :initform 0)
   (f_color :initform 0)))

(defvar GDStrokeSurface.jcell_EMPTY :jnone)
(defun GDStrokeSurface.jstatic_EMPTY ()
  (when (eq GDStrokeSurface.jcell_EMPTY :jnone) (setf GDStrokeSurface.jcell_EMPTY (GDStrokeSurface.jnew_2 0 0)))
  GDStrokeSurface.jcell_EMPTY)
(defun (setf GDStrokeSurface.jstatic_EMPTY) (value) (setf GDStrokeSurface.jcell_EMPTY value))

    
(defun GDStrokeSurface.jnew_2 (_width _height)
  (declare (ignorable _width _height))
  (let ((this (make-instance 'GDStrokeSurface)))
    (GDStrokeSurface.jinit_2 this _width _height)
    this))

(defun GDStrokeSurface.jinit_2 (this _width _height)
  (declare (ignorable this _width _height))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_color) (JR.i32 #xff000000))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_stride) _width)
        (setf (JR.lexicalField this 'f_rows) _height)
        (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
        (setf (JR.lexicalField this 'f_left) _width)
        (setf (JR.lexicalField this 'f_top) _height)))
  this)

    
(unless (fboundp 'jm_width_0) (defgeneric jm_width_0 (this)))
(defmethod jm_width_0 ((this GDStrokeSurface))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (max 0 (JR.i32 (- (JR.lexicalField this 'f_right) (JR.lexicalField this 'f_left))))))))

    
(unless (fboundp 'jm_height_0) (defgeneric jm_height_0 (this)))
(defmethod jm_height_0 ((this GDStrokeSurface))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (max 0 (JR.i32 (- (JR.lexicalField this 'f_bottom) (JR.lexicalField this 'f_top))))))))

    
(unless (fboundp 'jm_left_0) (defgeneric jm_left_0 (this)))
(defmethod jm_left_0 ((this GDStrokeSurface))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_left)))))

    
(unless (fboundp 'jm_top_0) (defgeneric jm_top_0 (this)))
(defmethod jm_top_0 ((this GDStrokeSurface))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_top)))))

    
(unless (fboundp 'jm_setColor_1) (defgeneric jm_setColor_1 (this p1)))
(defmethod jm_setColor_1 ((this GDStrokeSurface) _rgb)
  (declare (ignorable this _rgb))
  (let ()
    (block jreturn
        (if (not (eq this (GDStrokeSurface.jstatic_EMPTY)))
            (progn
            (setf (JR.lexicalField this 'f_color) (logior (JR.i32 #xff000000) _rgb)))))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDStrokeSurface))
  (declare (ignorable this))
  (let (_y)
  (declare (ignorable _y))
    (block jreturn
        (if (= (jm_width_0 this) 0)
            (progn
            (return-from jreturn)))
        (progn
            (setf _y (JR.lexicalField this 'f_top))
            (block jbreak (loop while (< _y (JR.lexicalField this 'f_bottom)) do
                (block jcontinue
            (Arrays.jm_fill_4 (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_stride))) (JR.lexicalField this 'f_left))) (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_stride))) (JR.lexicalField this 'f_right))) 0))
                (setf _y (JR.i32 (+ _y 1))))))
        (setf (JR.lexicalField this 'f_left) (JR.lexicalField this 'f_stride))
        (setf (JR.lexicalField this 'f_right) 0)
        (setf (JR.lexicalField this 'f_top) (JR.lexicalField this 'f_rows))
        (setf (JR.lexicalField this 'f_bottom) 0))))

    
(unless (fboundp 'jm_stroke_5) (defgeneric jm_stroke_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_stroke_5 ((this GDStrokeSurface) _x1 _y1 _x2 _y2 _diameter)
  (declare (ignorable this _x1 _y1 _x2 _y2 _diameter))
  (let (_radius _minX _minY _maxX _maxY _dx _dy _squared _t _rx _ry _x _y)
  (declare (ignorable _radius _minX _minY _maxX _maxY _dx _dy _squared _t _rx _ry _x _y))
    (block jreturn
        (if (or (<= _diameter 0.0d0) (eq this (GDStrokeSurface.jstatic_EMPTY)))
            (progn
            (return-from jreturn)))
        (setf _radius (max 0.5d0 (/ _diameter 2.0d0)))
        (setf _minX (max 0 (JR.i32 (ffloor (- (min _x1 _x2) _radius)))))
        (setf _minY (max 0 (JR.i32 (ffloor (- (min _y1 _y2) _radius)))))
        (setf _maxX (min (JR.i32 (- (JR.lexicalField this 'f_stride) 1)) (JR.i32 (fceiling (+ (max _x1 _x2) _radius)))))
        (setf _maxY (min (JR.i32 (- (JR.lexicalField this 'f_rows) 1)) (JR.i32 (fceiling (+ (max _y1 _y2) _radius)))))
        (setf _dx (- _x2 _x1))
        (setf _dy (- _y2 _y1))
        (setf _squared (+ (* _dx _dx) (* _dy _dy)))
        (progn
            (setf _y _minY)
            (block jbreak (loop while (<= _y _maxY) do
                (block jcontinue
            (progn
                (setf _x _minX)
                (block jbreak (loop while (<= _x _maxX) do
                    (block jcontinue
                (setf _t (if (= _squared 0.0d0) 0 (max 0 (min 1 (/ (+ (* (- (coerce _x 'double-float) _x1) _dx) (* (- (coerce _y 'double-float) _y1) _dy)) _squared)))))
                (setf _rx (- (- (coerce _x 'double-float) _x1) (* _t _dx)))
                (setf _ry (- (- (coerce _y 'double-float) _y1) (* _t _dy)))
                (if (<= (+ (* _rx _rx) (* _ry _ry)) (* _radius _radius))
                    (progn
                    (setf (aref (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_stride))) _x))) (JR.lexicalField this 'f_color))
                    (setf (JR.lexicalField this 'f_left) (min (JR.lexicalField this 'f_left) _x))
                    (setf (JR.lexicalField this 'f_top) (min (JR.lexicalField this 'f_top) _y))
                    (setf (JR.lexicalField this 'f_right) (max (JR.lexicalField this 'f_right) (JR.i32 (+ _x 1))))
                    (setf (JR.lexicalField this 'f_bottom) (max (JR.lexicalField this 'f_bottom) (JR.i32 (+ _y 1)))))))
                    (setf _x (JR.i32 (+ _x 1)))))))
                (setf _y (JR.i32 (+ _y 1)))))))))

    
(unless (fboundp 'jm_pixel_2) (defgeneric jm_pixel_2 (this p1 p2)))
(defmethod jm_pixel_2 ((this GDStrokeSurface) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (if (or (or (or (< _x (JR.lexicalField this 'f_left)) (>= _x (JR.lexicalField this 'f_right))) (< _y (JR.lexicalField this 'f_top))) (>= _y (JR.lexicalField this 'f_bottom)))
            (progn
            (return-from jreturn 0)))
        (return-from jreturn (aref (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_stride))) _x)))))))

    
(unless (fboundp 'jm_snapshot_0) (defgeneric jm_snapshot_0 (this)))
(defmethod jm_snapshot_0 ((this GDStrokeSurface))
  (declare (ignorable this))
  (let (_image _row)
  (declare (ignorable _image _row))
    (block jreturn
        (if (= (jm_width_0 this) 0)
            (progn
            (return-from jreturn (GDStrokeSurface.jstatic_EMPTY))))
        (setf _image (GDStrokeSurface.jnew_2 (jm_width_0 this) (jm_height_0 this)))
        (setf (slot-value _image 'f_left) 0)
        (setf (slot-value _image 'f_top) 0)
        (setf (slot-value _image 'f_right) (slot-value _image 'f_stride))
        (setf (slot-value _image 'f_bottom) (slot-value _image 'f_rows))
        (progn
            (setf _row 0)
            (block jbreak (loop while (< _row (slot-value _image 'f_rows)) do
                (block jcontinue
            (JR.arraycopy (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _row (JR.lexicalField this 'f_top))) (JR.lexicalField this 'f_stride))) (JR.lexicalField this 'f_left))) (slot-value _image 'f_pixels) (JR.i32 (* _row (slot-value _image 'f_stride))) (slot-value _image 'f_stride)))
                (setf _row (JR.i32 (+ _row 1))))))
        (return-from jreturn _image))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDStrokeSurface) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let ()
    (block jreturn
        (if (and (> (jm_width_0 this) 0) (> (jm_height_0 this) 0))
            (progn
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* (JR.lexicalField this 'f_top) (JR.lexicalField this 'f_stride))) (JR.lexicalField this 'f_left))) (JR.lexicalField this 'f_stride) (JR.i32 (+ _x (JR.lexicalField this 'f_left))) (JR.i32 (+ _y (JR.lexicalField this 'f_top))) (jm_width_0 this) (jm_height_0 this) t))))))


(JR.classPackage "GDStrokeSurface" "org.allbinary.game.layer")

