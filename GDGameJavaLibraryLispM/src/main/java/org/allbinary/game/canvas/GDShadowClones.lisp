;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Per-emitter history in update frames, independent of render frequency. 
(defclass GDShadowClones (JObject)
  ((f_owner :initform nil)
   (f_clones :initform nil)
   (f_history :initform nil)
   (f_head :initform 0)))

(defclass GDShadowClones_Pose (JObject)
  ((f_x :initform 0)
   (f_y :initform 0)
   (f_angle :initform 0)
   (f_scaleX :initform 0.0f0)
   (f_scaleY :initform 0.0f0)
   (f_animation :initform 0)
   (f_frame :initform 0)))

(defun GDShadowClones_Pose.jnew_0 ()
  (let ((this (make-instance 'GDShadowClones_Pose)))
    (JR.rememberOuter this)
    (GDShadowClones_Pose.jinit_0 this)
    this))

(defun GDShadowClones_Pose.jinit_0 (this)
        
        
        
        
        
        
        
  this)

        
(unless (fboundp 'jm_read_1) (defgeneric jm_read_1 (this p1)))
(defmethod jm_read_1 ((this GDShadowClones_Pose) _owner)
  (declare (ignorable this _owner))
  (let (_anyType)
  (declare (ignorable _anyType))
    (block jreturn
            (setf _anyType (slot-value _owner 'f_gdObject))
            (setf (JR.lexicalField this 'f_x) (jm_X_0 _anyType))
            (setf (JR.lexicalField this 'f_y) (jm_Y_0 _anyType))
            (setf (JR.lexicalField this 'f_angle) (jm_Angle_0 _anyType))
            (setf (JR.lexicalField this 'f_scaleX) (slot-value _anyType 'f_scaleX))
            (setf (JR.lexicalField this 'f_scaleY) (slot-value _anyType 'f_scaleY))
            (setf (JR.lexicalField this 'f_animation) (slot-value _anyType 'f_animation))
            (setf (JR.lexicalField this 'f_frame) (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _owner))))))


    
(defun GDShadowClones.jnew_1 (_owner)
  (declare (ignorable _owner))
  (let ((this (make-instance 'GDShadowClones)))
    (GDShadowClones.jinit_1 this _owner)
    this))

(defun GDShadowClones.jinit_1 (this _owner)
  (declare (ignorable this _owner))
    
    (setf (slot-value this 'f_clones) (ArrayList.jnew_0))
    (setf (slot-value this 'f_history) (ArrayList.jnew_0))
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_owner) _owner)))
  this)

    
(unless (fboundp 'jm_trim_1) (defgeneric jm_trim_1 (this p1)))
(defmethod jm_trim_1 ((this GDShadowClones) _count)
  (declare (ignorable this _count))
  (let (_clone)
  (declare (ignorable _clone))
    (block jreturn
        (block jbreak (loop while (> (jm_size_0 (JR.lexicalField this 'f_clones)) _count) do
                (block jcontinue
            (setf _clone (jm_remove_1 (JR.lexicalField this 'f_clones) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_clones)) 1))))
            (jm_remove_1 (slot-value (JR.lexicalField this 'f_owner) 'f_linkedGDGameLayerList) _clone)
            (jm_remove_1 (slot-value _clone 'f_linkedGDGameLayerList) (JR.lexicalField this 'f_owner))
            (if (not (jm_isDestroyed_0 _clone))
                (progn
                (jm_setDestroyed_1 _clone t)))))))))

    
(unless (fboundp 'jm_expired_0) (defgeneric jm_expired_0 (this)))
(defmethod jm_expired_0 ((this GDShadowClones))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (not (jm_isDestroyed_0 (JR.lexicalField this 'f_owner)))
            (progn
            (return-from jreturn nil)))
        (jm_trim_1 this 0)
        (return-from jreturn t))))

    
(defun GDShadowClones.jm_scale_5 (_value _end _ratio _copyScale _copyFlip)
  (declare (ignorable _value _end _ratio _copyScale _copyFlip))
  (let (_magnitude)
  (declare (ignorable _magnitude))
    (block jreturn
        (setf _magnitude (if (/= _end 1.0d0) (+ (* (abs _value) (- 1.0d0 _ratio)) (* _end _ratio)) (if _copyScale (abs _value) 1)))
        (return-from jreturn (coerce (if (and _copyFlip (< _value 0.0f0)) (- _magnitude) _magnitude) 'single-float)))))

    
(unless (fboundp 'jm_animate_14) (defgeneric jm_animate_14 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14)))
(defmethod jm_animate_14 ((this GDShadowClones) _state _factory _count _gap _start _end _targetScale _scaleX _scaleY _angle _animation _frame _horizontal _vertical)
  (declare (ignorable this _state _factory _count _gap _start _end _targetScale _scaleX _scaleY _angle _animation _frame _horizontal _vertical))
  (let (_source _size _initial _i _lastOpacity _lastScale _pose _next _clone _anyType _ratio)
  (declare (ignorable _source _size _initial _i _lastOpacity _lastScale _pose _next _clone _anyType _ratio))
    (block jreturn
        (if (or (or (< _count 0) (< _gap 0)) (>= (JR.i64 (* (JR.i64 _count) (max _gap 1))) (Integer.jstatic_MAX_VALUE)))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Invalid shadow history size"))))
        (setf _source (slot-value (JR.lexicalField this 'f_owner) 'f_gdObject))
        (setf _size (JR.i32 (+ (JR.i32 (* _count _gap)) 1)))
        (if (/= (jm_size_0 (JR.lexicalField this 'f_history)) _size)
            (progn
            (jm_clear_0 (JR.lexicalField this 'f_history))
            (setf (JR.lexicalField this 'f_head) 0)
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i _size) do
                    (block jcontinue
                (setf _initial (let ((*JR.enclosingInstance* this)) (GDShadowClones_Pose.jnew_0)))
                (jm_read_1 _initial (JR.lexicalField this 'f_owner))
                (jm_add_1 (JR.lexicalField this 'f_history) _initial))
                    (setf _i (JR.i32 (+ _i 1))))))))
        (jm_read_1 (jm_get_1 (JR.lexicalField this 'f_history) (JR.lexicalField this 'f_head)) (JR.lexicalField this 'f_owner))
        (jm_trim_1 this _count)
        (setf _lastOpacity (max _end (/ (- _start _end) (coerce (JR.i32 (+ _count 1)) 'double-float))))
        (setf _lastScale (max _targetScale (/ 1.0d0 (coerce (JR.i32 (+ _count 1)) 'double-float))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _count) do
                (block jcontinue
            (setf _pose (jm_get_1 (JR.lexicalField this 'f_history) (rem (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_head) _size)) (JR.i32 (* (JR.i32 (+ _i 1)) _gap)))) _size)))
            (if (or (= (jm_size_0 (JR.lexicalField this 'f_clones)) _i) (jm_isDestroyed_0 (jm_get_1 (JR.lexicalField this 'f_clones) _i)))
                (progn
                (setf _next (jm_create_4 _factory _state (slot-value _pose 'f_x) (slot-value _pose 'f_y) (slot-value _source 'f_gdLayerName)))
                (if (= (jm_size_0 (JR.lexicalField this 'f_clones)) _i)
                    (progn
                    (jm_add_1 (JR.lexicalField this 'f_clones) _next))
                    (progn
                    (jm_remove_1 (slot-value (JR.lexicalField this 'f_owner) 'f_linkedGDGameLayerList) (jm_set_2 (JR.lexicalField this 'f_clones) _i _next))))
                (jm_add_1 (slot-value (JR.lexicalField this 'f_owner) 'f_linkedGDGameLayerList) _next)
                (jm_add_1 (slot-value _next 'f_linkedGDGameLayerList) (JR.lexicalField this 'f_owner))
                (setf (slot-value (slot-value _next 'f_gdObject) 'f_zOrder) (JR.i32 (- (slot-value _source 'f_zOrder) 1)))
                (jm_moveDXYZ_3 _next 0 0 (JR.i32 (- (slot-value (slot-value _next 'f_gdObject) 'f_zOrder) (jm_getZP_0 _next))))
                (jm_updateDepth_1 _state _next)))
            (setf _clone (jm_get_1 (JR.lexicalField this 'f_clones) _i))
            (setf _anyType (slot-value _clone 'f_gdObject))
            (setf _ratio (/ (+ (coerce _i 'double-float) 1.0d0) (coerce _count 'double-float)))
            (jm_setPosition_3 _clone (slot-value _pose 'f_x) (slot-value _pose 'f_y) (slot-value _anyType 'f_zOrder))
            (setf (slot-value _anyType 'f_opacity) (coerce (* (coerce (slot-value _source 'f_opacity) 'double-float) (+ (* _start (- 1.0d0 _ratio)) (* _lastOpacity _ratio))) 'single-float))
            (setf (slot-value _anyType 'f_scaleX) (GDShadowClones.jm_scale_5 (slot-value _pose 'f_scaleX) _lastScale _ratio _scaleX _horizontal))
            (setf (slot-value _anyType 'f_scaleY) (GDShadowClones.jm_scale_5 (slot-value _pose 'f_scaleY) _lastScale _ratio _scaleY _vertical))
            (if _angle
                (progn
                (jm_setAngle_2 _anyType (slot-value _pose 'f_angle) _clone)))
            (if (and _animation (jm_setAnimationByIndex_1 _anyType (slot-value _pose 'f_animation)))
                (progn
                (jm_resetAnimation_0 _clone)))
            (if _frame
                (progn
                (jm_pauseAnimation_0 _clone)
                (jm_changeFrame_1 _clone (slot-value _pose 'f_frame))))
            (jm_updateGDObject_1 _clone 0))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf (JR.lexicalField this 'f_head) (rem (JR.i32 (+ (JR.lexicalField this 'f_head) 1)) _size)))))


(JR.classPackage "GDShadowClones" "org.allbinary.game.canvas")

