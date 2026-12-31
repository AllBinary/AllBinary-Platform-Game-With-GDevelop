;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Projects live layer positions into a fixed map or a player-relative radar. 
(defclass GDMinimap (JObject)
  ((f_dots :initform nil)
   (f_pixels :initform nil)
   (f_used :initform 0)
   (f_count :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_shiftX :initform 0)
   (f_shiftY :initform 0)
   (f_follow :initform nil)
   (f_round :initform nil)
   (f_rotate :initform nil)
   (f_sweep :initform 0.0d0)
   (f_speed :initform 0.0d0)
   (f_focusX :initform 0.0d0)
   (f_focusY :initform 0.0d0)
   (f_angle :initform 0.0d0)
   (f_radiusX :initform 0.0d0)
   (f_radiusY :initform 0.0d0)
   (f_scaleX :initform 0.0d0)
   (f_scaleY :initform 0.0d0)))

(defvar GDMinimap.jcell_NONE :jnone)
(defun GDMinimap.jstatic_NONE ()
  (when (eq GDMinimap.jcell_NONE :jnone) (setf GDMinimap.jcell_NONE (GDMinimap.jnew_0)))
  GDMinimap.jcell_NONE)
(defun (setf GDMinimap.jstatic_NONE) (value) (setf GDMinimap.jcell_NONE value))

