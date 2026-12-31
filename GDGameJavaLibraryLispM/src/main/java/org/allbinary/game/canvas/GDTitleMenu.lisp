;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Selection and hit areas for a sprite-backed GDevelop title menu. 
(defclass GDTitleMenu (JObject)
  ((f_horizontal :initform nil)
   (f_keyboard :initform nil)
   (f_names :initform nil)
   (f_disabled :initform nil)
   (f_bounds :initform nil)
   (f_selected :initform 0)
   (f_clicked :initform nil)
   (f_lastFrame :initform 0)
   (f_focused :initform nil)
   (f_initialized :initform nil)
   (f_initialVisibility :initform nil)))

(defvar GDTitleMenu.jcell_EMPTY :jnone)
(defun GDTitleMenu.jstatic_EMPTY ()
  (when (eq GDTitleMenu.jcell_EMPTY :jnone) (setf GDTitleMenu.jcell_EMPTY (GDTitleMenu.jnew_4 nil nil (JR.newArray nil 0) (JR.tagArray "I" (JR.newArray 0 0)))))
  GDTitleMenu.jcell_EMPTY)
(defun (setf GDTitleMenu.jstatic_EMPTY) (value) (setf GDTitleMenu.jcell_EMPTY value))

    
(defun GDTitleMenu.jnew_4 (_horizontal _keyboard _names _bounds)
  (declare (ignorable _horizontal _keyboard _names _bounds))
  (let ((this (make-instance 'GDTitleMenu)))
    (GDTitleMenu.jinit_4 this _horizontal _keyboard _names _bounds)
    this))

(defun GDTitleMenu.jinit_4 (this _horizontal _keyboard _names _bounds)
  (declare (ignorable this _horizontal _keyboard _names _bounds))
    
    
    
    
    
    
    (setf (slot-value this 'f_clicked) "")
    (setf (slot-value this 'f_lastFrame) (JR.i64 (JR.i32 (- 1))))
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_horizontal) _horizontal)
        (setf (JR.lexicalField this 'f_keyboard) _keyboard)
        (setf (JR.lexicalField this 'f_names) _names)
        (setf (JR.lexicalField this 'f_disabled) (JR.tagArray "Z" (JR.newArray nil (length _names))))
        (setf (JR.lexicalField this 'f_bounds) _bounds)))
  this)

    
(unless (fboundp 'jm_clicked_0) (defgeneric jm_clicked_0 (this)))
(defmethod jm_clicked_0 ((this GDTitleMenu))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_clicked)))))

    
(unless (fboundp 'jm_move_1) (defgeneric jm_move_1 (this p1)))
(defmethod jm_move_1 ((this GDTitleMenu) _step)
  (declare (ignorable this _step))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_names))) do
                (block jcontinue
            (setf (JR.lexicalField this 'f_selected) (rem (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_selected) _step)) (length (JR.lexicalField this 'f_names)))) (length (JR.lexicalField this 'f_names))))
            (if (not (aref (JR.lexicalField this 'f_disabled) (JR.lexicalField this 'f_selected)))
                (progn
                (return-from jbreak))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_enable_2) (defgeneric jm_enable_2 (this p1 p2)))
(defmethod jm_enable_2 ((this GDTitleMenu) _name _enabled)
  (declare (ignorable this _name _enabled))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_names))) do
                (block jcontinue
            (if (jm_equals_1 (aref (JR.lexicalField this 'f_names) _i) _name)
                (progn
                (setf (aref (JR.lexicalField this 'f_disabled) _i) (not _enabled))
                (if (and (not _enabled) (= (JR.lexicalField this 'f_selected) _i))
                    (progn
                    (jm_move_1 this 1))))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_show_2) (defgeneric jm_show_2 (this p1 p2)))
(defmethod jm_show_2 ((this GDTitleMenu) _layer _visible)
  (declare (ignorable this _layer _visible))
  (let ()
    (block jreturn
        (if (not (JR.lexicalField this 'f_initialized))
            (progn
            (setf (JR.lexicalField this 'f_initialVisibility) _visible)
            (setf (JR.lexicalField this 'f_initialized) t)))
        (jm_setVisible_1 _layer _visible)
        (setf (JR.lexicalField this 'f_clicked) "")
        (setf (JR.lexicalField this 'f_focused) nil)
        (setf (JR.lexicalField this 'f_selected) 0)
        (if (and (> (length (JR.lexicalField this 'f_disabled)) 0) (aref (JR.lexicalField this 'f_disabled) 0))
            (progn
            (jm_move_1 this 1))))))

    
(unless (fboundp 'jm_reset_1) (defgeneric jm_reset_1 (this p1)))
(defmethod jm_reset_1 ((this GDTitleMenu) _layer)
  (declare (ignorable this _layer))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (setf (JR.lexicalField this 'f_lastFrame) (JR.i64 (JR.i32 (- 1))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_disabled))) do
                (block jcontinue
            (setf (aref (JR.lexicalField this 'f_disabled) _i) nil))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_show_2 this _layer (JR.lexicalField this 'f_initialVisibility)))))

    
(unless (fboundp 'jm_input_2) (defgeneric jm_input_2 (this p1 p2)))
(defmethod jm_input_2 ((this GDTitleMenu) _state _layer)
  (declare (ignorable this _state _layer))
  (let (_hit _next _previous)
  (declare (ignorable _hit _next _previous))
    (block jreturn
        (if (or (not (jm_isVisible_0 _layer)) (= (length (JR.lexicalField this 'f_names)) 0))
            (progn
            (return-from jreturn nil)))
        (if (= (JR.lexicalField this 'f_lastFrame) (jm_frameIndex_0 _state))
            (progn
            (return-from jreturn (not (= (length (JR.lexicalField this 'f_clicked)) 0)))))
        (setf (JR.lexicalField this 'f_lastFrame) (jm_frameIndex_0 _state))
        (setf (JR.lexicalField this 'f_clicked) "")
        (setf _hit (jm_titleHit_2 _state _layer (JR.lexicalField this 'f_bounds)))
        (if (and (>= _hit 0) (not (aref (JR.lexicalField this 'f_disabled) _hit)))
            (progn
            (setf (JR.lexicalField this 'f_selected) _hit)
            (setf (JR.lexicalField this 'f_focused) t)
            (setf (JR.lexicalField this 'f_clicked) (aref (JR.lexicalField this 'f_names) _hit)))
            (if (JR.lexicalField this 'f_keyboard)
            (progn
            (setf _next (or (jm_justPressed_1 _state (if (JR.lexicalField this 'f_horizontal) "Right" "Down")) (jm_justPressed_1 _state (if (JR.lexicalField this 'f_horizontal) "d" "s"))))
            (setf _previous (or (jm_justPressed_1 _state (if (JR.lexicalField this 'f_horizontal) "Left" "Up")) (jm_justPressed_1 _state (if (JR.lexicalField this 'f_horizontal) "a" "w"))))
            (if (or _next _previous)
                (progn
                (jm_move_1 this (if _next 1 (JR.i32 (- 1))))
                (setf (JR.lexicalField this 'f_focused) t)))
            (if (and (not (aref (JR.lexicalField this 'f_disabled) (JR.lexicalField this 'f_selected))) (or (jm_justPressed_1 _state "Return") (jm_justPressed_1 _state "Space")))
                (progn
                (setf (JR.lexicalField this 'f_clicked) (aref (JR.lexicalField this 'f_names) (JR.lexicalField this 'f_selected))))))))
        (return-from jreturn (not (= (length (JR.lexicalField this 'f_clicked)) 0))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDTitleMenu) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_index _left _top _width _height _row _i)
  (declare (ignorable _index _left _top _width _height _row _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_names))) do
                (block jcontinue
            (setf _index (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
            (setf _left (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) _index))))
            (setf _top (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _index 1))))))
            (setf _width (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _index 2))))
            (setf _height (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _index 3))))
            (if (aref (JR.lexicalField this 'f_disabled) _i)
                (progn
                (jm_setColor_1 _graphics #x393939)
                (progn
                    (setf _row 0)
                    (block jbreak (loop while (< _row _height) do
                        (block jcontinue
                    (jm_fillRect_4 _graphics _left (JR.i32 (+ _top _row)) _width 1))
                        (setf _row (JR.i32 (+ _row 3)))))))
                (if (and (JR.lexicalField this 'f_focused) (= _i (JR.lexicalField this 'f_selected)))
                (progn
                (jm_setColor_1 _graphics #xffffff)
                (jm_drawRect_4 _graphics (JR.i32 (- _left 2)) (JR.i32 (- _top 2)) (JR.i32 (+ _width 3)) (JR.i32 (+ _height 3)))))))
                (setf _i (JR.i32 (+ _i 1)))))))))


(JR.classPackage "GDTitleMenu" "org.allbinary.game.canvas")

