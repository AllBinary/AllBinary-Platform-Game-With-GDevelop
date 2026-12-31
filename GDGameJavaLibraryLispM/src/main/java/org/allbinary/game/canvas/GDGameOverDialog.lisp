;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Score and retry controls for the GameOverDialog extension. 
(defclass GDGameOverDialog (JObject)
  ((f_header :initform nil)
   (f_highScore :initform nil)
   (f_retry :initform nil)
   (f_maximum :initform 0)
   (f_bounds :initform nil)
   (f_ready :initform nil)
   (f_scoreLabel :initform nil)
   (f_challenge :initform nil)))

(defvar GDGameOverDialog.jcell_EMPTY :jnone)
(defun GDGameOverDialog.jstatic_EMPTY ()
  (when (eq GDGameOverDialog.jcell_EMPTY :jnone) (setf GDGameOverDialog.jcell_EMPTY (GDGameOverDialog.jnew_5 "" "" "" 0 (JR.tagArray "I" (JR.newArray 0 0)))))
  GDGameOverDialog.jcell_EMPTY)
(defun (setf GDGameOverDialog.jstatic_EMPTY) (value) (setf GDGameOverDialog.jcell_EMPTY value))

    
(defun GDGameOverDialog.jnew_5 (_header _highScore _retry _maximum _bounds)
  (declare (ignorable _header _highScore _retry _maximum _bounds))
  (let ((this (make-instance 'GDGameOverDialog)))
    (GDGameOverDialog.jinit_5 this _header _highScore _retry _maximum _bounds)
    this))

(defun GDGameOverDialog.jinit_5 (this _header _highScore _retry _maximum _bounds)
  (declare (ignorable this _header _highScore _retry _maximum _bounds))
    
    
    
    
    
    
    (setf (slot-value this 'f_scoreLabel) "")
    (setf (slot-value this 'f_challenge) "")
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_header) _header)
        (setf (JR.lexicalField this 'f_highScore) _highScore)
        (setf (JR.lexicalField this 'f_retry) _retry)
        (setf (JR.lexicalField this 'f_maximum) _maximum)
        (setf (JR.lexicalField this 'f_bounds) _bounds)))
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDGameOverDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_ready) nil))))

    
(unless (fboundp 'jm_setScore_1) (defgeneric jm_setScore_1 (this p1)))
(defmethod jm_setScore_1 ((this GDGameOverDialog) _score)
  (declare (ignorable this _score))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_scoreLabel) (JR.concat (JR.concat "You got " (JR.str _score)) " points!"))
        (setf (JR.lexicalField this 'f_challenge) (if (< _score (JR.lexicalField this 'f_maximum)) (JR.concat (JR.concat "Can you get " (JR.str (JR.lexicalField this 'f_maximum))) " points?") (JR.lexicalField this 'f_highScore)))
        (setf (JR.lexicalField this 'f_ready) t))))

    
(unless (fboundp 'jm_retryClicked_2) (defgeneric jm_retryClicked_2 (this p1 p2)))
(defmethod jm_retryClicked_2 ((this GDGameOverDialog) _state _layer)
  (declare (ignorable this _state _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (and (JR.lexicalField this 'f_ready) (jm_isVisible_0 _layer)) (= (jm_titleHit_2 _state _layer (JR.lexicalField this 'f_bounds)) 0))))))

    
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this GDGameOverDialog) _graphics _x _y _width _height)
  (declare (ignorable this _graphics _x _y _width _height))
  (let (_font _color _center _left _top _w _h)
  (declare (ignorable _font _color _center _left _top _w _h))
    (block jreturn
        (if (or (or (or (or (not (JR.lexicalField this 'f_ready)) (<= _width 0)) (<= _height 0)) (<= (aref (JR.lexicalField this 'f_bounds) 0) 0)) (<= (aref (JR.lexicalField this 'f_bounds) 1) 0))
            (progn
            (return-from jreturn)))
        (setf _font (jm_getFont_0 _graphics))
        (setf _color (jm_getColor_0 _graphics))
        (unwind-protect (progn
            (setf _center (JR.i32 (+ _x (JR.idiv _width 2))))
            (GDSettingsDialog.jm_box_6 _graphics _x _y _width _height #x20213b)
            (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 12 (JR.idiv _height 11))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_header) _center (JR.i32 (+ _y (JR.idiv _height 4))))
            (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (max 10 (JR.idiv _height 16))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_scoreLabel) _center (JR.i32 (+ _y (JR.idiv (JR.i32 (* _height 2)) 5))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_challenge) _center (JR.i32 (+ _y (JR.idiv (JR.i32 (* _height 3)) 5))))
            (setf _left (JR.i32 (+ _x (JR.idiv (JR.i32 (* (aref (JR.lexicalField this 'f_bounds) 2) _width)) (aref (JR.lexicalField this 'f_bounds) 0)))))
            (setf _top (JR.i32 (+ _y (JR.idiv (JR.i32 (* (aref (JR.lexicalField this 'f_bounds) 3) _height)) (aref (JR.lexicalField this 'f_bounds) 1)))))
            (setf _w (JR.idiv (JR.i32 (* (aref (JR.lexicalField this 'f_bounds) 4) _width)) (aref (JR.lexicalField this 'f_bounds) 0)))
            (setf _h (JR.idiv (JR.i32 (* (aref (JR.lexicalField this 'f_bounds) 5) _height)) (aref (JR.lexicalField this 'f_bounds) 1)))
            (GDSettingsDialog.jm_box_6 _graphics _left _top _w _h #x783ac2)
            (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_retry) (JR.i32 (+ _left (JR.idiv _w 2))) (JR.i32 (+ _top (JR.idiv _h 2)))))
            (progn
            (jm_setFont_1 _graphics _font)
            (jm_setColor_1 _graphics _color))))))


(JR.classPackage "GDGameOverDialog" "org.allbinary.game.canvas")

