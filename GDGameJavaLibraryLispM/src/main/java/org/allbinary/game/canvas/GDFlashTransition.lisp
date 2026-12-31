;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
(defclass GDFlashTransition (JObject)
  ((f_clock :initform nil)
   (f_start :initform 0)
   (f_duration :initform 0)
   (f_color :initform 0)
   (f_opacity :initform 0)
   (f_type :initform nil)
   (f_direction :initform nil)
   (f_row :initform nil)))

(defvar GDFlashTransition.jcell_NONE :jnone)
(defun GDFlashTransition.jstatic_NONE ()
  (when (eq GDFlashTransition.jcell_NONE :jnone) (setf GDFlashTransition.jcell_NONE (JR.newArray nil 0)))
  GDFlashTransition.jcell_NONE)
(defun (setf GDFlashTransition.jstatic_NONE) (value) (setf GDFlashTransition.jcell_NONE value))

    
(defun GDFlashTransition.jnew_6 (_clock _color _seconds _type _direction _opacity)
  (declare (ignorable _clock _color _seconds _type _direction _opacity))
  (let ((this (make-instance 'GDFlashTransition)))
    (GDFlashTransition.jinit_6 this _clock _color _seconds _type _direction _opacity)
    this))

(defun GDFlashTransition.jinit_6 (this _clock _color _seconds _type _direction _opacity)
  (declare (ignorable this _clock _color _seconds _type _direction _opacity))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_row) (JR.tagArray "I" (JR.newArray 0 0)))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_clock) _clock)
        (setf (JR.lexicalField this 'f_start) (jm_sceneTime_0 _clock))
        (setf (JR.lexicalField this 'f_duration) (max 0 (JR.round (* _seconds 1000.0d0))))
        (setf (JR.lexicalField this 'f_color) (logand _color #xffffff))
        (setf (JR.lexicalField this 'f_opacity) (if (<= _opacity 0) 255 (min 255 _opacity)))
        (setf (JR.lexicalField this 'f_type) (if (= (length _type) 0) "Flash" _type))
        (setf (JR.lexicalField this 'f_direction) _direction)))
  this)

    
(unless (fboundp 'jm_ended_0) (defgeneric jm_ended_0 (this)))
(defmethod jm_ended_0 ((this GDFlashTransition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (>= (JR.i64 (- (jm_sceneTime_0 (JR.lexicalField this 'f_clock)) (JR.lexicalField this 'f_start))) (JR.lexicalField this 'f_duration))))))

    
(unless (fboundp 'jm_progress_0) (defgeneric jm_progress_0 (this)))
(defmethod jm_progress_0 ((this GDFlashTransition))
  (declare (ignorable this))
  (let (_elapsed _t)
  (declare (ignorable _elapsed _t))
    (block jreturn
        (setf _elapsed (max 0 (JR.i64 (- (jm_sceneTime_0 (JR.lexicalField this 'f_clock)) (JR.lexicalField this 'f_start)))))
        (setf _t (if (= (JR.lexicalField this 'f_duration) 0) 1 (min 1.0d0 (/ (coerce _elapsed 'double-float) (coerce (JR.lexicalField this 'f_duration) 'double-float)))))
        (if (equal (JR.lexicalField this 'f_direction) "Backward")
            (progn
            (return-from jreturn (- 1.0d0 _t))))
        (if (equal (JR.lexicalField this 'f_direction) "Both")
            (progn
            (return-from jreturn (min (* 2.0d0 _t) (* 2.0d0 (- 1.0d0 _t))))))
        (return-from jreturn _t))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this GDFlashTransition) _graphics)
  (declare (ignorable this _graphics))
  (let (_progress _left _top _width _height _alpha _w _h _circle _radius _original _inset _dy _half _y)
  (declare (ignorable _progress _left _top _width _height _alpha _w _h _circle _radius _original _inset _dy _half _y))
    (block jreturn
        (setf _progress (jm_progress_0 this))
        (if (<= _progress 0.0d0)
            (progn
            (return-from jreturn)))
        (setf _left (jm_getClipX_0 _graphics))
        (setf _top (jm_getClipY_0 _graphics))
        (setf _width (jm_getClipWidth_0 _graphics))
        (setf _height (jm_getClipHeight_0 _graphics))
        (if (or (<= _width 0) (<= _height 0))
            (progn
            (return-from jreturn)))
        (setf _alpha (if (equal (JR.lexicalField this 'f_type) "Flash") (JR.i32 (JR.round (* _progress (coerce (JR.lexicalField this 'f_opacity) 'double-float)))) (JR.lexicalField this 'f_opacity)))
        (if (= _alpha 0)
            (progn
            (return-from jreturn)))
        (setf _w (if (equal (JR.lexicalField this 'f_type) "Horizontal") (JR.i32 (JR.round (* _progress (coerce _width 'double-float)))) _width))
        (setf _h (if (equal (JR.lexicalField this 'f_type) "Vertical") (JR.i32 (JR.round (* _progress (coerce _height 'double-float)))) _height))
        (if (or (= _w 0) (= _h 0))
            (progn
            (return-from jreturn)))
        (setf _circle (and (equal (JR.lexicalField this 'f_type) "Circular") (< _progress 1.0d0)))
        (setf _radius (JR.i32 (fceiling (* (+ (* (JR.hypot _width _height) 0.5d0) 1.0d0) _progress))))
        (if (= _alpha 255)
            (progn
            (setf _original (jm_getColor_0 _graphics))
            (unwind-protect (progn
                (jm_setColor_1 _graphics (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_color)))
                (if _circle
                    (progn
                    (jm_fillArc_6 _graphics (JR.i32 (- (JR.i32 (+ _left (JR.idiv _width 2))) _radius)) (JR.i32 (- (JR.i32 (+ _top (JR.idiv _height 2))) _radius)) (JR.i32 (* _radius 2)) (JR.i32 (* _radius 2)) 0 360))
                    (progn
                    (jm_fillRect_4 _graphics _left _top _w _h))))
                (progn
                (jm_setColor_1 _graphics _original)))
            (return-from jreturn)))
        (if (< (length (JR.lexicalField this 'f_row)) _w)
            (progn
            (setf (JR.lexicalField this 'f_row) (JR.tagArray "I" (JR.newArray 0 _w)))))
        (Arrays.jm_fill_2 (JR.lexicalField this 'f_row) (logior (JR.i32 (ash _alpha (logand 24 31))) (JR.lexicalField this 'f_color)))
        (progn
            (setf _y 0)
            (block jbreak (loop while (< _y _h) do
                (block jcontinue
            (setf _inset 0)
            (if _circle
                (progn
                (setf _dy (JR.i32 (- _y (JR.idiv _height 2))))
                (if (>= (abs _dy) _radius)
                    (progn
                    (return-from jcontinue)))
                (setf _half (JR.i32 (sqrt (- (* (coerce _radius 'double-float) (coerce _radius 'double-float)) (* (coerce _dy 'double-float) (coerce _dy 'double-float))))))
                (setf _inset (max 0 (JR.i32 (- (JR.idiv _width 2) _half))))))
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_row) 0 _w (JR.i32 (+ _left _inset)) (JR.i32 (+ _top _y)) (JR.i32 (- _w (JR.i32 (* 2 _inset)))) 1 t))
                (setf _y (JR.i32 (+ _y 1)))))))))


(JR.classPackage "GDFlashTransition" "org.allbinary.game.canvas")

