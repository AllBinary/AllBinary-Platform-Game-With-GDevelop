;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Clockwise phase follows the four edge durations, with a movable origin. 
(defclass GDRectanglePath (JObject)
  ((f_left :initform 0.0d0)
   (f_right :initform 0.0d0)
   (f_top :initform 0.0d0)
   (f_bottom :initform 0.0d0)
   (f_horizontal :initform 0.0d0)
   (f_vertical :initform 0.0d0)
   (f_progress :initform 0.0d0)
   (f_easing :initform nil)
   (f_previousX :initform 0)
   (f_previousY :initform 0)
   (f_clockwise :initform nil)))

(defvar GDRectanglePath.jcell_EMPTY :jnone)
(defun GDRectanglePath.jstatic_EMPTY ()
  (when (eq GDRectanglePath.jcell_EMPTY :jnone) (setf GDRectanglePath.jcell_EMPTY (GDRectanglePath.jnew_0)))
  GDRectanglePath.jcell_EMPTY)
(defun (setf GDRectanglePath.jstatic_EMPTY) (value) (setf GDRectanglePath.jcell_EMPTY value))

    
(defun GDRectanglePath.jnew_0 ()
  (let ((this (make-instance 'GDRectanglePath)))
    (GDRectanglePath.jinit_0 this)
    this))

(defun GDRectanglePath.jinit_0 (this)
  (declare (ignorable this))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_easing) "")
    
    
    
  (let ()
    (block jreturn nil))
  this)

    
(defun GDRectanglePath.jnew_8 (_layer _width _height _horizontal _vertical _clockwise _corner _easing)
  (declare (ignorable _layer _width _height _horizontal _vertical _clockwise _corner _easing))
  (let ((this (make-instance 'GDRectanglePath)))
    (GDRectanglePath.jinit_8 this _layer _width _height _horizontal _vertical _clockwise _corner _easing)
    this))

(defun GDRectanglePath.jinit_8 (this _layer _width _height _horizontal _vertical _clockwise _corner _easing)
  (declare (ignorable this _layer _width _height _horizontal _vertical _clockwise _corner _easing))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_easing) "")
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_previousX) (jm_getXP_0 _layer))
        (setf (JR.lexicalField this 'f_previousY) (jm_getYP_0 _layer))
        (setf (JR.lexicalField this 'f_left) (JR.i32 (- (JR.lexicalField this 'f_previousX) (if (JR.contains _corner "right") _width 0))))
        (setf (JR.lexicalField this 'f_top) (JR.i32 (- (JR.lexicalField this 'f_previousY) (if (JR.startsWith _corner "Bottom") _height 0))))
        (setf (JR.lexicalField this 'f_right) (+ (JR.lexicalField this 'f_left) _width))
        (setf (JR.lexicalField this 'f_bottom) (+ (JR.lexicalField this 'f_top) _height))
        (setf (JR.lexicalField this 'f_horizontal) (max 0.001d0 _horizontal))
        (setf (JR.lexicalField this 'f_vertical) (max 0.001d0 _vertical))
        (setf (JR.lexicalField this 'f_clockwise) _clockwise)
        (setf (JR.lexicalField this 'f_easing) _easing)
        (jm_corner_1 this _corner)))
  this)

    
(unless (fboundp 'jm_duration_0) (defgeneric jm_duration_0 (this)))
(defmethod jm_duration_0 ((this GDRectanglePath))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (* 2.0d0 (+ (JR.lexicalField this 'f_horizontal) (JR.lexicalField this 'f_vertical)))))))

    
(unless (fboundp 'jm_nearestCorner_2) (defgeneric jm_nearestCorner_2 (this p1 p2)))
(defmethod jm_nearestCorner_2 ((this GDRectanglePath) _x _y)
  (declare (ignorable this _x _y))
  (let (_rightSide _bottomSide)
  (declare (ignorable _rightSide _bottomSide))
    (block jreturn
        (setf _rightSide (< (abs (- (JR.lexicalField this 'f_right) _x)) (abs (- (JR.lexicalField this 'f_left) _x))))
        (setf _bottomSide (< (abs (- (JR.lexicalField this 'f_bottom) _y)) (abs (- (JR.lexicalField this 'f_top) _y))))
        (if _bottomSide
            (progn
            (jm_corner_1 this (if _rightSide "Bottom-right corner" "Bottom-left corner")))
            (progn
            (jm_corner_1 this (if _rightSide "Top-right corner" "Top-left corner")))))))

    
(unless (fboundp 'jm_corner_1) (defgeneric jm_corner_1 (this p1)))
(defmethod jm_corner_1 ((this GDRectanglePath) _corner)
  (declare (ignorable this _corner))
  (let ()
    (block jreturn
        (let ((jswitch _corner))
            (cond
                ((or (equal jswitch "Top-right corner"))
                (setf (JR.lexicalField this 'f_progress) (/ (JR.lexicalField this 'f_horizontal) (jm_duration_0 this)))
                nil)
                ((or (equal jswitch "Bottom-right corner"))
                (setf (JR.lexicalField this 'f_progress) 0.5d0)
                nil)
                ((or (equal jswitch "Bottom-left corner"))
                (setf (JR.lexicalField this 'f_progress) (+ 0.5d0 (/ (JR.lexicalField this 'f_horizontal) (jm_duration_0 this))))
                nil)
                (t
                (setf (JR.lexicalField this 'f_progress) 0.0d0)))))))

    
(unless (fboundp 'jm_edge_0) (defgeneric jm_edge_0 (this)))
(defmethod jm_edge_0 ((this GDRectanglePath))
  (declare (ignorable this))
  (let (_t)
  (declare (ignorable _t))
    (block jreturn
        (setf _t (* (JR.lexicalField this 'f_progress) (jm_duration_0 this)))
        (if (< _t (JR.lexicalField this 'f_horizontal))
            (progn
            (return-from jreturn 0)))
        (if (< _t (+ (JR.lexicalField this 'f_horizontal) (JR.lexicalField this 'f_vertical)))
            (progn
            (return-from jreturn 1)))
        (if (< _t (+ (* 2.0d0 (JR.lexicalField this 'f_horizontal)) (JR.lexicalField this 'f_vertical)))
            (progn
            (return-from jreturn 2)))
        (return-from jreturn 3))))

    
(unless (fboundp 'jm_matches_1) (defgeneric jm_matches_1 (this p1)))
(defmethod jm_matches_1 ((this GDRectanglePath) _condition)
  (declare (ignorable this _condition))
  (let (_edge _moving)
  (declare (ignorable _edge _moving))
    (block jreturn
        (setf _edge (jm_edge_0 this))
        (setf _moving (rem (JR.i32 (+ _edge (if (JR.lexicalField this 'f_clockwise) 0 2))) 4))
        (let ((jswitch _condition))
            (cond
                ((or (equal jswitch "IsMovingClockwise"))
                (return-from jreturn (JR.lexicalField this 'f_clockwise)))
                ((or (equal jswitch "IsMovingRight"))
                (return-from jreturn (= _moving 0)))
                ((or (equal jswitch "IsMovingDown"))
                (return-from jreturn (= _moving 1)))
                ((or (equal jswitch "IsMovingLeft"))
                (return-from jreturn (= _moving 2)))
                ((or (equal jswitch "IsMovingUp"))
                (return-from jreturn (= _moving 3)))
                ((or (equal jswitch "IsOnTop"))
                (return-from jreturn (= _edge 0)))
                ((or (equal jswitch "IsOnRight"))
                (return-from jreturn (= _edge 1)))
                ((or (equal jswitch "IsOnBottom"))
                (return-from jreturn (= _edge 2)))
                ((or (equal jswitch "IsOnLeft"))
                (return-from jreturn (= _edge 3)))
                (t
                (JR.throw (JR.newException "IllegalArgumentException" _condition))))))))

    
(unless (fboundp 'jm_value_1) (defgeneric jm_value_1 (this p1)))
(defmethod jm_value_1 ((this GDRectanglePath) _property)
  (declare (ignorable this _property))
  (let ()
    (block jreturn
        (let ((jswitch _property))
            (cond
                ((or (equal jswitch "HorizontalEdgeDuration"))
                (return-from jreturn (JR.lexicalField this 'f_horizontal)))
                ((or (equal jswitch "VerticalEdgeDuration"))
                (return-from jreturn (JR.lexicalField this 'f_vertical)))
                ((or (equal jswitch "Left"))
                (return-from jreturn (JR.lexicalField this 'f_left)))
                ((or (equal jswitch "Right"))
                (return-from jreturn (JR.lexicalField this 'f_right)))
                ((or (equal jswitch "Top"))
                (return-from jreturn (JR.lexicalField this 'f_top)))
                ((or (equal jswitch "Bottom"))
                (return-from jreturn (JR.lexicalField this 'f_bottom)))
                ((or (equal jswitch "Width"))
                (return-from jreturn (- (JR.lexicalField this 'f_right) (JR.lexicalField this 'f_left))))
                ((or (equal jswitch "Height"))
                (return-from jreturn (- (JR.lexicalField this 'f_bottom) (JR.lexicalField this 'f_top))))
                ((or (equal jswitch "LoopDuration"))
                (return-from jreturn (jm_duration_0 this)))
                ((or (equal jswitch "CurrentTime"))
                (return-from jreturn (* (JR.lexicalField this 'f_progress) (jm_duration_0 this))))
                (t
                (JR.throw (JR.newException "IllegalArgumentException" _property))))))))

    
(unless (fboundp 'jm_toggle_0) (defgeneric jm_toggle_0 (this)))
(defmethod jm_toggle_0 ((this GDRectanglePath))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_clockwise) (not (JR.lexicalField this 'f_clockwise))))))

    
(unless (fboundp 'jm_set_2) (defgeneric jm_set_2 (this p1 p2)))
(defmethod jm_set_2 ((this GDRectanglePath) _property _value)
  (declare (ignorable this _property _value))
  (let ()
    (block jreturn
        (let ((jswitch _property))
            (cond
                ((or (equal jswitch "SetLeft"))
                (setf (JR.lexicalField this 'f_left) _value)
                nil)
                ((or (equal jswitch "SetRight"))
                (setf (JR.lexicalField this 'f_right) _value)
                nil)
                ((or (equal jswitch "SetTop"))
                (setf (JR.lexicalField this 'f_top) _value)
                nil)
                ((or (equal jswitch "SetBottom"))
                (setf (JR.lexicalField this 'f_bottom) _value)
                nil)
                ((or (equal jswitch "SetHorizontalEdgeDuration"))
                (setf (JR.lexicalField this 'f_horizontal) (max 0.001d0 _value))
                nil)
                ((or (equal jswitch "SetVerticalEdgeDuration"))
                (setf (JR.lexicalField this 'f_vertical) (max 0.001d0 _value))
                nil)
                (t
                (JR.throw (JR.newException "IllegalArgumentException" _property))))))))

    
(unless (fboundp 'jm_ease_1) (defgeneric jm_ease_1 (this p1)))
(defmethod jm_ease_1 ((this GDRectanglePath) _t)
  (declare (ignorable this _t))
  (let (_s _x)
  (declare (ignorable _s _x))
    (block jreturn
        (if (equal "easeInOutSine" (JR.lexicalField this 'f_easing))
            (progn
            (return-from jreturn (* (- 1.0d0 (cos (* (Math.jstatic_PI) _t))) 0.5d0))))
        (if (equal "easeInOutBack" (JR.lexicalField this 'f_easing))
            (progn
            (setf _s (* 1.70158d0 1.525d0))
            (setf _x (if (< _t 0.5d0) (* 2.0d0 _t) (- (* 2.0d0 _t) 2.0d0)))
            (return-from jreturn (if (< _t 0.5d0) (/ (* (* _x _x) (- (* (+ _s 1.0d0) _x) _s)) 2.0d0) (/ (+ (* (* _x _x) (+ (* (+ _s 1.0d0) _x) _s)) 2.0d0) 2.0d0)))))
        (if (equal "easeInOutQuad" (JR.lexicalField this 'f_easing))
            (progn
            (return-from jreturn (if (< _t 0.5d0) (* (* 2.0d0 _t) _t) (- 1.0d0 (* (* 2.0d0 (- 1.0d0 _t)) (- 1.0d0 _t)))))))
        (return-from jreturn _t))))

    
(unless (fboundp 'jm_step_2) (defgeneric jm_step_2 (this p1 p2)))
(defmethod jm_step_2 ((this GDRectanglePath) _layer _millis)
  (declare (ignorable this _layer _millis))
  (let (_dx _dy _time _edge _x _y _width _height)
  (declare (ignorable _dx _dy _time _edge _x _y _width _height))
    (block jreturn
        (if (eq this (GDRectanglePath.jstatic_EMPTY))
            (progn
            (return-from jreturn)))
        (setf _dx (JR.i32 (- (jm_getXP_0 _layer) (JR.lexicalField this 'f_previousX))))
        (setf _dy (JR.i32 (- (jm_getYP_0 _layer) (JR.lexicalField this 'f_previousY))))
        (setf (JR.lexicalField this 'f_left) (+ (JR.lexicalField this 'f_left) (coerce _dx 'double-float)))
        (setf (JR.lexicalField this 'f_right) (+ (JR.lexicalField this 'f_right) (coerce _dx 'double-float)))
        (setf (JR.lexicalField this 'f_top) (+ (JR.lexicalField this 'f_top) (coerce _dy 'double-float)))
        (setf (JR.lexicalField this 'f_bottom) (+ (JR.lexicalField this 'f_bottom) (coerce _dy 'double-float)))
        (setf _time (* (jm_duration_0 this) (JR.lexicalField this 'f_progress)))
        (setf _edge (jm_edge_0 this))
        (setf _x (JR.lexicalField this 'f_left))
        (setf _y (JR.lexicalField this 'f_top))
        (setf _width (- (JR.lexicalField this 'f_right) (JR.lexicalField this 'f_left)))
        (setf _height (- (JR.lexicalField this 'f_bottom) (JR.lexicalField this 'f_top)))
        (let ((jswitch _edge))
            (cond
                ((or (equal jswitch 0))
                (setf _x (+ _x (* _width (jm_ease_1 this (/ _time (JR.lexicalField this 'f_horizontal))))))
                nil)
                ((or (equal jswitch 1))
                (setf _x (JR.lexicalField this 'f_right))
                (setf _y (+ _y (* _height (jm_ease_1 this (/ (- _time (JR.lexicalField this 'f_horizontal)) (JR.lexicalField this 'f_vertical))))))
                nil)
                ((or (equal jswitch 2))
                (setf _y (JR.lexicalField this 'f_bottom))
                (setf _x (- (JR.lexicalField this 'f_right) (* _width (jm_ease_1 this (/ (- (- _time (JR.lexicalField this 'f_horizontal)) (JR.lexicalField this 'f_vertical)) (JR.lexicalField this 'f_horizontal))))))
                nil)
                ((or (equal jswitch 3))
                (setf _y (- (JR.lexicalField this 'f_bottom) (* _height (jm_ease_1 this (/ (- (- _time (* 2.0d0 (JR.lexicalField this 'f_horizontal))) (JR.lexicalField this 'f_vertical)) (JR.lexicalField this 'f_vertical))))))
                nil)
                (t
                (JR.throw (JR.newException "IllegalStateException")))))
        (setf (JR.lexicalField this 'f_previousX) (JR.i32 (JR.round _x)))
        (setf (JR.lexicalField this 'f_previousY) (JR.i32 (JR.round _y)))
        (jm_setX_1 (slot-value _layer 'f_gdObject) (JR.lexicalField this 'f_previousX))
        (jm_setY_1 (slot-value _layer 'f_gdObject) (JR.lexicalField this 'f_previousY))
        (jm_updatePosition_0 _layer)
        (setf (JR.lexicalField this 'f_progress) (+ (JR.lexicalField this 'f_progress) (/ (coerce (JR.i64 (* (JR.i64 (if (JR.lexicalField this 'f_clockwise) 1 (JR.i32 (- 1)))) _millis)) 'double-float) (* 1000.0d0 (jm_duration_0 this)))))
        (setf (JR.lexicalField this 'f_progress) (- (JR.lexicalField this 'f_progress) (ffloor (JR.lexicalField this 'f_progress)))))))


(JR.classPackage "GDRectanglePath" "org.allbinary.game.layer")

