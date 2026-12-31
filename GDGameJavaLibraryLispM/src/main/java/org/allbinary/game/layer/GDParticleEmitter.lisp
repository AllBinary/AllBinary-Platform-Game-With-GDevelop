;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Software particles in scene coordinates. Active particles occupy the start of the array. 
(defclass GDParticleEmitter (JObject)
  ((f_particles :initform nil)
   (f_random :initform nil)
   (f_count :initform 0)
   (f_remaining :initform 0)
   (f_credit :initform 0.0d0)
   (f_flow :initform 0.0d0)
   (f_autoDestroy :initform nil)
   (f_radius :initform 0.0d0)
   (f_angle :initform 0.0d0)
   (f_arc :initform 0.0d0)
   (f_force :initform 0.0d0)
   (f_forceRange :initform 0.0d0)
   (f_lifetime :initform 0.0d0)
   (f_lifeRange :initform 0.0d0)
   (f_gravityX :initform 0.0d0)
   (f_gravityY :initform 0.0d0)
   (f_start :initform nil)
   (f_end :initform nil)
   (f_additive :initform nil)
   (f_line :initform nil)
   (f_width :initform 0.0d0)
   (f_height :initform 0.0d0)
   (f_initialSize :initform 0.0d0)
   (f_sizeChange :initform 0.0d0)
   (f_texture :initform nil)
   (f_textureWidth :initform 0)
   (f_textureHeight :initform 0)
   (f_pixels :initform nil)
   (f_disk :initform nil)
   (f_minSpin :initform 0.0d0)
   (f_spinRange :initform 0.0d0)))

(defclass GDParticleEmitter_Particle (JObject)
  ((f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_vx :initform 0.0d0)
   (f_vy :initform 0.0d0)
   (f_age :initform 0.0d0)
   (f_life :initform 0.0d0)
   (f_spin :initform 0.0d0)
   (f_bearing :initform 0.0d0)))

