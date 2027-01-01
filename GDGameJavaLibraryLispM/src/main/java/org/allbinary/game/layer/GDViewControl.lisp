;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Screen controls and outline for a primitive drawing object. 
(defclass GDViewControl (JObject)
  ((f_width :initform 0)
   (f_size :initform 0)
   (f_color :initform 0)
   (f_trackHeight :initform 0)
   (f_low :initform 0.0d0)
   (f_high :initform 0.0d0)
   (f_spacing :initform 0.0d0)
   (f_value :initform 0.0d0)
   (f_checkbox :initform nil)
   (f_checked :initform nil)
   (f_readOnly :initform nil)
   (f_topAligned :initform nil)
   (f_border :initform nil)
   (f_left :initform 0)
   (f_top :initform 0)
   (f_right :initform 0)
   (f_bottom :initform 0)
   (f_outline :initform 0)
   (f_thickness :initform 0)
   (f_drawBorder :initform nil)
   (f_pixels :initform nil)
   (f_lineColor :initform 0)
   (f_filledWidth :initform 0)))

(defvar GDViewControl.jcell_EMPTY :jnone)
(defun GDViewControl.jstatic_EMPTY ()
  (when (eq GDViewControl.jcell_EMPTY :jnone) (setf GDViewControl.jcell_EMPTY (GDViewControl.jnew_0)))
  GDViewControl.jcell_EMPTY)
(defun (setf GDViewControl.jstatic_EMPTY) (value) (setf GDViewControl.jcell_EMPTY value))