(defun GDMinimap.jnew_0 ()
  (let ((this (make-instance 'GDMinimap)))
    (GDMinimap.jinit_0 this)
    this))

(defun GDMinimap.jinit_0 (this)
    (setf (slot-value this 'f_dots) (ArrayList.jnew_0))
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  this)

    
(unless (fboundp 'jm_begin_14) (defgeneric jm_begin_14 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14)))
(defmethod jm_begin_14 ((this GDMinimap) _map _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed)
  (declare (ignorable this _map _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_used) 0)
        (setf (JR.lexicalField this 'f_width) (slot-value (slot-value _map 'f_gdObject) 'f_width))
        (setf (JR.lexicalField this 'f_height) (slot-value (slot-value _map 'f_gdObject) 'f_height))
        (setf (JR.lexicalField this 'f_shiftX) _shiftX)
        (setf (JR.lexicalField this 'f_shiftY) _shiftY)
        (setf (JR.lexicalField this 'f_follow) _follow)
        (setf (JR.lexicalField this 'f_round) _round)
        (setf (JR.lexicalField this 'f_rotate) _rotate)
        (setf (JR.lexicalField this 'f_speed) _speed)
        (setf (JR.lexicalField this 'f_sweep) (rem (+ (JR.lexicalField this 'f_sweep) (* (* (coerce _elapsed 'double-float) _speed) 0.001d0)) 360.0d0))
        (setf (JR.lexicalField this 'f_focusX) (+ _left (/ _areaWidth 2.0d0)))
        (setf (JR.lexicalField this 'f_focusY) (+ _top (/ _areaHeight 2.0d0)))
        (setf (JR.lexicalField this 'f_angle) 0.0d0)
        (setf (JR.lexicalField this 'f_radiusX) (max 1 (- (/ (coerce (JR.lexicalField this 'f_width) 'double-float) 2.0d0) _padding)))
        (setf (JR.lexicalField this 'f_radiusY) (max 1 (- (/ (coerce (JR.lexicalField this 'f_height) 'double-float) 2.0d0) _padding)))
        (setf (JR.lexicalField this 'f_scaleX) (/ (JR.lexicalField this 'f_radiusX) (max 1 (if _follow _range (/ _areaWidth 2.0d0)))))
        (setf (JR.lexicalField this 'f_scaleY) (/ (JR.lexicalField this 'f_radiusY) (max 1 (if _follow _range (/ _areaHeight 2.0d0))))))))

    
(unless (fboundp 'jm_focus_1) (defgeneric jm_focus_1 (this p1)))
(defmethod jm_focus_1 ((this GDMinimap) _candidates)
  (declare (ignorable this _candidates))
  (let (_target)
  (declare (ignorable _target))
    (block jreturn
        (if (or (not (JR.lexicalField this 'f_follow)) (= (jm_size_0 _candidates) 0))
            (progn
            (return-from jreturn)))
        (setf _target (jm_get_1 _candidates 0))
        (setf (JR.lexicalField this 'f_focusX) (coerce (JR.i32 (- (JR.i32 (+ (jm_CenterX_0 (slot-value _target 'f_gdObject)) (JR.lexicalField this 'f_shiftX))) (slot-value _target 'f_viewOriginX))) 'double-float))
        (setf (JR.lexicalField this 'f_focusY) (coerce (JR.i32 (- (JR.i32 (+ (jm_CenterY_0 (slot-value _target 'f_gdObject)) (JR.lexicalField this 'f_shiftY))) (slot-value _target 'f_viewOriginY))) 'double-float))
        (if (JR.lexicalField this 'f_rotate)
            (progn
            (setf (JR.lexicalField this 'f_angle) (coerce (JR.i32 (- (jm_Angle_0 (slot-value _target 'f_gdObject)))) 'double-float)))))))

    
(unless (fboundp 'jm_mark_6) (defgeneric jm_mark_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_mark_6 ((this GDMinimap) _layers _color _shape _size _edge _rotateMarker)
  (declare (ignorable this _layers _color _shape _size _edge _rotateMarker))
  (let (_rgb _cos _sin _layer _dx _dy _x _y _distance _dot _i)
  (declare (ignorable _rgb _cos _sin _layer _dx _dy _x _y _distance _dot _i))
    (block jreturn
        (setf _rgb (GDRichText.jm_rgb_1 _color))
        (setf _cos (cos (JR.toRadians (JR.lexicalField this 'f_angle))))
        (setf _sin (sin (JR.toRadians (JR.lexicalField this 'f_angle))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (setf _dx (- (coerce (JR.i32 (- (JR.i32 (+ (jm_CenterX_0 (slot-value _layer 'f_gdObject)) (JR.lexicalField this 'f_shiftX))) (slot-value _layer 'f_viewOriginX))) 'double-float) (JR.lexicalField this 'f_focusX)))
            (setf _dy (- (coerce (JR.i32 (- (JR.i32 (+ (jm_CenterY_0 (slot-value _layer 'f_gdObject)) (JR.lexicalField this 'f_shiftY))) (slot-value _layer 'f_viewOriginY))) 'double-float) (JR.lexicalField this 'f_focusY)))
            (setf _x (* (- (* _dx _cos) (* _dy _sin)) (JR.lexicalField this 'f_scaleX)))
            (setf _y (* (+ (* _dy _cos) (* _dx _sin)) (JR.lexicalField this 'f_scaleY)))
            (setf _distance (if (JR.lexicalField this 'f_round) (JR.hypot (/ _x (JR.lexicalField this 'f_radiusX)) (/ _y (JR.lexicalField this 'f_radiusY))) (max (abs (/ _x (JR.lexicalField this 'f_radiusX))) (abs (/ _y (JR.lexicalField this 'f_radiusY))))))
            (if (> _distance 1.0d0)
                (progn
                (if (not _edge)
                    (progn
                    (return-from jcontinue)))
                (setf _x (/ _x _distance))
                (setf _y (/ _y _distance))))
            (if (= (JR.lexicalField this 'f_used) (jm_size_0 (JR.lexicalField this 'f_dots)))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_dots) (JR.tagArray "I" (JR.newArray 0 6)))))
            (setf _dot (jm_get_1 (JR.lexicalField this 'f_dots) (prog1 (JR.lexicalField this 'f_used) (setf (JR.lexicalField this 'f_used) (JR.i32 (+ (JR.lexicalField this 'f_used) 1))))))
            (setf (aref _dot 0) (JR.i32 (JR.round _x)))
            (setf (aref _dot 1) (JR.i32 (JR.round _y)))
            (setf (aref _dot 2) _rgb)
            (setf (aref _dot 3) (max 1 (JR.i32 (JR.round (/ _size 2.0d0)))))
            (setf (aref _dot 4) (if (equal "Square" _shape) 4 (if (equal "Triangle" _shape) 3 (if (equal "Star" _shape) 10 (if (equal "Diamond" _shape) 8 0)))))
            (setf (aref _dot 5) (JR.i32 (+ (JR.i32 (JR.lexicalField this 'f_angle)) (if _rotateMarker (jm_Angle_0 (slot-value _layer 'f_gdObject)) 0)))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_finish_0) (defgeneric jm_finish_0 (this)))
(defmethod jm_finish_0 ((this GDMinimap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_count) (JR.lexicalField this 'f_used)))))

    
(unless (fboundp 'jm_line_5) (defgeneric jm_line_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_line_5 ((this GDMinimap) _x1 _y1 _x2 _y2 _rgb)
  (declare (ignorable this _x1 _y1 _x2 _y2 _rgb))
  (let (_length _x _y _i)
  (declare (ignorable _length _x _y _i))
    (block jreturn
        (setf _length (max 1 (max (abs (JR.i32 (- _x2 _x1))) (abs (JR.i32 (- _y2 _y1))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (<= _i _length) do
                (block jcontinue
            (setf _x (JR.i32 (+ _x1 (JR.round (/ (* (coerce (JR.i32 (- _x2 _x1)) 'single-float) (coerce _i 'single-float)) (coerce _length 'single-float))))))
            (setf _y (JR.i32 (+ _y1 (JR.round (/ (* (coerce (JR.i32 (- _y2 _y1)) 'single-float) (coerce _i 'single-float)) (coerce _length 'single-float))))))
            (if (and (and (and (>= _x 0) (< _x (JR.lexicalField this 'f_width))) (>= _y 0)) (< _y (JR.lexicalField this 'f_height)))
                (progn
                (setf (aref (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_width))) _x))) (logior (JR.i32 #xff000000) _rgb)))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDMinimap) _graphics _left _top)
  (declare (ignorable this _graphics _left _top))
  (let (_cx _cy _dot _x _y _r _sides _previousX _previousY _angle _radius _nextX _nextY _point _extent _row _i)
  (declare (ignorable _cx _cy _dot _x _y _r _sides _previousX _previousY _angle _radius _nextX _nextY _point _extent _row _i))
    (block jreturn
        (if (or (<= (JR.lexicalField this 'f_width) 0) (<= (JR.lexicalField this 'f_height) 0))
            (progn
            (return-from jreturn)))
        (if (/= (length (JR.lexicalField this 'f_pixels)) (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))
            (progn
            (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height)))))))
            (progn
            (Arrays.jm_fill_2 (JR.lexicalField this 'f_pixels) 0)))
        (setf _cx (JR.idiv (JR.lexicalField this 'f_width) 2))
        (setf _cy (JR.idiv (JR.lexicalField this 'f_height) 2))
        (if (/= (JR.lexicalField this 'f_speed) 0.0d0)
            (progn
            (jm_line_5 this _cx _cy (JR.i32 (+ _cx (JR.i32 (* (JR.lexicalField this 'f_radiusX) (cos (JR.toRadians (JR.lexicalField this 'f_sweep))))))) (JR.i32 (+ _cy (JR.i32 (* (JR.lexicalField this 'f_radiusY) (sin (JR.toRadians (JR.lexicalField this 'f_sweep))))))) #x55bb99)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (JR.lexicalField this 'f_count)) do
                (block jcontinue
            (setf _dot (jm_get_1 (JR.lexicalField this 'f_dots) _i))
            (setf _x (JR.i32 (+ _cx (aref _dot 0))))
            (setf _y (JR.i32 (+ _cy (aref _dot 1))))
            (setf _r (aref _dot 3))
            (if (or (= (aref _dot 4) 0) (= (aref _dot 4) 4))
                (progn
                (progn
                    (setf _row (JR.i32 (- _r)))
                    (block jbreak (loop while (<= _row _r) do
                        (block jcontinue
                    (setf _extent (if (= (aref _dot 4) 4) _r (JR.i32 (sqrt (JR.i32 (- (JR.i32 (* _r _r)) (JR.i32 (* _row _row))))))))
                    (jm_line_5 this (JR.i32 (- _x _extent)) (JR.i32 (+ _y _row)) (JR.i32 (+ _x _extent)) (JR.i32 (+ _y _row)) (aref _dot 2)))
                        (setf _row (JR.i32 (+ _row 1)))))))
                (progn
                (setf _sides (if (= (aref _dot 4) 8) 4 (aref _dot 4)))
                (setf _previousX _x)
                (setf _previousY _y)
                (progn
                    (setf _point 0)
                    (block jbreak (loop while (<= _point _sides) do
                        (block jcontinue
                    (setf _angle (JR.toRadians (+ (coerce (aref _dot 5) 'double-float) (/ (* (coerce _point 'double-float) 360.0d0) (coerce _sides 'double-float)))))
                    (setf _radius (if (and (= _sides 10) (= (rem _point 2) 1)) (JR.idiv _r 2) _r))
                    (setf _nextX (JR.i32 (+ _x (JR.i32 (JR.round (* (coerce _radius 'double-float) (cos _angle)))))))
                    (setf _nextY (JR.i32 (+ _y (JR.i32 (JR.round (* (coerce _radius 'double-float) (sin _angle)))))))
                    (if (> _point 0)
                        (progn
                        (jm_line_5 this _previousX _previousY _nextX _nextY (aref _dot 2))))
                    (setf _previousX _nextX)
                    (setf _previousY _nextY))
                        (setf _point (JR.i32 (+ _point 1)))))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_width) _left _top (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) t))))


(JR.classPackage "GDMinimap" "org.allbinary.game.layer")

