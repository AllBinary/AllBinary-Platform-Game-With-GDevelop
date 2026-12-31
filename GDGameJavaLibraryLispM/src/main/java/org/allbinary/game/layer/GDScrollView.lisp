;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; A vertical ScrollableText surface with a fixed track and a draggable thumb. 
(defclass GDScrollView (JObject)
  ((f_width :initform 0)
   (f_height :initform 0)
   (f_track :initform 0)
   (f_thumb :initform 0)
   (f_stride :initform 0)
   (f_limit :initform 0)
   (f_pixels :initform nil)
   (f_view :initform nil)
   (f_pointer :initform 0)
   (f_start :initform 0)
   (f_initial :initform 0)
   (f_thumbDrag :initform nil)
   (f_page :initform nil)
   (f_offset :initform 0)))

(defvar GDScrollView.jcell_EMPTY :jnone)
(defun GDScrollView.jstatic_EMPTY ()
  (when (eq GDScrollView.jcell_EMPTY :jnone) (setf GDScrollView.jcell_EMPTY (GDScrollView.jnew_0)))
  GDScrollView.jcell_EMPTY)
(defun (setf GDScrollView.jstatic_EMPTY) (value) (setf GDScrollView.jcell_EMPTY value))

    
(defun GDScrollView.jnew_0 ()
  (let ((this (make-instance 'GDScrollView)))
    (GDScrollView.jinit_0 this)
    this))

(defun GDScrollView.jinit_0 (this)
  (declare (ignorable this))
    
    
    
    
    
    
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_view) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_pointer) (JR.i32 (- 1)))
    
    
    
    
    
  (let ()
    (block jreturn nil))
  this)

    