(defun GDViewControl.jnew_0 ()
  (let ((this (make-instance 'GDViewControl)))
    (GDViewControl.jinit_0 this)
    this))

(defun GDViewControl.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_thickness) 1)
    
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    
    (setf (slot-value this 'f_filledWidth) (JR.i32 (- 1)))
  this)

    
(unless (fboundp 'jm_meter_4) (defgeneric jm_meter_4 (this p1 p2 p3 p4)))
(defmethod jm_meter_4 ((this GDViewControl) _width _height _maximum _value)
  (declare (ignorable this _width _height _maximum _value))
  (let ()
    (block jreturn
        (if (or (or (or (or (< _width 1) (< _height 1)) (> _width 4096)) (> _height 4096)) (> (JR.i32 (* _width _height)) 4194304))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Invalid continuous bar dimensions"))))
        (jm_slider_8 this _width _height 1 #x1877d3 0 _maximum 0 _value)
        (setf (JR.lexicalField this 'f_readOnly) t)
        (setf (JR.lexicalField this 'f_topAligned) t))))

    
(unless (fboundp 'jm_maximum_0) (defgeneric jm_maximum_0 (this)))
(defmethod jm_maximum_0 ((this GDViewControl))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_high)))))

    
(unless (fboundp 'jm_isMeter_0) (defgeneric jm_isMeter_0 (this)))
(defmethod jm_isMeter_0 ((this GDViewControl))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_topAligned)))))

    
(unless (fboundp 'jm_parseColor_1) (defgeneric jm_parseColor_1 (this p1)))
(defmethod jm_parseColor_1 ((this GDViewControl) _tint)
  (declare (ignorable this _tint))
  (let ()
    (block jreturn
        (return-from jreturn (GDRichText.jm_rgb_1 (JR.replace _tint " " ""))))))

    
(unless (fboundp 'jm_slider_8) (defgeneric jm_slider_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_slider_8 ((this GDViewControl) _length _height _thumb _tint _minimum _maximum _interval _initial)
  (declare (ignorable this _length _height _thumb _tint _minimum _maximum _interval _initial))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_width) (max 1 _length))
        (setf (JR.lexicalField this 'f_trackHeight) (max 1 _height))
        (setf (JR.lexicalField this 'f_size) (max 1 _thumb))
        (setf (JR.lexicalField this 'f_color) _tint)
        (setf (JR.lexicalField this 'f_low) _minimum)
        (setf (JR.lexicalField this 'f_high) _maximum)
        (setf (JR.lexicalField this 'f_spacing) _interval)
        (jm_setValue_1 this _initial))))

    
(unless (fboundp 'jm_checkbox_3) (defgeneric jm_checkbox_3 (this p1 p2 p3)))
(defmethod jm_checkbox_3 ((this GDViewControl) _side _tint _initial)
  (declare (ignorable this _side _tint _initial))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_checkbox) t)
        (setf (JR.lexicalField this 'f_color) _tint)
        (setf (JR.lexicalField this 'f_size) _side)
        (setf (JR.lexicalField this 'f_checked) _initial))))

    
(unless (fboundp 'jm_setChecked_1) (defgeneric jm_setChecked_1 (this p1)))
(defmethod jm_setChecked_1 ((this GDViewControl) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_checked) _value))))

    
(unless (fboundp 'jm_setReadOnly_1) (defgeneric jm_setReadOnly_1 (this p1)))
(defmethod jm_setReadOnly_1 ((this GDViewControl) _readOnly)
  (declare (ignorable this _readOnly))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_readOnly) _readOnly))))

    
(unless (fboundp 'jm_checked_0) (defgeneric jm_checked_0 (this)))
(defmethod jm_checked_0 ((this GDViewControl))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_checked)))))

    
(unless (fboundp 'jm_setValue_1) (defgeneric jm_setValue_1 (this p1)))
(defmethod jm_setValue_1 ((this GDViewControl) _next)
  (declare (ignorable this _next))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_value) (min (JR.lexicalField this 'f_high) (max (JR.lexicalField this 'f_low) _next))))))

    
(unless (fboundp 'jm_setMaximum_1) (defgeneric jm_setMaximum_1 (this p1)))
(defmethod jm_setMaximum_1 ((this GDViewControl) _maximum)
  (declare (ignorable this _maximum))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_high) (max (JR.lexicalField this 'f_low) _maximum))
        (jm_setValue_1 this (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_value_0) (defgeneric jm_value_0 (this)))
(defmethod jm_value_0 ((this GDViewControl))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_contains_2) (defgeneric jm_contains_2 (this p1 p2)))
(defmethod jm_contains_2 ((this GDViewControl) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (if (JR.lexicalField this 'f_readOnly)
            (progn
            (return-from jreturn nil)))
        (if (JR.lexicalField this 'f_checkbox)
            (progn
            (return-from jreturn (and (and (and (>= _x 0) (>= _y 0)) (< _x (JR.lexicalField this 'f_size))) (< _y (JR.lexicalField this 'f_size))))))
        (return-from jreturn (and (and (and (not (JR.lexicalField this 'f_border)) (>= _x (JR.idiv (JR.i32 (- (JR.lexicalField this 'f_size))) 2))) (<= _x (JR.i32 (+ (JR.lexicalField this 'f_width) (JR.idiv (JR.lexicalField this 'f_size) 2))))) (<= (abs _y) (JR.lexicalField this 'f_size)))))))

    
(unless (fboundp 'jm_input_2) (defgeneric jm_input_2 (this p1 p2)))
(defmethod jm_input_2 ((this GDViewControl) _x _press)
  (declare (ignorable this _x _press))
  (let (_offset _ticks _inverse)
  (declare (ignorable _offset _ticks _inverse))
    (block jreturn
        (if (JR.lexicalField this 'f_readOnly)
            (progn
            (return-from jreturn)))
        (if (JR.lexicalField this 'f_checkbox)
            (progn
            (if _press
                (progn
                (setf (JR.lexicalField this 'f_checked) (not (JR.lexicalField this 'f_checked)))))
            (return-from jreturn)))
        (setf _offset (/ (* (coerce _x 'double-float) (- (JR.lexicalField this 'f_high) (JR.lexicalField this 'f_low))) (coerce (JR.lexicalField this 'f_width) 'double-float)))
        (if (> (JR.lexicalField this 'f_spacing) 0.0d0)
            (progn
            (setf _ticks (JR.round (/ _offset (JR.lexicalField this 'f_spacing))))
            (setf _inverse (/ 1.0d0 (JR.lexicalField this 'f_spacing)))
            (jm_setValue_1 this (+ (JR.lexicalField this 'f_low) (if (= _inverse (JR.rint _inverse)) (/ (coerce _ticks 'double-float) _inverse) (* (coerce _ticks 'double-float) (JR.lexicalField this 'f_spacing))))))
            (progn
            (jm_setValue_1 this (+ (JR.lexicalField this 'f_low) _offset)))))))

    
(unless (fboundp 'jm_rectangle_5) (defgeneric jm_rectangle_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_rectangle_5 ((this GDViewControl) _x1 _y1 _x2 _y2 _tint)
  (declare (ignorable this _x1 _y1 _x2 _y2 _tint))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_border) t)
        (setf (JR.lexicalField this 'f_drawBorder) t)
        (setf (JR.lexicalField this 'f_left) _x1)
        (setf (JR.lexicalField this 'f_top) _y1)
        (setf (JR.lexicalField this 'f_right) _x2)
        (setf (JR.lexicalField this 'f_bottom) _y2)
        (setf (JR.lexicalField this 'f_color) _tint))))

    
(unless (fboundp 'jm_beginFrame_0) (defgeneric jm_beginFrame_0 (this)))
(defmethod jm_beginFrame_0 ((this GDViewControl))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_drawBorder) nil))))

    
(unless (fboundp 'jm_paintMeter_3) (defgeneric jm_paintMeter_3 (this p1 p2 p3)))
(defmethod jm_paintMeter_3 ((this GDViewControl) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_filled _length _paint _column _offset)
  (declare (ignorable _filled _length _paint _column _offset))
    (block jreturn
        (setf _filled (if (> (JR.lexicalField this 'f_high) (JR.lexicalField this 'f_low)) (JR.i32 (JR.round (/ (* (coerce (JR.lexicalField this 'f_width) 'double-float) (- (JR.lexicalField this 'f_value) (JR.lexicalField this 'f_low))) (- (JR.lexicalField this 'f_high) (JR.lexicalField this 'f_low))))) 0))
        (setf _length (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_trackHeight))))
        (if (or (or (/= _length (length (JR.lexicalField this 'f_pixels))) (/= _filled (JR.lexicalField this 'f_filledWidth))) (/= (JR.lexicalField this 'f_lineColor) (JR.lexicalField this 'f_color)))
            (progn
            (if (/= (length (JR.lexicalField this 'f_pixels)) _length)
                (progn
                (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 _length)))))
            (setf (JR.lexicalField this 'f_lineColor) (JR.lexicalField this 'f_color))
            (setf (JR.lexicalField this 'f_filledWidth) _filled)
            (setf _paint (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_color)))
            (progn
                (setf _column 0)
                (block jbreak (loop while (< _column (JR.lexicalField this 'f_width)) do
                    (block jcontinue
                (setf (aref (JR.lexicalField this 'f_pixels) _column) (if (< _column _filled) _paint (JR.i32 #x609ba9b8))))
                    (setf _column (JR.i32 (+ _column 1))))))
            (progn
                (setf _offset (JR.lexicalField this 'f_width))
                (block jbreak (loop while (< _offset _length) do
                    (block jcontinue
                (JR.arraycopy (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_pixels) _offset (JR.lexicalField this 'f_width)))
                    (setf _offset (JR.i32 (+ _offset (JR.lexicalField this 'f_width)))))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_width) _x (if (JR.lexicalField this 'f_topAligned) _y (JR.i32 (- _y (JR.idiv (JR.lexicalField this 'f_trackHeight) 2)))) (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_trackHeight) t))))

    
(unless (fboundp 'jm_edge_5) (defgeneric jm_edge_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_edge_5 ((this GDViewControl) _graphics _x _y _width _height)
  (declare (ignorable this _graphics _x _y _width _height))
  (let (_left _top _right _bottom _length)
  (declare (ignorable _left _top _right _bottom _length))
    (block jreturn
        (setf _left (max _x (jm_getClipX_0 _graphics)))
        (setf _top (max _y (jm_getClipY_0 _graphics)))
        (setf _right (min (JR.i32 (+ _x _width)) (JR.i32 (+ (jm_getClipX_0 _graphics) (jm_getClipWidth_0 _graphics)))))
        (setf _bottom (min (JR.i32 (+ _y _height)) (JR.i32 (+ (jm_getClipY_0 _graphics) (jm_getClipHeight_0 _graphics)))))
        (if (or (>= _left _right) (>= _top _bottom))
            (progn
            (return-from jreturn)))
        (setf _length (JR.i32 (* (JR.i32 (- _right _left)) (JR.i32 (- _bottom _top)))))
        (if (or (> _length (length (JR.lexicalField this 'f_pixels))) (/= (JR.lexicalField this 'f_lineColor) (JR.lexicalField this 'f_color)))
            (progn
            (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 _length)))
            (setf (JR.lexicalField this 'f_lineColor) (JR.lexicalField this 'f_color))
            (Arrays.jm_fill_2 (JR.lexicalField this 'f_pixels) (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_color)))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 (JR.i32 (- _right _left)) _left _top (JR.i32 (- _right _left)) (JR.i32 (- _bottom _top)) t))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDViewControl) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_width _height _radius _thumb _ink _pixel _dx _dy _edge _tick _column _row)
  (declare (ignorable _width _height _radius _thumb _ink _pixel _dx _dy _edge _tick _column _row))
    (block jreturn
        (if (JR.lexicalField this 'f_border)
            (progn
            (if (JR.lexicalField this 'f_drawBorder)
                (progn
                (setf _width (JR.i32 (- (JR.lexicalField this 'f_right) (JR.lexicalField this 'f_left))))
                (setf _height (JR.i32 (- (JR.lexicalField this 'f_bottom) (JR.lexicalField this 'f_top))))
                (jm_edge_5 this _graphics (JR.i32 (+ _x (JR.lexicalField this 'f_left))) (JR.i32 (+ _y (JR.lexicalField this 'f_top))) _width (JR.lexicalField this 'f_thickness))
                (jm_edge_5 this _graphics (JR.i32 (+ _x (JR.lexicalField this 'f_left))) (JR.i32 (- (JR.i32 (+ _y (JR.lexicalField this 'f_bottom))) (JR.lexicalField this 'f_thickness))) _width (JR.lexicalField this 'f_thickness))
                (jm_edge_5 this _graphics (JR.i32 (+ _x (JR.lexicalField this 'f_left))) (JR.i32 (+ _y (JR.lexicalField this 'f_top))) (JR.lexicalField this 'f_thickness) _height)
                (jm_edge_5 this _graphics (JR.i32 (- (JR.i32 (+ _x (JR.lexicalField this 'f_right))) (JR.lexicalField this 'f_thickness))) (JR.i32 (+ _y (JR.lexicalField this 'f_top))) (JR.lexicalField this 'f_thickness) _height)))
            (return-from jreturn)))
        (if (and (and (JR.lexicalField this 'f_readOnly) (not (JR.lexicalField this 'f_checkbox))) (or (JR.lexicalField this 'f_topAligned) (>= (JR.lexicalField this 'f_trackHeight) (JR.lexicalField this 'f_size))))
            (progn
            (jm_paintMeter_3 this _graphics _x _y)
            (return-from jreturn)))
        (setf _radius (JR.idiv (JR.lexicalField this 'f_size) 2))
        (setf _width (if (JR.lexicalField this 'f_checkbox) (JR.lexicalField this 'f_size) (JR.i32 (+ (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_size)))))
        (if (or (<= _width 0) (<= (JR.lexicalField this 'f_size) 0))
            (progn
            (return-from jreturn)))
        (if (/= (length (JR.lexicalField this 'f_pixels)) (JR.i32 (* _width (JR.lexicalField this 'f_size))))
            (progn
            (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width (JR.lexicalField this 'f_size))))))))
        (setf _thumb (JR.i32 (+ _radius (if (> (JR.lexicalField this 'f_high) (JR.lexicalField this 'f_low)) (JR.i32 (JR.round (/ (* (coerce (JR.lexicalField this 'f_width) 'double-float) (- (JR.lexicalField this 'f_value) (JR.lexicalField this 'f_low))) (- (JR.lexicalField this 'f_high) (JR.lexicalField this 'f_low))))) 0))))
        (setf _ink (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_color)))
        (progn
            (setf _row 0)
            (block jbreak (loop while (< _row (JR.lexicalField this 'f_size)) do
                (block jcontinue
            (progn
                (setf _column 0)
                (block jbreak (loop while (< _column _width) do
                    (block jcontinue
                (setf _pixel 0)
                (if (JR.lexicalField this 'f_checkbox)
                    (progn
                    (setf _edge (or (or (or (< _row 2) (< _column 2)) (>= _row (JR.i32 (- (JR.lexicalField this 'f_size) 2)))) (>= _column (JR.i32 (- (JR.lexicalField this 'f_size) 2)))))
                    (setf _tick (and (and (<= (abs (JR.i32 (- (JR.i32 (+ _row (abs (JR.i32 (- _column (JR.idiv (JR.lexicalField this 'f_size) 3)))))) (JR.idiv (JR.i32 (* (JR.lexicalField this 'f_size) 2)) 3)))) 1) (>= _column (JR.idiv (JR.lexicalField this 'f_size) 6))) (< _column (JR.idiv (JR.i32 (* (JR.lexicalField this 'f_size) 5)) 6))))
                    (setf _pixel (if (or _edge (and (JR.lexicalField this 'f_checked) (not _tick))) _ink (JR.i32 #xffffffff))))
                    (progn
                    (setf _dx (JR.i32 (- _column _thumb)))
                    (setf _dy (JR.i32 (- _row _radius)))
                    (if (<= (JR.i32 (+ (JR.i32 (* _dx _dx)) (JR.i32 (* _dy _dy)))) (JR.i32 (* _radius _radius)))
                        (progn
                        (setf _pixel _ink))
                        (if (and (and (and (>= _column _radius) (< _column (JR.i32 (- _width _radius)))) (>= _row (JR.i32 (- _radius (JR.idiv (JR.lexicalField this 'f_trackHeight) 2))))) (< _row (JR.i32 (+ (JR.i32 (- _radius (JR.idiv (JR.lexicalField this 'f_trackHeight) 2))) (JR.lexicalField this 'f_trackHeight)))))
                        (progn
                        (setf _pixel (if (< _column _thumb) _ink (JR.i32 #xff9ba9b8))))))))
                (setf (aref (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* _row _width)) _column))) _pixel))
                    (setf _column (JR.i32 (+ _column 1)))))))
                (setf _row (JR.i32 (+ _row 1))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 _width (if (JR.lexicalField this 'f_checkbox) _x (JR.i32 (- _x _radius))) (if (JR.lexicalField this 'f_checkbox) _y (JR.i32 (- _y _radius))) _width (JR.lexicalField this 'f_size) t))))


(JR.classPackage "GDViewControl" "org.allbinary.game.layer")

