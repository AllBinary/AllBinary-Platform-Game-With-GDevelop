;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Additive colored lights with a polar depth buffer for polygon shadows. 
(defclass GDLightMap (JObject)
  ((f_lights :initform nil)
   (f_obstacles :initform nil)
   (f_pixels :initform nil)
   (f_colors :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_ambient :initform 0)
   (f_ready :initform nil)))

(defclass GDLightMap_Light (JObject)
  ((f_layer :initform nil)
   (f_textured :initform nil)
   (f_radius :initform 0)
   (f_tint :initform nil)
   (f_ray :initform nil)
   (f_reach :initform nil)
   (f_dx :initform nil)
   (f_dy :initform nil)))

        
(defun GDLightMap_Light.jnew_6 (_layer _radius _red _green _blue _texture)
  (declare (ignorable _layer _radius _red _green _blue _texture))
  (let ((this (make-instance 'GDLightMap_Light)))
    (JR.rememberOuter this)
    (GDLightMap_Light.jinit_6 this _layer _radius _red _green _blue _texture)
    this))

(defun GDLightMap_Light.jinit_6 (this _layer _radius _red _green _blue _texture)
  (declare (ignorable this _layer _radius _red _green _blue _texture))
        
        
        
        
        
        (setf (slot-value this 'f_reach) (JR.tagArray "D" (JR.newArray 0.0d0 (GDLightMap.jstatic_RAYS))))
        (setf (slot-value this 'f_dx) (JR.tagArray "D" (JR.newArray 0.0d0 (GDLightMap.jstatic_RAYS))))
        (setf (slot-value this 'f_dy) (JR.tagArray "D" (JR.newArray 0.0d0 (GDLightMap.jstatic_RAYS))))
  (let (_side _width _height _source _image _i _index _distance _angle _pixel _strength _x _y)
  (declare (ignorable _side _width _height _source _image _i _index _distance _angle _pixel _strength _x _y))
    (block jreturn
            (setf (JR.lexicalField this 'f_layer) _layer)
            (setf (JR.lexicalField this 'f_textured) (not (= (length _texture) 0)))
            (setf (JR.lexicalField this 'f_radius) _radius)
            (setf _side (JR.i32 (* _radius 2)))
            (setf (JR.lexicalField this 'f_tint) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _side _side)))))
            (setf (JR.lexicalField this 'f_ray) (JR.tagArray "S" (JR.newArray 0 (JR.i32 (* _side _side)))))
            (setf _width 1)
            (setf _height 1)
            (setf _source (vector (JR.i32 (- 1))))
            (if (not (= (length _texture) 0))
                (progn
                (setf _image (GDWorldImage.jm_load_1 _texture))
                (setf _width (jm_getWidth_0 _image))
                (setf _height (jm_getHeight_0 _image))
                (setf _source (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
                (jm_getRGB_7 _image _source 0 _width 0 0 _width _height)))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (GDLightMap.jstatic_RAYS)) do
                    (block jcontinue
                (setf (aref (JR.lexicalField this 'f_dx) _i) (cos (* (coerce _i 'double-float) (GDLightMap.jstatic_ANGLE))))
                (setf (aref (JR.lexicalField this 'f_dy) _i) (sin (* (coerce _i 'double-float) (GDLightMap.jstatic_ANGLE)))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (progn
                (setf _y 0)
                (block jbreak (loop while (< _y _side) do
                    (block jcontinue
                (progn
                    (setf _x 0)
                    (block jbreak (loop while (< _x _side) do
                        (block jcontinue
                    (setf _index (JR.i32 (+ (JR.i32 (* _y _side)) _x)))
                    (setf _distance (JR.hypot (JR.i32 (- _x _radius)) (JR.i32 (- _y _radius))))
                    (if (>= _distance (coerce _radius 'double-float))
                        (progn
                        (return-from jcontinue)))
                    (setf _angle (atan (JR.i32 (- _y _radius)) (JR.i32 (- _x _radius))))
                    (setf (aref (JR.lexicalField this 'f_ray) _index) (JR.i16 (logand (JR.i32 (JR.round (/ _angle (GDLightMap.jstatic_ANGLE)))) (JR.i32 (- (GDLightMap.jstatic_RAYS) 1)))))
                    (setf _pixel (aref _source (JR.i32 (+ (JR.i32 (* (JR.idiv (JR.i32 (* _y _height)) _side) _width)) (JR.idiv (JR.i32 (* _x _width)) _side)))))
                    (setf _strength (/ (* (* (- 1.0d0 (/ _distance (coerce _radius 'double-float))) (coerce (JR.urshift _pixel 24) 'double-float)) (coerce (logand _pixel 255) 'double-float)) 65025.0d0))
                    (setf (aref (JR.lexicalField this 'f_tint) _index) (logior (logior (JR.i32 (ash (JR.i32 (* (coerce _red 'double-float) _strength)) (logand 16 31))) (JR.i32 (ash (JR.i32 (* (coerce _green 'double-float) _strength)) (logand 8 31)))) (JR.i32 (* (coerce _blue 'double-float) _strength)))))
                        (setf _x (JR.i32 (+ _x 1)))))))
                    (setf _y (JR.i32 (+ _y 1))))))))
  this)

        
(unless (fboundp 'jm_shadow_1) (defgeneric jm_shadow_1 (this p1)))
(defmethod jm_shadow_1 ((this GDLightMap_Light) _points)
  (declare (ignorable this _points))
  (let (_x _y _j _ax _ay _ex _ey _cross _determinant _distance _position _rayIndex _i)
  (declare (ignorable _x _y _j _ax _ay _ex _ey _cross _determinant _distance _position _rayIndex _i))
    (block jreturn
            (setf _x (jm_getXP_0 (JR.lexicalField this 'f_layer)))
            (setf _y (jm_getYP_0 (JR.lexicalField this 'f_layer)))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length _points)) do
                    (block jcontinue
                (setf _j (rem (JR.i32 (+ _i 2)) (length _points)))
                (setf _ax (- (aref _points _i) (coerce _x 'double-float)))
                (setf _ay (- (aref _points (JR.i32 (+ _i 1))) (coerce _y 'double-float)))
                (setf _ex (- (aref _points _j) (aref _points _i)))
                (setf _ey (- (aref _points (JR.i32 (+ _j 1))) (aref _points (JR.i32 (+ _i 1)))))
                (setf _cross (- (* _ax _ey) (* _ay _ex)))
                (progn
                    (setf _rayIndex 0)
                    (block jbreak (loop while (< _rayIndex (GDLightMap.jstatic_RAYS)) do
                        (block jcontinue
                    (setf _determinant (- (* (aref (JR.lexicalField this 'f_dx) _rayIndex) _ey) (* (aref (JR.lexicalField this 'f_dy) _rayIndex) _ex)))
                    (if (< (abs _determinant) 0.000001d0)
                        (progn
                        (return-from jcontinue)))
                    (setf _distance (/ _cross _determinant))
                    (if (or (< _distance 0.0d0) (>= (* _distance _distance) (aref (JR.lexicalField this 'f_reach) _rayIndex)))
                        (progn
                        (return-from jcontinue)))
                    (setf _position (/ (- (* _ax (aref (JR.lexicalField this 'f_dy) _rayIndex)) (* _ay (aref (JR.lexicalField this 'f_dx) _rayIndex))) _determinant))
                    (if (and (>= _position 0.0d0) (<= _position 1.0d0))
                        (progn
                        (setf (aref (JR.lexicalField this 'f_reach) _rayIndex) (* _distance _distance)))))
                        (setf _rayIndex (JR.i32 (+ _rayIndex 1)))))))
                    (setf _i (JR.i32 (+ _i 2)))))))))


(defclass GDLightMap_Obstacle (JObject)
  ((f_layer :initform nil)
   (f_vertices :initform nil)
   (f_world :initform nil)
   (f_width :initform 0.0d0)
   (f_height :initform 0.0d0)))

        
(defun GDLightMap_Obstacle.jnew_4 (_layer _width _height _vertices)
  (declare (ignorable _layer _width _height _vertices))
  (let ((this (make-instance 'GDLightMap_Obstacle)))
    (JR.rememberOuter this)
    (GDLightMap_Obstacle.jinit_4 this _layer _width _height _vertices)
    this))

(defun GDLightMap_Obstacle.jinit_4 (this _layer _width _height _vertices)
  (declare (ignorable this _layer _width _height _vertices))
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_layer) _layer)
            (setf (JR.lexicalField this 'f_width) _width)
            (setf (JR.lexicalField this 'f_height) _height)
            (setf (JR.lexicalField this 'f_vertices) _vertices)
            (setf (JR.lexicalField this 'f_world) (JR.tagArray "D" (JR.newArray 0.0d0 (length _vertices))))))
  this)

        
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this GDLightMap_Obstacle))
  (declare (ignorable this))
  (let (_angle _cos _sin _w _h _x _y _i)
  (declare (ignorable _angle _cos _sin _w _h _x _y _i))
    (block jreturn
            (setf _angle (JR.toRadians (jm_Angle_0 (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject))))
            (setf _cos (cos _angle))
            (setf _sin (sin _angle))
            (setf _w (slot-value (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject) 'f_width))
            (setf _h (slot-value (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject) 'f_height))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_vertices))) do
                    (block jcontinue
                (setf _x (JR.i32 (* (- (/ (aref (JR.lexicalField this 'f_vertices) _i) (JR.lexicalField this 'f_width)) 0.5d0) _w)))
                (setf _y (JR.i32 (* (- (/ (aref (JR.lexicalField this 'f_vertices) (JR.i32 (+ _i 1))) (JR.lexicalField this 'f_height)) 0.5d0) _h)))
                (setf (aref (JR.lexicalField this 'f_world) _i) (- (+ (+ (coerce (jm_getXP_0 (JR.lexicalField this 'f_layer)) 'double-float) (* (coerce _w 'double-float) 0.5d0)) (* _cos _x)) (* _sin _y)))
                (setf (aref (JR.lexicalField this 'f_world) (JR.i32 (+ _i 1))) (+ (+ (+ (coerce (jm_getYP_0 (JR.lexicalField this 'f_layer)) 'double-float) (* (coerce _h 'double-float) 0.5d0)) (* _sin _x)) (* _cos _y))))
                    (setf _i (JR.i32 (+ _i 2)))))))))


(defvar GDLightMap.jcell_NONE :jnone)
(defun GDLightMap.jstatic_NONE ()
  (when (eq GDLightMap.jcell_NONE :jnone) (setf GDLightMap.jcell_NONE (GDLightMap.jnew_0)))
  GDLightMap.jcell_NONE)
(defun (setf GDLightMap.jstatic_NONE) (value) (setf GDLightMap.jcell_NONE value))

(defvar GDLightMap.jcell_RAYS :jnone)
(defun GDLightMap.jstatic_RAYS ()
  (when (eq GDLightMap.jcell_RAYS :jnone) (setf GDLightMap.jcell_RAYS 1024))
  GDLightMap.jcell_RAYS)
(defun (setf GDLightMap.jstatic_RAYS) (value) (setf GDLightMap.jcell_RAYS value))

(defvar GDLightMap.jcell_ANGLE :jnone)
(defun GDLightMap.jstatic_ANGLE ()
  (when (eq GDLightMap.jcell_ANGLE :jnone) (setf GDLightMap.jcell_ANGLE (/ (* 2.0d0 (Math.jstatic_PI)) (coerce (GDLightMap.jstatic_RAYS) 'double-float))))
  GDLightMap.jcell_ANGLE)
(defun (setf GDLightMap.jstatic_ANGLE) (value) (setf GDLightMap.jcell_ANGLE value))

(defun GDLightMap.jnew_0 ()
  (let ((this (make-instance 'GDLightMap)))
    (GDLightMap.jinit_0 this)
    this))

(defun GDLightMap.jinit_0 (this)
    (setf (slot-value this 'f_lights) (ArrayList.jnew_0))
    (setf (slot-value this 'f_obstacles) (ArrayList.jnew_0))
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_colors) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDLightMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_ready) nil)
        (jm_clear_0 (JR.lexicalField this 'f_lights))
        (jm_clear_0 (JR.lexicalField this 'f_obstacles))
        (setf (JR.lexicalField this 'f_width) 0))))

    
(unless (fboundp 'jm_initialized_0) (defgeneric jm_initialized_0 (this)))
(defmethod jm_initialized_0 ((this GDLightMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (> (JR.lexicalField this 'f_width) 0)))))

    
(unless (fboundp 'jm_begin_5) (defgeneric jm_begin_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_begin_5 ((this GDLightMap) _width _height _red _green _blue)
  (declare (ignorable this _width _height _red _green _blue))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_ambient) (logior (logior (JR.i32 (ash _red (logand 16 31))) (JR.i32 (ash _green (logand 8 31)))) _blue))
        (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
        (setf (JR.lexicalField this 'f_colors) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height))))))))

    
(unless (fboundp 'jm_addLight_6) (defgeneric jm_addLight_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_addLight_6 ((this GDLightMap) _layers _radius _red _green _blue _texture)
  (declare (ignorable this _layers _radius _red _green _blue _texture))
  (let (_layer _i)
  (declare (ignorable _layer _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (jm_isEmpty_0 (JR.lexicalField this 'f_lights))
                (progn
                (setf (slot-value _layer 'f_lightMap) this)))
            (jm_add_1 (JR.lexicalField this 'f_lights) (let ((*JR.enclosingInstance* this)) (GDLightMap_Light.jnew_6 _layer _radius _red _green _blue _texture))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_addObstacle_4) (defgeneric jm_addObstacle_4 (this p1 p2 p3 p4)))
(defmethod jm_addObstacle_4 ((this GDLightMap) _layers _width _height _points)
  (declare (ignorable this _layers _width _height _points))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_obstacles) (let ((*JR.enclosingInstance* this)) (GDLightMap_Obstacle.jnew_4 (jm_get_1 _layers _i) _width _height _points))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_finish_0) (defgeneric jm_finish_0 (this)))
(defmethod jm_finish_0 ((this GDLightMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_ready) t))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this GDLightMap) _graphics)
  (declare (ignorable this _graphics))
  (let (_obstacle _radius _cx _cy _angle _cos _sin _right _bottom _left _dy _index _sample _dx _rgb _u _v _old _x _y _light _pixel _color)
  (declare (ignorable _obstacle _radius _cx _cy _angle _cos _sin _right _bottom _left _dy _index _sample _dx _rgb _u _v _old _x _y _light _pixel _color))
    (block jreturn
        (if (or (or (not (JR.lexicalField this 'f_ready)) (eq (JR.lexicalField this 'f_width) 0)) (not (jm_readFrame_4 (GDCameraProjection.jm_getInstance_0) _graphics (JR.lexicalField this 'f_pixels) (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))
            (progn
            (return-from jreturn)))
        (Arrays.jm_fill_2 (JR.lexicalField this 'f_colors) (JR.lexicalField this 'f_ambient))
        (let* ((jitems (JR.lexicalField this 'f_obstacles)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_obstacle (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_update_0 _obstacle))))))
        (let* ((jitems (JR.lexicalField this 'f_lights)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_light (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (or (not (jm_isVisible_0 (slot-value _light 'f_layer))) (not (slot-value (slot-value _light 'f_layer) 'f_sceneLayerVisible)))
                (progn
                (return-from jcontinue)))
            (setf _radius (slot-value _light 'f_radius))
            (Arrays.jm_fill_2 (slot-value _light 'f_reach) (JR.i32 (* _radius _radius)))
            (let* ((jitems (JR.lexicalField this 'f_obstacles)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_obstacle (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (jm_isVisible_0 (slot-value _obstacle 'f_layer)) (slot-value (slot-value _obstacle 'f_layer) 'f_sceneLayerVisible))
                    (progn
                    (jm_shadow_1 _light (slot-value _obstacle 'f_world)))))))))
            (setf _cx (jm_getXP_0 (slot-value _light 'f_layer)))
            (setf _cy (jm_getYP_0 (slot-value _light 'f_layer)))
            (setf _angle (if (slot-value _light 'f_textured) (jm_Angle_0 (slot-value (slot-value _light 'f_layer) 'f_gdObject)) 0))
            (setf _cos (cos (JR.toRadians _angle)))
            (setf _sin (sin (JR.toRadians _angle)))
            (setf _right (min (JR.i32 (+ _cx _radius)) (JR.lexicalField this 'f_width)))
            (setf _bottom (min (JR.i32 (+ _cy _radius)) (JR.lexicalField this 'f_height)))
            (setf _left (max 0 (JR.i32 (- _cx _radius))))
            (progn
                (setf _y (max 0 (JR.i32 (- _cy _radius))))
                (block jbreak (loop while (< _y _bottom) do
                    (block jcontinue
                (setf _dy (JR.i32 (- _y _cy)))
                (setf _index (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_width))) _left)))
                (setf _sample (JR.i32 (+ (JR.i32 (- (JR.i32 (+ (JR.i32 (* (JR.i32 (* (JR.i32 (+ _dy _radius)) _radius)) 2)) _left)) _cx)) _radius)))
                (progn
                    (setf _x _left)
                    (block jbreak (loop while (< _x _right) do
                        (block jcontinue
                    (setf _dx (JR.i32 (- _x _cx)))
                    (setf _rgb 0)
                    (if (= _angle 0)
                        (progn
                        (setf _rgb (aref (slot-value _light 'f_tint) _sample)))
                        (progn
                        (setf _u (JR.i32 (+ _radius (JR.i32 (JR.round (+ (* (coerce _dx 'double-float) _cos) (* (coerce _dy 'double-float) _sin)))))))
                        (setf _v (JR.i32 (+ _radius (JR.i32 (JR.round (- (* (coerce _dy 'double-float) _cos) (* (coerce _dx 'double-float) _sin)))))))
                        (if (or (or (or (< _u 0) (< _v 0)) (>= _u (JR.i32 (* _radius 2)))) (>= _v (JR.i32 (* _radius 2))))
                            (progn
                            (return-from jcontinue)))
                        (setf _rgb (aref (slot-value _light 'f_tint) (JR.i32 (+ (JR.i32 (* (JR.i32 (* _v _radius)) 2)) _u))))))
                    (if (or (= _rgb 0) (> (JR.i32 (+ (JR.i32 (* _dx _dx)) (JR.i32 (* _dy _dy)))) (aref (slot-value _light 'f_reach) (aref (slot-value _light 'f_ray) _sample))))
                        (progn
                        (return-from jcontinue)))
                    (setf _old (aref (JR.lexicalField this 'f_colors) _index))
                    (setf (aref (JR.lexicalField this 'f_colors) _index) (logior (logior (JR.i32 (ash (min 255 (JR.i32 (+ (ash _old (- (logand 16 31))) (ash _rgb (- (logand 16 31)))))) (logand 16 31))) (JR.i32 (ash (min 255 (JR.i32 (+ (logand (ash _old (- (logand 8 31))) 255) (logand (ash _rgb (- (logand 8 31))) 255)))) (logand 8 31)))) (min 255 (JR.i32 (+ (logand _old 255) (logand _rgb 255)))))))
                        (setf _x (JR.i32 (+ _x 1)))
                        (setf _index (JR.i32 (+ _index 1)))
                        (setf _sample (JR.i32 (+ _sample 1)))))))
                    (setf _y (JR.i32 (+ _y 1)))))))))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (length (JR.lexicalField this 'f_pixels))) do
                (block jcontinue
            (setf _pixel (aref (JR.lexicalField this 'f_pixels) _index))
            (setf _color (aref (JR.lexicalField this 'f_colors) _index))
            (setf (aref (JR.lexicalField this 'f_pixels) _index) (logior (logior (logior (JR.i32 #xff000000) (JR.i32 (ash (JR.idiv (JR.i32 (* (logand (ash _pixel (- (logand 16 31))) 255) (ash _color (- (logand 16 31))))) 255) (logand 16 31)))) (JR.i32 (ash (JR.idiv (JR.i32 (* (logand (ash _pixel (- (logand 8 31))) 255) (logand (ash _color (- (logand 8 31))) 255))) 255) (logand 8 31)))) (JR.idiv (JR.i32 (* (logand _pixel 255) (logand _color 255))) 255))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) nil))))


(JR.classPackage "GDLightMap" "org.allbinary.game.layer")