(defun GDScrollView.jnew_5 (_asset _width _height _track _thumb)
  (declare (ignorable _asset _width _height _track _thumb))
  (let ((this (make-instance 'GDScrollView)))
    (GDScrollView.jinit_5 this _asset _width _height _track _thumb)
    this))

(defun GDScrollView.jinit_5 (this _asset _width _height _track _thumb)
  (declare (ignorable this _asset _width _height _track _thumb))
    
    
    
    
    
    
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_view) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_pointer) (JR.i32 (- 1)))
    
    
    
    
    
  (let (_atlas)
  (declare (ignorable _atlas))
    (block jreturn
        (setf _atlas (GDWorldImage.jm_load_1 _asset))
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_track) _track)
        (setf (JR.lexicalField this 'f_thumb) _thumb)
        (setf (JR.lexicalField this 'f_stride) (jm_getWidth_0 _atlas))
        (setf (JR.lexicalField this 'f_limit) (JR.i32 (- (jm_getHeight_0 _atlas) _height)))
        (if (or (or (< (JR.lexicalField this 'f_limit) 0) (< (JR.lexicalField this 'f_stride) (JR.i32 (+ _width _track)))) (> _thumb _height))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" _asset))))
        (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_stride) (jm_getHeight_0 _atlas))))))
        (setf (JR.lexicalField this 'f_view) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
        (jm_getRGB_7 _atlas (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_stride) 0 0 (JR.lexicalField this 'f_stride) (jm_getHeight_0 _atlas))))
  this)

    
(unless (fboundp 'jm_position_0) (defgeneric jm_position_0 (this)))
(defmethod jm_position_0 ((this GDScrollView))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_offset)))))

    
(unless (fboundp 'jm_range_0) (defgeneric jm_range_0 (this)))
(defmethod jm_range_0 ((this GDScrollView))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_limit)))))

    
(unless (fboundp 'jm_thumbY_1) (defgeneric jm_thumbY_1 (this p1)))
(defmethod jm_thumbY_1 ((this GDScrollView) _position)
  (declare (ignorable this _position))
  (let ()
    (block jreturn
        (return-from jreturn (if (= (JR.lexicalField this 'f_limit) 0) 0 (JR.round (/ (* (coerce _position 'single-float) (coerce (JR.i32 (- (JR.lexicalField this 'f_height) (JR.lexicalField this 'f_thumb))) 'single-float)) (coerce (JR.lexicalField this 'f_limit) 'single-float))))))))

    
(unless (fboundp 'jm_drag_5) (defgeneric jm_drag_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_drag_5 ((this GDScrollView) _id _x _y _currentY _released)
  (declare (ignorable this _id _x _y _currentY _released))
  (let (_top _delta _change)
  (declare (ignorable _top _delta _change))
    (block jreturn
        (if (or (or (or (or (= (JR.lexicalField this 'f_limit) 0) (< _x 0)) (< _y 0)) (>= _x (JR.lexicalField this 'f_width))) (>= _y (JR.lexicalField this 'f_height)))
            (progn
            (return-from jreturn)))
        (if (= (JR.lexicalField this 'f_pointer) (JR.i32 (- 1)))
            (progn
            (setf (JR.lexicalField this 'f_pointer) _id)
            (setf (JR.lexicalField this 'f_initial) (JR.lexicalField this 'f_offset))
            (setf (JR.lexicalField this 'f_start) _y)
            (setf (JR.lexicalField this 'f_thumbDrag) (and (> (JR.lexicalField this 'f_track) 0) (>= _x (JR.i32 (- (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_track))))))
            (setf _top (jm_thumbY_1 this (JR.lexicalField this 'f_offset)))
            (setf (JR.lexicalField this 'f_page) (and (JR.lexicalField this 'f_thumbDrag) (or (< _y _top) (>= _y (JR.i32 (+ _top (JR.lexicalField this 'f_thumb)))))))))
        (if (/= (JR.lexicalField this 'f_pointer) _id)
            (progn
            (return-from jreturn)))
        (if (JR.lexicalField this 'f_page)
            (progn
            (if _released
                (progn
                (setf (JR.lexicalField this 'f_offset) (if (< _currentY (jm_thumbY_1 this (JR.lexicalField this 'f_initial))) 0 (JR.lexicalField this 'f_limit))))))
            (progn
            (setf _delta (JR.i32 (- _currentY (JR.lexicalField this 'f_start))))
            (setf _change (if (JR.lexicalField this 'f_thumbDrag) (JR.round (/ (* (coerce _delta 'single-float) (coerce (JR.lexicalField this 'f_limit) 'single-float)) (max 1 (JR.i32 (- (JR.lexicalField this 'f_height) (JR.lexicalField this 'f_thumb)))))) (JR.i32 (- _delta))))
            (setf (JR.lexicalField this 'f_offset) (max 0 (min (JR.lexicalField this 'f_limit) (JR.i32 (+ (JR.lexicalField this 'f_initial) _change)))))))
        (if _released
            (progn
            (setf (JR.lexicalField this 'f_pointer) (JR.i32 (- 1))))))))

    
(unless (fboundp 'jm_end_0) (defgeneric jm_end_0 (this)))
(defmethod jm_end_0 ((this GDScrollView))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pointer) (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDScrollView) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_position _top _textWidth _dest _start _color _col _row)
  (declare (ignorable _position _top _textWidth _dest _start _color _col _row))
    (block jreturn
        (setf _position (JR.lexicalField this 'f_offset))
        (setf _top (jm_thumbY_1 this _position))
        (setf _textWidth (JR.i32 (- (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_track))))
        (progn
            (setf _row 0)
            (block jbreak (loop while (< _row (JR.lexicalField this 'f_height)) do
                (block jcontinue
            (setf _dest (JR.i32 (* _row (JR.lexicalField this 'f_width))))
            (JR.arraycopy (JR.lexicalField this 'f_pixels) (JR.i32 (* (JR.i32 (+ _position _row)) (JR.lexicalField this 'f_stride))) (JR.lexicalField this 'f_view) _dest _textWidth)
            (if (= (JR.lexicalField this 'f_track) 0)
                (progn
                (return-from jcontinue)))
            (JR.arraycopy (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* _row (JR.lexicalField this 'f_stride))) _textWidth)) (JR.lexicalField this 'f_view) (JR.i32 (+ _dest _textWidth)) (JR.lexicalField this 'f_track))
            (if (and (>= _row _top) (< _row (JR.i32 (+ _top (JR.lexicalField this 'f_thumb)))))
                (progn
                (setf _start (JR.i32 (+ (JR.i32 (* (JR.i32 (- _row _top)) (JR.lexicalField this 'f_stride))) (JR.lexicalField this 'f_width))))
                (progn
                    (setf _col 0)
                    (block jbreak (loop while (< _col (JR.lexicalField this 'f_track)) do
                        (block jcontinue
                    (setf _color (aref (JR.lexicalField this 'f_pixels) (JR.i32 (+ _start _col))))
                    (if (> (JR.urshift _color 24) 127)
                        (progn
                        (setf (aref (JR.lexicalField this 'f_view) (JR.i32 (+ (JR.i32 (+ _dest _textWidth)) _col))) _color))))
                        (setf _col (JR.i32 (+ _col 1)))))))))
                (setf _row (JR.i32 (+ _row 1))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_view) 0 (JR.lexicalField this 'f_width) _x _y (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) t))))


(JR.classPackage "GDScrollView" "org.allbinary.game.layer")

