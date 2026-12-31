;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
(defclass GDFieldPath (JObject)
  ((f_width :initform 0.0d0)
   (f_height :initform 0.0d0)
   (f_minimumLength :initform 0.0d0)
   (f_x :initform nil)
   (f_y :initform nil)
   (f_count :initform 0)
   (f_frame :initform 0)
   (f_length :initform 0.0d0)
   (f_start :initform nil)
   (f_vertex :initform nil)
   (f_done :initform nil)
   (f_drawing :initform nil)
   (f_hitX :initform 0.0d0)
   (f_hitY :initform 0.0d0)))

    
(defun GDFieldPath.jnew_3 (_width _height _minimumLength)
  (declare (ignorable _width _height _minimumLength))
  (let ((this (make-instance 'GDFieldPath)))
    (GDFieldPath.jinit_3 this _width _height _minimumLength)
    this))

(defun GDFieldPath.jinit_3 (this _width _height _minimumLength)
  (declare (ignorable this _width _height _minimumLength))
    
    
    
    (setf (slot-value this 'f_x) (JR.tagArray "D" (JR.newArray 0.0d0 32)))
    (setf (slot-value this 'f_y) (JR.tagArray "D" (JR.newArray 0.0d0 32)))
    
    (setf (slot-value this 'f_frame) (JR.i64 (JR.i32 (- 1))))
    
    
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_width) (max 1 _width))
        (setf (JR.lexicalField this 'f_height) (max 1 _height))
        (setf (JR.lexicalField this 'f_minimumLength) _minimumLength)))
  this)

    
(unless (fboundp 'jm_append_2) (defgeneric jm_append_2 (this p1 p2)))
(defmethod jm_append_2 ((this GDFieldPath) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (if (= (JR.lexicalField this 'f_count) (length (JR.lexicalField this 'f_x)))
            (progn
            (setf (JR.lexicalField this 'f_x) (Arrays.jm_copyOf_2 (JR.lexicalField this 'f_x) (JR.i32 (* (JR.lexicalField this 'f_count) 2))))
            (setf (JR.lexicalField this 'f_y) (Arrays.jm_copyOf_2 (JR.lexicalField this 'f_y) (JR.i32 (* (JR.lexicalField this 'f_count) 2))))))
        (if (> (JR.lexicalField this 'f_count) 0)
            (progn
            (setf (JR.lexicalField this 'f_length) (JR.i32 (+ (JR.lexicalField this 'f_length) (JR.hypot (- (aref (JR.lexicalField this 'f_x) (JR.i32 (- (JR.lexicalField this 'f_count) 1))) _x) (- (aref (JR.lexicalField this 'f_y) (JR.i32 (- (JR.lexicalField this 'f_count) 1))) _y)))))))
        (setf (aref (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_count)) _x)
        (setf (aref (JR.lexicalField this 'f_y) (JR.lexicalField this 'f_count)) _y)
        (setf (JR.lexicalField this 'f_count) (JR.i32 (+ (JR.lexicalField this 'f_count) 1))))))

    
(unless (fboundp 'jm_reset_3) (defgeneric jm_reset_3 (this p1 p2 p3)))
(defmethod jm_reset_3 ((this GDFieldPath) _down _x _y)
  (declare (ignorable this _down _x _y))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_start) nil)
        (setf (JR.lexicalField this 'f_vertex) nil)
        (setf (JR.lexicalField this 'f_done) nil)
        (setf (JR.lexicalField this 'f_drawing) _down)
        (setf (JR.lexicalField this 'f_count) 0)
        (setf (JR.lexicalField this 'f_length) 0)
        (if _down
            (progn
            (jm_append_2 this _x _y))))))

    
(unless (fboundp 'jm_step_4) (defgeneric jm_step_4 (this p1 p2 p3 p4)))
(defmethod jm_step_4 ((this GDFieldPath) _frame _down _x _y)
  (declare (ignorable this _frame _down _x _y))
  (let (_last)
  (declare (ignorable _last))
    (block jreturn
        (if (= (JR.lexicalField this 'f_frame) _frame)
            (progn
            (return-from jreturn nil)))
        (setf (JR.lexicalField this 'f_frame) _frame)
        (setf (JR.lexicalField this 'f_start) nil)
        (setf (JR.lexicalField this 'f_vertex) nil)
        (setf (JR.lexicalField this 'f_done) nil)
        (if (and (not (JR.lexicalField this 'f_drawing)) _down)
            (progn
            (jm_reset_3 this t _x _y)
            (setf (JR.lexicalField this 'f_start) t))
            (if (JR.lexicalField this 'f_drawing)
            (progn
            (setf _last (JR.i32 (- (JR.lexicalField this 'f_count) 1)))
            (if (or (/= (ffloor (/ _x (JR.lexicalField this 'f_width))) (ffloor (/ (aref (JR.lexicalField this 'f_x) _last) (JR.lexicalField this 'f_width)))) (/= (ffloor (/ _y (JR.lexicalField this 'f_height))) (ffloor (/ (aref (JR.lexicalField this 'f_y) _last) (JR.lexicalField this 'f_height)))))
                (progn
                (jm_append_2 this _x _y)
                (setf (JR.lexicalField this 'f_vertex) t)))
            (if (not _down)
                (progn
                (setf (JR.lexicalField this 'f_drawing) nil)
                (setf (JR.lexicalField this 'f_done) (>= (coerce (JR.lexicalField this 'f_length) 'double-float) (JR.lexicalField this 'f_minimumLength)))
                (setf (JR.lexicalField this 'f_vertex) nil))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_condition_1) (defgeneric jm_condition_1 (this p1)))
(defmethod jm_condition_1 ((this GDFieldPath) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (if (JR.endsWith _type "::PathIsStarted")
            (progn
            (return-from jreturn (JR.lexicalField this 'f_start))))
        (if (JR.endsWith _type "::VertexIsAdded")
            (progn
            (return-from jreturn (JR.lexicalField this 'f_vertex))))
        (if (JR.endsWith _type "::PathIsDone")
            (progn
            (return-from jreturn (JR.lexicalField this 'f_done))))
        (if (JR.endsWith _type "::IsDrawingPath")
            (progn
            (return-from jreturn (JR.lexicalField this 'f_drawing))))
        (if (JR.endsWith _type "::PathIsLongEnough")
            (progn
            (return-from jreturn (>= (coerce (JR.lexicalField this 'f_length) 'double-float) (JR.lexicalField this 'f_minimumLength)))))
        (if (JR.endsWith _type "::HasIntersection")
            (progn
            (return-from jreturn (jm_crossed_0 this))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_crossed_0) (defgeneric jm_crossed_0 (this)))
(defmethod jm_crossed_0 ((this GDFieldPath))
  (declare (ignorable this))
  (let (_last _ax _ay _dx _dy _ex _ey _divisor _ux _uy _t _u _i)
  (declare (ignorable _last _ax _ay _dx _dy _ex _ey _divisor _ux _uy _t _u _i))
    (block jreturn
        (setf _last (JR.i32 (- (JR.lexicalField this 'f_count) 1)))
        (if (< _last 3)
            (progn
            (return-from jreturn nil)))
        (setf _ax (aref (JR.lexicalField this 'f_x) (JR.i32 (- _last 1))))
        (setf _ay (aref (JR.lexicalField this 'f_y) (JR.i32 (- _last 1))))
        (setf _dx (- (aref (JR.lexicalField this 'f_x) _last) _ax))
        (setf _dy (- (aref (JR.lexicalField this 'f_y) _last) _ay))
        (progn
            (setf _i 1)
            (block jbreak (loop while (< _i (JR.i32 (- _last 1))) do
                (block jcontinue
            (setf _ex (- (aref (JR.lexicalField this 'f_x) _i) (aref (JR.lexicalField this 'f_x) (JR.i32 (- _i 1)))))
            (setf _ey (- (aref (JR.lexicalField this 'f_y) _i) (aref (JR.lexicalField this 'f_y) (JR.i32 (- _i 1)))))
            (setf _divisor (- (* _dx _ey) (* _dy _ex)))
            (if (= _divisor 0.0d0)
                (progn
                (return-from jcontinue)))
            (setf _ux (- (aref (JR.lexicalField this 'f_x) (JR.i32 (- _i 1))) _ax))
            (setf _uy (- (aref (JR.lexicalField this 'f_y) (JR.i32 (- _i 1))) _ay))
            (setf _t (/ (- (* _ux _ey) (* _uy _ex)) _divisor))
            (setf _u (/ (- (* _ux _dy) (* _uy _dx)) _divisor))
            (if (and (and (and (>= _t 0.0d0) (<= _t 1.0d0)) (>= _u 0.0d0)) (<= _u 1.0d0))
                (progn
                (setf (JR.lexicalField this 'f_hitX) (+ _ax (* _t _dx)))
                (setf (JR.lexicalField this 'f_hitY) (+ _ay (* _t _dy)))
                (return-from jreturn t))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_intersects_3) (defgeneric jm_intersects_3 (this p1 p2 p3)))
(defmethod jm_intersects_3 ((this GDFieldPath) _field _x _y)
  (declare (ignorable this _field _x _y))
  (let (_px _py _i)
  (declare (ignorable _px _py _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (<= _i (JR.lexicalField this 'f_count)) do
                (block jcontinue
            (setf _px (if (= _i (JR.lexicalField this 'f_count)) _x (aref (JR.lexicalField this 'f_x) _i)))
            (setf _py (if (= _i (JR.lexicalField this 'f_count)) _y (aref (JR.lexicalField this 'f_y) _i)))
            (if (jm_contains_2 _field _px _py)
                (progn
                (setf (JR.lexicalField this 'f_hitX) _px)
                (setf (JR.lexicalField this 'f_hitY) _py)
                (return-from jreturn t))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_deposit_1) (defgeneric jm_deposit_1 (this p1)))
(defmethod jm_deposit_1 ((this GDFieldPath) _field)
  (declare (ignorable this _field))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (progn
            (setf _i 1)
            (block jbreak (loop while (< _i (JR.lexicalField this 'f_count)) do
                (block jcontinue
            (jm_stroke_7 _field (aref (JR.lexicalField this 'f_x) (JR.i32 (- _i 1))) (aref (JR.lexicalField this 'f_y) (JR.i32 (- _i 1))) (aref (JR.lexicalField this 'f_x) _i) (aref (JR.lexicalField this 'f_y) _i) 10 1.5d0 nil))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_display_3) (defgeneric jm_display_3 (this p1 p2 p3)))
(defmethod jm_display_3 ((this GDFieldPath) _layer _x _y)
  (declare (ignorable this _layer _x _y))
  (let (_painter _px _py _i)
  (declare (ignorable _painter _px _py _i))
    (block jreturn
        (if (not (typep (slot-value _layer 'f_primitiveDrawing) 'GDPrimitiveDrawing))
            (progn
            (return-from jreturn)))
        (setf _painter (slot-value _layer 'f_primitiveDrawing))
        (jm_clearShapes_0 _painter)
        (if (not (JR.lexicalField this 'f_drawing))
            (progn
            (return-from jreturn)))
        (progn
            (setf _i 1)
            (block jbreak (loop while (<= _i (JR.lexicalField this 'f_count)) do
                (block jcontinue
            (setf _px (if (= _i (JR.lexicalField this 'f_count)) _x (aref (JR.lexicalField this 'f_x) _i)))
            (setf _py (if (= _i (JR.lexicalField this 'f_count)) _y (aref (JR.lexicalField this 'f_y) _i)))
            (jm_draw_6 _painter nil (JR.i32 (- (JR.i32 (aref (JR.lexicalField this 'f_x) (JR.i32 (- _i 1)))) (jm_getXP_0 _layer))) (JR.i32 (- (JR.i32 (aref (JR.lexicalField this 'f_y) (JR.i32 (- _i 1)))) (jm_getYP_0 _layer))) (JR.i32 (- (JR.i32 _px) (jm_getXP_0 _layer))) (JR.i32 (- (JR.i32 _py) (jm_getYP_0 _layer))) 4))
                (setf _i (JR.i32 (+ _i 1)))))))))


(JR.classPackage "GDFieldPath" "org.allbinary.game.canvas")