(defun GDParticleEmitter_Particle.jnew_0 ()
  (let ((this (make-instance 'GDParticleEmitter_Particle)))
    (JR.rememberOuter this)
    (GDParticleEmitter_Particle.jinit_0 this)
    this))

(defun GDParticleEmitter_Particle.jinit_0 (this)
        
        
        
        
        
        
        
        
  this)


    
(defun GDParticleEmitter.jnew_22 (_capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource)
  (declare (ignorable _capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource))
  (let ((this (make-instance 'GDParticleEmitter)))
    (GDParticleEmitter.jinit_22 this _capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource)
    this))

(defun GDParticleEmitter.jinit_22 (this _capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource)
  (declare (ignorable this _capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource))
    
    (setf (slot-value this 'f_random) (Random.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_texture) (vector (JR.i32 (- 1))))
    (setf (slot-value this 'f_textureWidth) 1)
    (setf (slot-value this 'f_textureHeight) 1)
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
  (let (_image)
  (declare (ignorable _image))
    (block jreturn
        (setf (JR.lexicalField this 'f_particles) (JR.newArray nil (max 1 _capacity)))
        (setf (JR.lexicalField this 'f_flow) _flow)
        (setf (JR.lexicalField this 'f_autoDestroy) _autoDestroy)
        (setf (JR.lexicalField this 'f_radius) _radius)
        (setf (JR.lexicalField this 'f_angle) _fromAngle)
        (setf (JR.lexicalField this 'f_arc) (- _toAngle _fromAngle))
        (setf (JR.lexicalField this 'f_force) _minForce)
        (setf (JR.lexicalField this 'f_forceRange) (- _maxForce _minForce))
        (setf (JR.lexicalField this 'f_lifetime) _minLife)
        (setf (JR.lexicalField this 'f_lifeRange) (- _maxLife _minLife))
        (setf (JR.lexicalField this 'f_gravityX) _gravityX)
        (setf (JR.lexicalField this 'f_gravityY) _gravityY)
        (setf (JR.lexicalField this 'f_start) _start)
        (setf (JR.lexicalField this 'f_end) _end)
        (setf (JR.lexicalField this 'f_additive) _additive)
        (setf (JR.lexicalField this 'f_line) _line)
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_initialSize) (* _initialSize 0.01d0))
        (setf (JR.lexicalField this 'f_sizeChange) (* (- _finalSize _initialSize) 0.01d0))
        (if (and (not _line) (not (= (length _resource) 0)))
            (progn
            (setf _image (GDWorldImage.jm_load_1 _resource))
            (setf (JR.lexicalField this 'f_textureWidth) (jm_getWidth_0 _image))
            (setf (JR.lexicalField this 'f_textureHeight) (jm_getHeight_0 _image))
            (setf (JR.lexicalField this 'f_texture) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_textureWidth) (JR.lexicalField this 'f_textureHeight))))))
            (jm_getRGB_7 _image (JR.lexicalField this 'f_texture) 0 (JR.lexicalField this 'f_textureWidth) 0 0 (JR.lexicalField this 'f_textureWidth) (JR.lexicalField this 'f_textureHeight))))
        (setf (JR.lexicalField this 'f_remaining) _tank)))
  this)

    
(unless (fboundp 'jm_configureRendering_3) (defgeneric jm_configureRendering_3 (this p1 p2 p3)))
(defmethod jm_configureRendering_3 ((this GDParticleEmitter) _disk _minSpin _maxSpin)
  (declare (ignorable this _disk _minSpin _maxSpin))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_disk) _disk)
        (setf (JR.lexicalField this 'f_minSpin) (JR.toRadians _minSpin))
        (setf (JR.lexicalField this 'f_spinRange) (JR.toRadians (- _maxSpin _minSpin))))))

    
(unless (fboundp 'jm_size_0) (defgeneric jm_size_0 (this)))
(defmethod jm_size_0 ((this GDParticleEmitter))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_count)))))

    
(unless (fboundp 'jm_emit_0) (defgeneric jm_emit_0 (this)))
(defmethod jm_emit_0 ((this GDParticleEmitter))
  (declare (ignorable this))
  (let (_particle _direction _speed _distance _bearing)
  (declare (ignorable _particle _direction _speed _distance _bearing))
    (block jreturn
        (if (null (aref (JR.lexicalField this 'f_particles) (JR.lexicalField this 'f_count)))
            (progn
            (setf (aref (JR.lexicalField this 'f_particles) (JR.lexicalField this 'f_count)) (let ((*JR.enclosingInstance* this)) (GDParticleEmitter_Particle.jnew_0)))))
        (setf _particle (aref (JR.lexicalField this 'f_particles) (prog1 (JR.lexicalField this 'f_count) (setf (JR.lexicalField this 'f_count) (JR.i32 (+ (JR.lexicalField this 'f_count) 1))))))
        (setf _direction (JR.toRadians (+ (JR.lexicalField this 'f_angle) (* (JR.lexicalField this 'f_arc) (jm_nextDouble_0 (JR.lexicalField this 'f_random))))))
        (setf _speed (+ (JR.lexicalField this 'f_force) (* (JR.lexicalField this 'f_forceRange) (jm_nextDouble_0 (JR.lexicalField this 'f_random)))))
        (setf _distance (* (JR.lexicalField this 'f_radius) (sqrt (jm_nextDouble_0 (JR.lexicalField this 'f_random)))))
        (setf _bearing (* (* (jm_nextDouble_0 (JR.lexicalField this 'f_random)) 2.0d0) (Math.jstatic_PI)))
        (setf (slot-value _particle 'f_x) (* _distance (cos _bearing)))
        (setf (slot-value _particle 'f_y) (* _distance (sin _bearing)))
        (setf (slot-value _particle 'f_vx) (* _speed (cos _direction)))
        (setf (slot-value _particle 'f_vy) (* _speed (sin _direction)))
        (setf (slot-value _particle 'f_age) 0)
        (setf (slot-value _particle 'f_spin) (+ (JR.lexicalField this 'f_minSpin) (* (JR.lexicalField this 'f_spinRange) (jm_nextDouble_0 (JR.lexicalField this 'f_random)))))
        (setf (slot-value _particle 'f_bearing) _direction)
        (setf (slot-value _particle 'f_life) (max 0.001d0 (+ (JR.lexicalField this 'f_lifetime) (* (JR.lexicalField this 'f_lifeRange) (jm_nextDouble_0 (JR.lexicalField this 'f_random))))))
        (if (> (JR.lexicalField this 'f_remaining) 0)
            (progn
            (setf (JR.lexicalField this 'f_remaining) (JR.i32 (- (JR.lexicalField this 'f_remaining) 1))))))))

    
(unless (fboundp 'jm_step_1) (defgeneric jm_step_1 (this p1)))
(defmethod jm_step_1 ((this GDParticleEmitter) _elapsed)
  (declare (ignorable this _elapsed))
  (let (_seconds _particle _i _requested)
  (declare (ignorable _seconds _particle _i _requested))
    (block jreturn
        (setf _seconds (* (coerce _elapsed 'double-float) 0.001d0))
        (progn
            (setf _i (JR.i32 (- (JR.lexicalField this 'f_count) 1)))
            (block jbreak (loop while (>= _i 0) do
                (block jcontinue
            (setf _particle (aref (JR.lexicalField this 'f_particles) _i))
            (setf (slot-value _particle 'f_age) (JR.i32 (+ (slot-value _particle 'f_age) _seconds)))
            (if (>= (slot-value _particle 'f_age) (slot-value _particle 'f_life))
                (progn
                (setf (aref (JR.lexicalField this 'f_particles) _i) (aref (JR.lexicalField this 'f_particles) (setf (JR.lexicalField this 'f_count) (JR.i32 (- (JR.lexicalField this 'f_count) 1)))))
                (setf (aref (JR.lexicalField this 'f_particles) (JR.lexicalField this 'f_count)) _particle)
                (return-from jcontinue)))
            (setf (slot-value _particle 'f_x) (JR.i32 (+ (slot-value _particle 'f_x) (* (+ (slot-value _particle 'f_vx) (* (* (JR.lexicalField this 'f_gravityX) _seconds) 0.5d0)) _seconds))))
            (setf (slot-value _particle 'f_y) (JR.i32 (+ (slot-value _particle 'f_y) (* (+ (slot-value _particle 'f_vy) (* (* (JR.lexicalField this 'f_gravityY) _seconds) 0.5d0)) _seconds))))
            (setf (slot-value _particle 'f_vx) (JR.i32 (+ (slot-value _particle 'f_vx) (* (JR.lexicalField this 'f_gravityX) _seconds))))
            (setf (slot-value _particle 'f_vy) (JR.i32 (+ (slot-value _particle 'f_vy) (* (JR.lexicalField this 'f_gravityY) _seconds)))))
                (setf _i (JR.i32 (- _i 1))))))
        (setf (JR.lexicalField this 'f_credit) (+ (JR.lexicalField this 'f_credit) (if (< (JR.lexicalField this 'f_flow) 0.0d0) (length (JR.lexicalField this 'f_particles)) (* (JR.lexicalField this 'f_flow) _seconds))))
        (setf _requested (JR.i32 (JR.lexicalField this 'f_credit)))
        (setf (JR.lexicalField this 'f_credit) (- (JR.lexicalField this 'f_credit) (coerce _requested 'double-float)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (and (and (< _i _requested) (/= (JR.lexicalField this 'f_remaining) 0)) (< (JR.lexicalField this 'f_count) (length (JR.lexicalField this 'f_particles)))) do
                (block jcontinue
            (jm_emit_0 this))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn (and (and (JR.lexicalField this 'f_autoDestroy) (= (JR.lexicalField this 'f_remaining) 0)) (= (JR.lexicalField this 'f_count) 0))))))

    
(unless (fboundp 'jm_channel_2) (defgeneric jm_channel_2 (this p1 p2)))
(defmethod jm_channel_2 ((this GDParticleEmitter) _index _t)
  (declare (ignorable this _index _t))
  (let ()
    (block jreturn
        (return-from jreturn (max 0 (min 255 (JR.i32 (+ (coerce (aref (JR.lexicalField this 'f_start) _index) 'double-float) (* (coerce (JR.i32 (- (aref (JR.lexicalField this 'f_end) _index) (aref (JR.lexicalField this 'f_start) _index))) 'double-float) _t)))))))))

    
(unless (fboundp 'jm_blend_5) (defgeneric jm_blend_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_blend_5 ((this GDParticleEmitter) _index _alpha _red _green _blue)
  (declare (ignorable this _index _alpha _red _green _blue))
  (let (_previous _weight _a _r _g _b)
  (declare (ignorable _previous _weight _a _r _g _b))
    (block jreturn
        (if (= _alpha 0)
            (progn
            (return-from jreturn)))
        (setf _previous (aref (JR.lexicalField this 'f_pixels) _index))
        (setf _weight (if (JR.lexicalField this 'f_additive) 255 (JR.i32 (- 255 _alpha))))
        (setf _a (min 255 (JR.i32 (+ _alpha (JR.idiv (JR.i32 (* (JR.urshift _previous 24) _weight)) 255)))))
        (setf _r (min 255 (JR.idiv (JR.i32 (+ (JR.i32 (* _red _alpha)) (JR.i32 (* (logand (JR.urshift _previous 16) 255) _weight)))) 255)))
        (setf _g (min 255 (JR.idiv (JR.i32 (+ (JR.i32 (* _green _alpha)) (JR.i32 (* (logand (JR.urshift _previous 8) 255) _weight)))) 255)))
        (setf _b (min 255 (JR.idiv (JR.i32 (+ (JR.i32 (* _blue _alpha)) (JR.i32 (* (logand _previous 255) _weight)))) 255)))
        (setf (aref (JR.lexicalField this 'f_pixels) _index) (logior (logior (logior (JR.i32 (ash _a (logand 24 31))) (JR.i32 (ash _r (logand 16 31)))) (JR.i32 (ash _g (logand 8 31)))) _b)))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDParticleEmitter) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_left _top _right _bottom _pad _p _i _stride _rows _length _t _alpha _red _green _blue _scale _w _h _cx _cy _ox _oy _sy _sample _px _py _cos _sin _radius _dx _dy _sx _direction _k _j _extent _pixel)
  (declare (ignorable _left _top _right _bottom _pad _p _i _stride _rows _length _t _alpha _red _green _blue _scale _w _h _cx _cy _ox _oy _sy _sample _px _py _cos _sin _radius _dx _dy _sx _direction _k _j _extent _pixel))
    (block jreturn
        (if (= (JR.lexicalField this 'f_count) 0)
            (progn
            (return-from jreturn)))
        (setf _left (Integer.jstatic_MAX_VALUE))
        (setf _top (Integer.jstatic_MAX_VALUE))
        (setf _right (Integer.jstatic_MIN_VALUE))
        (setf _bottom (Integer.jstatic_MIN_VALUE))
        (setf _pad (JR.i32 (+ 2 (JR.i32 (fceiling (* (+ (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height)) (max (JR.lexicalField this 'f_initialSize) (+ (JR.lexicalField this 'f_initialSize) (JR.lexicalField this 'f_sizeChange)))))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (JR.lexicalField this 'f_count)) do
                (block jcontinue
            (setf _p (aref (JR.lexicalField this 'f_particles) _i))
            (setf _left (min _left (JR.i32 (- (JR.i32 (slot-value _p 'f_x)) _pad))))
            (setf _right (max _right (JR.i32 (+ (JR.i32 (slot-value _p 'f_x)) _pad))))
            (setf _top (min _top (JR.i32 (- (JR.i32 (slot-value _p 'f_y)) _pad))))
            (setf _bottom (max _bottom (JR.i32 (+ (JR.i32 (slot-value _p 'f_y)) _pad)))))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf _left (max _left (JR.i32 (- (jm_getClipX_0 _graphics) _x))))
        (setf _top (max _top (JR.i32 (- (jm_getClipY_0 _graphics) _y))))
        (setf _right (min _right (JR.i32 (- (JR.i32 (+ (jm_getClipX_0 _graphics) (jm_getClipWidth_0 _graphics))) _x))))
        (setf _bottom (min _bottom (JR.i32 (- (JR.i32 (+ (jm_getClipY_0 _graphics) (jm_getClipHeight_0 _graphics))) _y))))
        (setf _stride (JR.i32 (- _right _left)))
        (setf _rows (JR.i32 (- _bottom _top)))
        (if (or (<= _stride 0) (<= _rows 0))
            (progn
            (return-from jreturn)))
        (setf _length (JR.i32 (* _stride _rows)))
        (if (< (length (JR.lexicalField this 'f_pixels)) _length)
            (progn
            (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (+ _length (JR.idiv _length 4))))))))
        (Arrays.jm_fill_4 (JR.lexicalField this 'f_pixels) 0 _length 0)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (JR.lexicalField this 'f_count)) do
                (block jcontinue
            (setf _p (aref (JR.lexicalField this 'f_particles) _i))
            (setf _t (JR.idiv (slot-value _p 'f_age) (slot-value _p 'f_life)))
            (setf _alpha (jm_channel_2 this 3 _t))
            (setf _red (jm_channel_2 this 0 _t))
            (setf _green (jm_channel_2 this 1 _t))
            (setf _blue (jm_channel_2 this 2 _t))
            (setf _scale (+ (JR.lexicalField this 'f_initialSize) (* _t (JR.lexicalField this 'f_sizeChange))))
            (setf _w (max 1 (JR.i32 (JR.round (* (JR.lexicalField this 'f_width) _scale)))))
            (setf _h (max 1 (JR.i32 (JR.round (* (JR.lexicalField this 'f_height) _scale)))))
            (setf _cx (JR.i32 (- (JR.i32 (JR.round (slot-value _p 'f_x))) _left)))
            (setf _cy (JR.i32 (- (JR.i32 (JR.round (slot-value _p 'f_y))) _top)))
            (if (JR.lexicalField this 'f_disk)
                (progn
                (progn
                    (setf _dy (max (JR.i32 (- _w)) (JR.i32 (- _cy))))
                    (block jbreak (loop while (<= _dy (min _w (JR.i32 (- (JR.i32 (- _rows 1)) _cy)))) do
                        (block jcontinue
                    (setf _extent (JR.i32 (sqrt (- (* (coerce _w 'double-float) (coerce _w 'double-float)) (* _dy _dy)))))
                    (progn
                        (setf _dx (max (JR.i32 (- _extent)) (JR.i32 (- _cx))))
                        (block jbreak (loop while (<= _dx (min _extent (JR.i32 (- (JR.i32 (- _stride 1)) _cx)))) do
                            (block jcontinue
                        (jm_blend_5 this (+ (+ (* (+ (coerce _cy 'double-float) _dy) (coerce _stride 'double-float)) (coerce _cx 'double-float)) _dx) _alpha _red _green _blue))
                            (setf _dx (+ _dx 1))))))
                        (setf _dy (+ _dy 1))))))
                (if (JR.lexicalField this 'f_line)
                (progn
                (setf _direction (if (and (eq (slot-value _p 'f_spin) 0) (or (not (eq (slot-value _p 'f_vx) 0)) (not (eq (slot-value _p 'f_vy) 0)))) (atan (slot-value _p 'f_vy) (slot-value _p 'f_vx)) (JR.i32 (+ (slot-value _p 'f_bearing) (JR.i32 (* (slot-value _p 'f_age) (slot-value _p 'f_spin)))))))
                (setf _cos (cos _direction))
                (setf _sin (sin _direction))
                (progn
                    (setf _j (JR.idiv (JR.i32 (- _w)) 2))
                    (block jbreak (loop while (< _j (JR.i32 (- _w (JR.idiv _w 2)))) do
                        (block jcontinue
                    (progn
                        (setf _k (JR.idiv (JR.i32 (- _h)) 2))
                        (block jbreak (loop while (< _k (JR.i32 (- _h (JR.idiv _h 2)))) do
                            (block jcontinue
                        (setf _px (JR.i32 (+ _cx (JR.i32 (JR.round (- (* _cos (coerce _j 'double-float)) (* _sin (coerce _k 'double-float))))))))
                        (setf _py (JR.i32 (+ _cy (JR.i32 (JR.round (+ (* _sin (coerce _j 'double-float)) (* _cos (coerce _k 'double-float))))))))
                        (if (and (and (and (>= _px 0) (>= _py 0)) (< _px _stride)) (< _py _rows))
                            (progn
                            (jm_blend_5 this (JR.i32 (+ (JR.i32 (* _py _stride)) _px)) _alpha _red _green _blue))))
                            (setf _k (JR.i32 (+ _k 1)))))))
                        (setf _j (JR.i32 (+ _j 1)))))))
                (if (not (eq (slot-value _p 'f_spin) 0))
                (progn
                (setf _cos (cos (JR.i32 (* (slot-value _p 'f_age) (slot-value _p 'f_spin)))))
                (setf _sin (sin (JR.i32 (* (slot-value _p 'f_age) (slot-value _p 'f_spin)))))
                (setf _radius (JR.i32 (fceiling (/ (JR.hypot _w _h) 2.0d0))))
                (progn
                    (setf _py (max 0 (JR.i32 (- _cy _radius))))
                    (block jbreak (loop while (< _py (min _rows (JR.i32 (+ _cy _radius)))) do
                        (block jcontinue
                    (progn
                        (setf _px (max 0 (JR.i32 (- _cx _radius))))
                        (block jbreak (loop while (< _px (min _stride (JR.i32 (+ _cx _radius)))) do
                            (block jcontinue
                        (setf _dx (+ (coerce (JR.i32 (- _px _cx)) 'double-float) 0.5d0))
                        (setf _dy (+ (coerce (JR.i32 (- _py _cy)) 'double-float) 0.5d0))
                        (setf _sx (JR.i32 (ffloor (* (+ 0.5d0 (/ (+ (* _dx _cos) (* _dy _sin)) (coerce _w 'double-float))) (coerce (JR.lexicalField this 'f_textureWidth) 'double-float)))))
                        (setf _sy (JR.i32 (ffloor (* (+ 0.5d0 (/ (- (* _dy _cos) (* _dx _sin)) (coerce _h 'double-float))) (coerce (JR.lexicalField this 'f_textureHeight) 'double-float)))))
                        (if (or (or (or (< _sx 0) (< _sy 0)) (>= _sx (JR.lexicalField this 'f_textureWidth))) (>= _sy (JR.lexicalField this 'f_textureHeight)))
                            (progn
                            (return-from jcontinue)))
                        (setf _sample (aref (JR.lexicalField this 'f_texture) (JR.i32 (+ (JR.i32 (* _sy (JR.lexicalField this 'f_textureWidth))) _sx))))
                        (jm_blend_5 this (JR.i32 (+ (JR.i32 (* _py _stride)) _px)) (JR.idiv (JR.i32 (* _alpha (JR.urshift _sample 24))) 255) (JR.idiv (JR.i32 (* _red (logand (JR.urshift _sample 16) 255))) 255) (JR.idiv (JR.i32 (* _green (logand (JR.urshift _sample 8) 255))) 255) (JR.idiv (JR.i32 (* _blue (logand _sample 255))) 255)))
                            (setf _px (JR.i32 (+ _px 1)))))))
                        (setf _py (JR.i32 (+ _py 1)))))))
                (progn
                (setf _ox (JR.i32 (- _cx (JR.idiv _w 2))))
                (setf _oy (JR.i32 (- _cy (JR.idiv _h 2))))
                (progn
                    (setf _py (max 0 _oy))
                    (block jbreak (loop while (< _py (min _rows (JR.i32 (+ _oy _h)))) do
                        (block jcontinue
                    (setf _sy (JR.idiv (JR.i32 (* (JR.i32 (- _py _oy)) (JR.lexicalField this 'f_textureHeight))) _h))
                    (progn
                        (setf _px (max 0 _ox))
                        (block jbreak (loop while (< _px (min _stride (JR.i32 (+ _ox _w)))) do
                            (block jcontinue
                        (setf _sample (aref (JR.lexicalField this 'f_texture) (JR.i32 (+ (JR.i32 (* _sy (JR.lexicalField this 'f_textureWidth))) (JR.idiv (JR.i32 (* (JR.i32 (- _px _ox)) (JR.lexicalField this 'f_textureWidth))) _w)))))
                        (jm_blend_5 this (JR.i32 (+ (JR.i32 (* _py _stride)) _px)) (JR.idiv (JR.i32 (* _alpha (JR.urshift _sample 24))) 255) (JR.idiv (JR.i32 (* _red (logand (JR.urshift _sample 16) 255))) 255) (JR.idiv (JR.i32 (* _green (logand (JR.urshift _sample 8) 255))) 255) (JR.idiv (JR.i32 (* _blue (logand _sample 255))) 255)))
                            (setf _px (JR.i32 (+ _px 1)))))))
                        (setf _py (JR.i32 (+ _py 1)))))))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _length) do
                (block jcontinue
            (setf _pixel (aref (JR.lexicalField this 'f_pixels) _i))
            (setf _alpha (JR.urshift _pixel 24))
            (if (and (> _alpha 0) (< _alpha 255))
                (progn
                (setf (aref (JR.lexicalField this 'f_pixels) _i) (logior (logior (logior (JR.i32 (ash _alpha (logand 24 31))) (JR.i32 (ash (JR.idiv (JR.i32 (* (logand (JR.urshift _pixel 16) 255) 255)) _alpha) (logand 16 31)))) (JR.i32 (ash (JR.idiv (JR.i32 (* (logand (JR.urshift _pixel 8) 255) 255)) _alpha) (logand 8 31)))) (JR.idiv (JR.i32 (* (logand _pixel 255) 255)) _alpha))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 _stride (JR.i32 (+ _x _left)) (JR.i32 (+ _y _top)) _stride _rows t))))


(JR.classPackage "GDParticleEmitter" "org.allbinary.game.layer")

