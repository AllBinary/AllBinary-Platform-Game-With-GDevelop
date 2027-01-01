;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Updates position relative to the layer's current position, including camera scrolling. 
(defclass GDPositionTweens (JObject)
  ((f_lockObject :initform nil)
   (f_active :initform nil)
   (f_sceneTransitions :initform nil)
   (f_cameraTransitions :initform nil)
   (f_completed :initform nil)))

(defclass GDPositionTweens_CameraTransition (JObject)
  ((f_state :initform nil)
   (f_name :initform nil)
   (f_layer :initform nil)
   (f_easing :initform nil)
   (f_fromX :initform 0)
   (f_fromY :initform 0)
   (f_toX :initform 0.0d0)
   (f_toY :initform 0.0d0)
   (f_start :initform 0)
   (f_duration :initform 0)))

        
(defun GDPositionTweens_CameraTransition.jnew_7 (_state _name _layer _x _y _easing _duration)
  (declare (ignorable _state _name _layer _x _y _easing _duration))
  (let ((this (make-instance 'GDPositionTweens_CameraTransition)))
    (JR.rememberOuter this)
    (GDPositionTweens_CameraTransition.jinit_7 this _state _name _layer _x _y _easing _duration)
    this))

(defun GDPositionTweens_CameraTransition.jinit_7 (this _state _name _layer _x _y _easing _duration)
  (declare (ignorable this _state _name _layer _x _y _easing _duration))
        
        
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_state) _state)
            (setf (JR.lexicalField this 'f_name) _name)
            (setf (JR.lexicalField this 'f_layer) _layer)
            (setf (JR.lexicalField this 'f_easing) _easing)
            (setf (JR.lexicalField this 'f_fromX) (jm_cameraLeft_1 _state _layer))
            (setf (JR.lexicalField this 'f_fromY) (jm_cameraTop_1 _state _layer))
            (setf (JR.lexicalField this 'f_toX) _x)
            (setf (JR.lexicalField this 'f_toY) _y)
            (setf (JR.lexicalField this 'f_start) (jm_sceneTime_0 _state))
            (setf (JR.lexicalField this 'f_duration) _duration)))
  this)

        
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GDPositionTweens_CameraTransition) _now)
  (declare (ignorable this _now))
  (let (_t _progress)
  (declare (ignorable _t _progress))
    (block jreturn
            (setf _t (if (<= (JR.lexicalField this 'f_duration) 0) 1 (max 0 (min 1 (/ (coerce (JR.i64 (- _now (JR.lexicalField this 'f_start))) 'double-float) (coerce (JR.lexicalField this 'f_duration) 'double-float))))))
            (setf _progress (if (>= _t 1.0d0) 1 (GDPositionTweens.jm_eased_2 _t (JR.lexicalField this 'f_easing))))
            (jm_centerWorldView_3 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_layer) (JR.i32 (JR.round (+ (coerce (JR.lexicalField this 'f_fromX) 'double-float) (* (- (JR.lexicalField this 'f_toX) (coerce (JR.lexicalField this 'f_fromX) 'double-float)) _progress)))) (JR.i32 (JR.round (+ (coerce (JR.lexicalField this 'f_fromY) 'double-float) (* (- (JR.lexicalField this 'f_toY) (coerce (JR.lexicalField this 'f_fromY) 'double-float)) _progress)))))
            (return-from jreturn (>= _t 1.0d0)))))


(defclass GDPositionTweens_SceneTransition (JObject)
  ((f_scene :initform nil)
   (f_variables :initform nil)
   (f_name :initform nil)
   (f_path :initform nil)
   (f_easing :initform nil)
   (f_initial :initform 0.0d0)
   (f_target :initform 0.0d0)
   (f_start :initform 0)
   (f_duration :initform 0)))

        
(defun GDPositionTweens_SceneTransition.jnew_8 (_scene _variables _name _path _target _easing _start _duration)
  (declare (ignorable _scene _variables _name _path _target _easing _start _duration))
  (let ((this (make-instance 'GDPositionTweens_SceneTransition)))
    (JR.rememberOuter this)
    (GDPositionTweens_SceneTransition.jinit_8 this _scene _variables _name _path _target _easing _start _duration)
    this))

(defun GDPositionTweens_SceneTransition.jinit_8 (this _scene _variables _name _path _target _easing _start _duration)
  (declare (ignorable this _scene _variables _name _path _target _easing _start _duration))
        
        
        
        
        
        
        
        
        
  (let (_value)
  (declare (ignorable _value))
    (block jreturn
            (setf (JR.lexicalField this 'f_scene) _scene)
            (setf (JR.lexicalField this 'f_variables) _variables)
            (setf (JR.lexicalField this 'f_name) _name)
            (setf (JR.lexicalField this 'f_path) _path)
            (setf (JR.lexicalField this 'f_target) _target)
            (setf (JR.lexicalField this 'f_easing) _easing)
            (setf (JR.lexicalField this 'f_start) _start)
            (setf (JR.lexicalField this 'f_duration) _duration)
            (setf _value (jm_get_2 _variables _scene _path))
            (setf (JR.lexicalField this 'f_initial) (if (numberp _value) (jm_doubleValue_0 _value) 0))))
  this)

        
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GDPositionTweens_SceneTransition) _now)
  (declare (ignorable this _now))
  (let (_t _value)
  (declare (ignorable _t _value))
    (block jreturn
            (setf _t (if (<= (JR.lexicalField this 'f_duration) 0) 1 (min 1 (max 0 (/ (coerce (JR.i64 (- _now (JR.lexicalField this 'f_start))) 'double-float) (coerce (JR.lexicalField this 'f_duration) 'double-float))))))
            (setf _value (if (>= _t 1.0d0) (JR.lexicalField this 'f_target) (+ (JR.lexicalField this 'f_initial) (* (- (JR.lexicalField this 'f_target) (JR.lexicalField this 'f_initial)) (GDPositionTweens.jm_eased_2 _t (JR.lexicalField this 'f_easing))))))
            (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_path) _value)
            (return-from jreturn (>= _t 1.0d0)))))


(defclass GDPositionTweens_Transition (JObject)
  ((f_layer :initform nil)
   (f_owner :initform nil)
   (f_name :initform nil)
   (f_horizontal :initform nil)
   (f_distance :initform 0.0d0)
   (f_angular :initform nil)
   (f_resizing :initform nil)
   (f_scaling :initform nil)
   (f_initialScaleX :initform 0.0f0)
   (f_initialScaleY :initform 0.0f0)
   (f_initialSize :initform 0)
   (f_alpha :initform nil)
   (f_initialOpacity :initform 0.0f0)
   (f_initialAngle :initform 0)
   (f_easing :initform nil)
   (f_start :initform 0)
   (f_duration :initform 0)
   (f_destroy :initform nil)
   (f_advanced :initform 0)
   (f_otherDistance :initform 0.0d0)
   (f_otherAdvanced :initform 0)))

        
(defun GDPositionTweens_Transition.jnew_8 (_layer _name _horizontal _target _easing _start _duration _destroy)
  (declare (ignorable _layer _name _horizontal _target _easing _start _duration _destroy))
  (let ((this (make-instance 'GDPositionTweens_Transition)))
    (JR.rememberOuter this)
    (GDPositionTweens_Transition.jinit_8 this _layer _name _horizontal _target _easing _start _duration _destroy)
    this))

(defun GDPositionTweens_Transition.jinit_8 (this _layer _name _horizontal _target _easing _start _duration _destroy)
  (declare (ignorable this _layer _name _horizontal _target _easing _start _duration _destroy))
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_layer) _layer)
            (setf (JR.lexicalField this 'f_owner) (slot-value _layer 'f_gdObject))
            (setf (JR.lexicalField this 'f_name) _name)
            (setf (JR.lexicalField this 'f_horizontal) _horizontal)
            (setf (JR.lexicalField this 'f_distance) (- _target (coerce (if _horizontal (jm_getXP_0 _layer) (jm_getYP_0 _layer)) 'double-float)))
            (setf (JR.lexicalField this 'f_easing) _easing)
            (setf (JR.lexicalField this 'f_start) _start)
            (setf (JR.lexicalField this 'f_duration) _duration)
            (setf (JR.lexicalField this 'f_destroy) _destroy)))
  this)

        
(unless (fboundp 'jm_progress_1) (defgeneric jm_progress_1 (this p1)))
(defmethod jm_progress_1 ((this GDPositionTweens_Transition) _now)
  (declare (ignorable this _now))
  (let ()
    (block jreturn
            (return-from jreturn (if (<= (JR.lexicalField this 'f_duration) 0) 1.0d0 (max 0 (min 1 (/ (coerce (JR.i64 (- _now (JR.lexicalField this 'f_start))) 'double-float) (coerce (JR.lexicalField this 'f_duration) 'double-float)))))))))

        
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GDPositionTweens_Transition) _now)
  (declare (ignorable this _now))
  (let (_t)
  (declare (ignorable _t))
    (block jreturn
            (if (or (not (eq (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject) (JR.lexicalField this 'f_owner))) (jm_isDestroyed_0 (JR.lexicalField this 'f_layer)))
                (progn
                (return-from jreturn t)))
            (setf _t (jm_progress_1 this _now))
            (jm_apply_1 this (GDPositionTweens.jm_eased_2 _t (JR.lexicalField this 'f_easing)))
            (if (and (>= _t 1.0d0) (JR.lexicalField this 'f_destroy))
                (progn
                (jm_setDestroyed_1 (JR.lexicalField this 'f_layer) t)))
            (return-from jreturn (>= _t 1.0d0)))))

        
(unless (fboundp 'jm_apply_1) (defgeneric jm_apply_1 (this p1)))
(defmethod jm_apply_1 ((this GDPositionTweens_Transition) _progress)
  (declare (ignorable this _progress))
  (let (_amount _delta _otherAmount _otherDelta _dimension)
  (declare (ignorable _amount _delta _otherAmount _otherDelta _dimension))
    (block jreturn
            (setf _amount (JR.i32 (JR.round (* (JR.lexicalField this 'f_distance) _progress))))
            (setf _delta (JR.i32 (- _amount (JR.lexicalField this 'f_advanced))))
            (setf (JR.lexicalField this 'f_advanced) _amount)
            (setf _otherAmount (JR.i32 (JR.round (* (JR.lexicalField this 'f_otherDistance) _progress))))
            (setf _otherDelta (JR.i32 (- _otherAmount (JR.lexicalField this 'f_otherAdvanced))))
            (setf (JR.lexicalField this 'f_otherAdvanced) _otherAmount)
            (if (JR.lexicalField this 'f_scaling)
                (progn
                (setf (slot-value (JR.lexicalField this 'f_owner) 'f_scaleX) (coerce (+ (coerce (JR.lexicalField this 'f_initialScaleX) 'double-float) (* (JR.lexicalField this 'f_distance) _progress)) 'single-float))
                (setf (slot-value (JR.lexicalField this 'f_owner) 'f_scaleY) (coerce (+ (coerce (JR.lexicalField this 'f_initialScaleY) 'double-float) (* (JR.lexicalField this 'f_otherDistance) _progress)) 'single-float))
                (jm_updateGDObject_1 (JR.lexicalField this 'f_layer) 0))
                (if (JR.lexicalField this 'f_resizing)
                (progn
                (setf _dimension (max 0 (JR.i32 (+ (JR.lexicalField this 'f_initialSize) _amount))))
                (jm_updateSize_2 (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject) (if (JR.lexicalField this 'f_horizontal) _dimension (slot-value (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject) 'f_width)) (if (JR.lexicalField this 'f_horizontal) (slot-value (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject) 'f_height) _dimension))
                (jm_updateSize_0 (JR.lexicalField this 'f_layer)))
                (if (JR.lexicalField this 'f_alpha)
                (progn
                (setf (slot-value (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject) 'f_opacity) (coerce (+ (coerce (JR.lexicalField this 'f_initialOpacity) 'double-float) (* (JR.lexicalField this 'f_distance) _progress)) 'single-float))
                (jm_updateGDObject_1 (JR.lexicalField this 'f_layer) 0))
                (if (JR.lexicalField this 'f_angular)
                (progn
                (if (/= _delta 0)
                    (progn
                    (jm_setAngle_2 (slot-value (JR.lexicalField this 'f_layer) 'f_gdObject) (JR.i16 (JR.i32 (+ (JR.lexicalField this 'f_initialAngle) _amount))) (JR.lexicalField this 'f_layer)))))
                (if (or (/= _delta 0) (/= _otherDelta 0))
                (progn
                (jm_setPosition_3 (JR.lexicalField this 'f_layer) (JR.i32 (+ (jm_getXP_0 (JR.lexicalField this 'f_layer)) (if (JR.lexicalField this 'f_horizontal) _delta _otherDelta))) (JR.i32 (+ (jm_getYP_0 (JR.lexicalField this 'f_layer)) (if (JR.lexicalField this 'f_horizontal) _otherDelta _delta))) (jm_getZP_0 (JR.lexicalField this 'f_layer)))
                (jm_updateGDObject_1 (JR.lexicalField this 'f_layer) 0))))))))))


(defclass GDPositionTweens_VariableTransition (GDPositionTweens_Transition)
  ((f_variables :initform nil)
   (f_path :initform nil)
   (f_initial :initform 0.0d0)
   (f_target :initform 0.0d0)))

        
(defun GDPositionTweens_VariableTransition.jnew_9 (_layer _name _path _variables _target _easing _start _duration _destroy)
  (declare (ignorable _layer _name _path _variables _target _easing _start _duration _destroy))
  (let ((this (make-instance 'GDPositionTweens_VariableTransition)))
    (JR.rememberOuter this)
    (GDPositionTweens_VariableTransition.jinit_9 this _layer _name _path _variables _target _easing _start _duration _destroy)
    this))

(defun GDPositionTweens_VariableTransition.jinit_9 (this _layer _name _path _variables _target _easing _start _duration _destroy)
  (declare (ignorable this _layer _name _path _variables _target _easing _start _duration _destroy))
  (let (_value)
  (declare (ignorable _value))
    (block jreturn
            (progn (JR.superInit "GDPositionTweens_Transition" 8 this _layer _name t (jm_getXP_0 _layer) _easing _start _duration _destroy)
        
        
        
         nil)
            (setf (JR.lexicalField this 'f_variables) _variables)
            (setf (JR.lexicalField this 'f_path) _path)
            (setf (JR.lexicalField this 'f_target) _target)
            (setf _value (jm_get_2 _variables (JR.lexicalField this 'f_owner) _path))
            (setf (JR.lexicalField this 'f_initial) (if (numberp _value) (jm_doubleValue_0 _value) 0.0d0))))
  this)

        
(unless (fboundp 'jm_apply_1) (defgeneric jm_apply_1 (this p1)))
(defmethod jm_apply_1 ((this GDPositionTweens_VariableTransition) _progress)
  (declare (ignorable this _progress))
  (let ()
    (block jreturn
            (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_owner) (JR.lexicalField this 'f_path) (if (= _progress 1.0d0) (JR.lexicalField this 'f_target) (+ (JR.lexicalField this 'f_initial) (* (- (JR.lexicalField this 'f_target) (JR.lexicalField this 'f_initial)) _progress)))))))
(JR.inheritStatics "GDPositionTweens_VariableTransition" "GDPositionTweens_Transition")


(defun GDPositionTweens.jnew_0 ()
  (let ((this (make-instance 'GDPositionTweens)))
    (GDPositionTweens.jinit_0 this)
    this))

(defun GDPositionTweens.jinit_0 (this)
    (setf (slot-value this 'f_lockObject) (JR.newJObject "Object"))
    (setf (slot-value this 'f_active) (ArrayList.jnew_0))
    (setf (slot-value this 'f_sceneTransitions) (ArrayList.jnew_0))
    (setf (slot-value this 'f_cameraTransitions) (ArrayList.jnew_0))
    (setf (slot-value this 'f_completed) (WeakHashMap.jnew_0))
  this)

    
(defun GDPositionTweens.jm_eased_2 (_t _easing)
  (declare (ignorable _t _easing))
  (let (_progress _inverse _center _distance _u)
  (declare (ignorable _progress _inverse _center _distance _u))
    (block jreturn
        (setf _progress 0.0d0)
        (if (or (equal "swingFrom" _easing) (equal "easeInBack" _easing))
            (progn
            (setf _progress (* (* _t _t) (- (* 2.70158d0 _t) 1.70158d0))))
            (if (or (equal "swingTo" _easing) (equal "easeOutBack" _easing))
            (progn
            (setf _u (- _t 1.0d0))
            (setf _progress (+ (* (* _u _u) (+ (* 2.70158d0 _u) 1.70158d0)) 1.0d0)))
            (if (equal "bouncePast" _easing)
            (progn
            (setf _center (if (< _t (/ 1.0d0 2.75d0)) 0 (if (< _t (/ 2.0d0 2.75d0)) 1.5d0 (if (< _t (/ 2.5d0 2.75d0)) 2.25d0 2.625d0))))
            (setf _distance (- (* 2.75d0 _t) _center))
            (setf _progress (if (= _center 0.0d0) (* _distance _distance) (- (if (= _center 1.5d0) 1.25d0 (if (= _center 2.25d0) 1.0625d0 1.015625d0)) (* _distance _distance)))))
            (if (equal "easeOutQuad" _easing)
            (progn
            (setf _progress (* _t (- 2.0d0 _t))))
            (if (equal "easeInOutQuad" _easing)
            (progn
            (setf _progress (if (< _t 0.5d0) (* (* 2.0d0 _t) _t) (- 1.0d0 (* (* 2.0d0 (- 1.0d0 _t)) (- 1.0d0 _t))))))
            (if (equal "easeInOutCubic" _easing)
            (progn
            (setf _progress (if (< _t 0.5d0) (* (* (* 4.0d0 _t) _t) _t) (- 1.0d0 (* (* (* 4.0d0 (- 1.0d0 _t)) (- 1.0d0 _t)) (- 1.0d0 _t))))))
            (if (equal "easeInOutSine" _easing)
            (progn
            (setf _progress (/ (- 1.0d0 (cos (* _t (Math.jstatic_PI)))) 2.0d0)))
            (if (equal "easeOutSine" _easing)
            (progn
            (setf _progress (sin (/ (* _t (Math.jstatic_PI)) 2.0d0))))
            (if (equal "easeOutExpo" _easing)
            (progn
            (setf _progress (if (>= _t 1.0d0) 1 (- 1.0d0 (JR.pow 2 (* (coerce (JR.i32 (- 10)) 'double-float) _t))))))
            (if (equal "easeOutCubic" _easing)
            (progn
            (setf _inverse (- 1.0d0 _t))
            (setf _progress (- 1.0d0 (* (* _inverse _inverse) _inverse))))
            (if (equal "easeInCirc" _easing)
            (progn
            (setf _progress (- 1.0d0 (sqrt (max 0 (- 1.0d0 (* _t _t)))))))
            (if (equal "easeInCubic" _easing)
            (progn
            (setf _progress (* (* _t _t) _t)))
            (progn
            (setf _progress _t))))))))))))))
        (return-from jreturn _progress))))

    
(unless (fboundp 'jm_startCamera_7) (defgeneric jm_startCamera_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_startCamera_7 ((this GDPositionTweens) _state _name _layer _x _y _easing _duration)
  (declare (ignorable this _state _name _layer _x _y _easing _duration))
  (let (_prior _i _camera)
  (declare (ignorable _prior _i _camera))
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (progn
                (setf _i (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_cameraTransitions)) 1)))
                (block jbreak (loop while (>= _i 0) do
                    (block jcontinue
                (setf _prior (jm_get_1 (JR.lexicalField this 'f_cameraTransitions) _i))
                (if (or (jm_equals_1 (slot-value _prior 'f_name) _name) (jm_equals_1 (slot-value _prior 'f_layer) _layer))
                    (progn
                    (jm_remove_1 (JR.lexicalField this 'f_cameraTransitions) _i))))
                    (setf _i (JR.i32 (- _i 1))))))
            (setf _camera (let ((*JR.enclosingInstance* this)) (GDPositionTweens_CameraTransition.jnew_7 _state _name _layer _x _y _easing _duration)))
            (if (not (jm_update_1 _camera (slot-value _camera 'f_start)))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_cameraTransitions) _camera)))))))

    
(unless (fboundp 'jm_startSceneVariable_8) (defgeneric jm_startSceneVariable_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_startSceneVariable_8 ((this GDPositionTweens) _scene _variables _name _path _target _easing _start _duration)
  (declare (ignorable this _scene _variables _name _path _target _easing _start _duration))
  (let (_index _transition)
  (declare (ignorable _index _transition))
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (progn
                (setf _index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_sceneTransitions)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (if (jm_equals_1 (slot-value (jm_get_1 (JR.lexicalField this 'f_sceneTransitions) _index) 'f_name) _name)
                    (progn
                    (jm_remove_1 (JR.lexicalField this 'f_sceneTransitions) _index))))
                    (setf _index (JR.i32 (- _index 1))))))
            (setf _transition (let ((*JR.enclosingInstance* this)) (GDPositionTweens_SceneTransition.jnew_8 _scene _variables _name _path _target _easing _start _duration)))
            (if (not (jm_update_1 _transition _start))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_sceneTransitions) _transition)))))))

    
(unless (fboundp 'jm_startVariable_9) (defgeneric jm_startVariable_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(defmethod jm_startVariable_9 ((this GDPositionTweens) _layer _name _path _variables _target _easing _start _duration _destroy)
  (declare (ignorable this _layer _name _path _variables _target _easing _start _duration _destroy))
  (let ()
    (block jreturn
        (jm_schedule_1 this (let ((*JR.enclosingInstance* this)) (GDPositionTweens_VariableTransition.jnew_9 _layer _name _path _variables _target _easing _start _duration _destroy))))))

    
(unless (fboundp 'jm_stop_3) (defgeneric jm_stop_3 (this p1 p2 p3)))
(defmethod jm_stop_3 ((this GDPositionTweens) _layer _name _finish)
  (declare (ignorable this _layer _name _finish))
  (let (_item _index)
  (declare (ignorable _item _index))
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (progn
                (setf _index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_active)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _item (jm_get_1 (JR.lexicalField this 'f_active) _index))
                (if (and (eq (slot-value _item 'f_layer) _layer) (jm_equals_1 (slot-value _item 'f_name) _name))
                    (progn
                    (jm_remove_1 (JR.lexicalField this 'f_active) _index)
                    (if (and _finish (jm_update_1 _item (JR.i32 (+ (slot-value _item 'f_start) (slot-value _item 'f_duration)))))
                        (progn
                        (jm_complete_1 this _item))))))
                    (setf _index (JR.i32 (- _index 1))))))))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDPositionTweens))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (jm_clear_0 (JR.lexicalField this 'f_active))
            (jm_clear_0 (JR.lexicalField this 'f_sceneTransitions))
            (jm_clear_0 (JR.lexicalField this 'f_cameraTransitions))
            (jm_clear_0 (JR.lexicalField this 'f_completed))))))

    
(unless (fboundp 'jm_finished_2) (defgeneric jm_finished_2 (this p1 p2)))
(defmethod jm_finished_2 ((this GDPositionTweens) _layer _name)
  (declare (ignorable this _layer _name))
  (let ()
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_completed) (slot-value _layer 'f_gdObject)) (jm_contains_1 (jm_get_1 (JR.lexicalField this 'f_completed) (slot-value _layer 'f_gdObject)) _name)))))))

    
(unless (fboundp 'jm_complete_1) (defgeneric jm_complete_1 (this p1)))
(defmethod jm_complete_1 ((this GDPositionTweens) _transition)
  (declare (ignorable this _transition))
  (let ()
    (block jreturn
        (if (or (not (eq (slot-value (slot-value _transition 'f_layer) 'f_gdObject) (slot-value _transition 'f_owner))) (jm_isDestroyed_0 (slot-value _transition 'f_layer)))
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_completed) (slot-value _transition 'f_owner))
            (return-from jreturn)))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_completed) (slot-value (slot-value _transition 'f_layer) 'f_gdObject)))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_completed) (slot-value (slot-value _transition 'f_layer) 'f_gdObject) (HashSet.jnew_0))))
        (jm_add_1 (jm_get_1 (JR.lexicalField this 'f_completed) (slot-value (slot-value _transition 'f_layer) 'f_gdObject)) (slot-value _transition 'f_name)))))

    
(unless (fboundp 'jm_progress_3) (defgeneric jm_progress_3 (this p1 p2 p3)))
(defmethod jm_progress_3 ((this GDPositionTweens) _layer _name _now)
  (declare (ignorable this _layer _name _now))
  (let (_item)
  (declare (ignorable _item))
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (let* ((jitems (JR.lexicalField this 'f_active)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (and (eq (slot-value _item 'f_layer) _layer) (eq (slot-value _item 'f_owner) (slot-value _layer 'f_gdObject))) (jm_equals_1 (slot-value _item 'f_name) _name))
                    (progn
                    (return-from jreturn (jm_progress_1 _item _now)))))))))
            (return-from jreturn (if (jm_finished_2 this _layer _name) 1.0d0 0.0d0))))))

    
(unless (fboundp 'jm_playing_2) (defgeneric jm_playing_2 (this p1 p2)))
(defmethod jm_playing_2 ((this GDPositionTweens) _layer _name)
  (declare (ignorable this _layer _name))
  (let (_item)
  (declare (ignorable _item))
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (let* ((jitems (JR.lexicalField this 'f_active)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (and (eq (slot-value _item 'f_layer) _layer) (eq (slot-value _item 'f_owner) (slot-value _layer 'f_gdObject))) (jm_equals_1 (slot-value _item 'f_name) _name))
                    (progn
                    (return-from jreturn t))))))))
            (return-from jreturn nil)))))

    
(unless (fboundp 'jm_start_8) (defgeneric jm_start_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_start_8 ((this GDPositionTweens) _layer _name _horizontal _target _easing _now _duration _destroy)
  (declare (ignorable this _layer _name _horizontal _target _easing _now _duration _destroy))
  (let ()
    (block jreturn
        (jm_schedule_1 this (let ((*JR.enclosingInstance* this)) (GDPositionTweens_Transition.jnew_8 _layer _name _horizontal _target _easing _now _duration _destroy))))))

    
(unless (fboundp 'jm_startSize_8) (defgeneric jm_startSize_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_startSize_8 ((this GDPositionTweens) _layer _name _width _target _easing _now _duration _destroy)
  (declare (ignorable this _layer _name _width _target _easing _now _duration _destroy))
  (let (_item)
  (declare (ignorable _item))
    (block jreturn
        (setf _item (let ((*JR.enclosingInstance* this)) (GDPositionTweens_Transition.jnew_8 _layer _name _width _target _easing _now _duration _destroy)))
        (setf (slot-value _item 'f_resizing) t)
        (setf (slot-value _item 'f_initialSize) (if _width (slot-value (slot-value _layer 'f_gdObject) 'f_width) (slot-value (slot-value _layer 'f_gdObject) 'f_height)))
        (setf (slot-value _item 'f_distance) (- _target (slot-value _item 'f_initialSize)))
        (jm_schedule_1 this _item))))

    
(unless (fboundp 'jm_startOpacity_7) (defgeneric jm_startOpacity_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_startOpacity_7 ((this GDPositionTweens) _layer _name _target _easing _now _duration _destroy)
  (declare (ignorable this _layer _name _target _easing _now _duration _destroy))
  (let (_transition)
  (declare (ignorable _transition))
    (block jreturn
        (setf _transition (let ((*JR.enclosingInstance* this)) (GDPositionTweens_Transition.jnew_8 _layer _name t (jm_getXP_0 _layer) _easing _now _duration _destroy)))
        (setf (slot-value _transition 'f_alpha) t)
        (setf (slot-value _transition 'f_initialOpacity) (slot-value (slot-value _layer 'f_gdObject) 'f_opacity))
        (setf (slot-value _transition 'f_distance) (JR.i32 (- (max 0 (min 255 _target)) (slot-value _transition 'f_initialOpacity))))
        (jm_schedule_1 this _transition))))

    
(unless (fboundp 'jm_startScale_8) (defgeneric jm_startScale_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_startScale_8 ((this GDPositionTweens) _layer _name _x _y _easing _now _duration _destroy)
  (declare (ignorable this _layer _name _x _y _easing _now _duration _destroy))
  (let (_transition)
  (declare (ignorable _transition))
    (block jreturn
        (setf _transition (let ((*JR.enclosingInstance* this)) (GDPositionTweens_Transition.jnew_8 _layer _name t (jm_getXP_0 _layer) _easing _now _duration _destroy)))
        (setf (slot-value _transition 'f_scaling) t)
        (setf (slot-value _transition 'f_initialScaleX) (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX))
        (setf (slot-value _transition 'f_initialScaleY) (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY))
        (setf (slot-value _transition 'f_distance) (- _x (slot-value _transition 'f_initialScaleX)))
        (setf (slot-value _transition 'f_otherDistance) (- _y (slot-value _transition 'f_initialScaleY)))
        (jm_setScalable_0 _layer)
        (jm_schedule_1 this _transition))))

    
(unless (fboundp 'jm_startAngle_7) (defgeneric jm_startAngle_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_startAngle_7 ((this GDPositionTweens) _layer _name _target _easing _now _duration _destroy)
  (declare (ignorable this _layer _name _target _easing _now _duration _destroy))
  (let (_transition)
  (declare (ignorable _transition))
    (block jreturn
        (setf _transition (let ((*JR.enclosingInstance* this)) (GDPositionTweens_Transition.jnew_8 _layer _name t (jm_getXP_0 _layer) _easing _now _duration _destroy)))
        (setf (slot-value _transition 'f_angular) t)
        (setf (slot-value _transition 'f_initialAngle) (jm_Angle_0 (slot-value _layer 'f_gdObject)))
        (setf (slot-value _transition 'f_distance) (- _target (slot-value _transition 'f_initialAngle)))
        (jm_schedule_1 this _transition))))

    
(unless (fboundp 'jm_startPosition_8) (defgeneric jm_startPosition_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_startPosition_8 ((this GDPositionTweens) _layer _name _x _y _easing _now _duration _destroy)
  (declare (ignorable this _layer _name _x _y _easing _now _duration _destroy))
  (let (_transition)
  (declare (ignorable _transition))
    (block jreturn
        (setf _transition (let ((*JR.enclosingInstance* this)) (GDPositionTweens_Transition.jnew_8 _layer _name t _x _easing _now _duration _destroy)))
        (setf (slot-value _transition 'f_otherDistance) (- _y (coerce (jm_getYP_0 _layer) 'double-float)))
        (jm_schedule_1 this _transition))))

    
(unless (fboundp 'jm_schedule_1) (defgeneric jm_schedule_1 (this p1)))
(defmethod jm_schedule_1 ((this GDPositionTweens) _next)
  (declare (ignorable this _next))
  (let (_item _index)
  (declare (ignorable _item _index))
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (progn
                (setf _index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_active)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _item (jm_get_1 (JR.lexicalField this 'f_active) _index))
                (if (and (eq (slot-value _item 'f_layer) (slot-value _next 'f_layer)) (jm_equals_1 (slot-value _item 'f_name) (slot-value _next 'f_name)))
                    (progn
                    (jm_remove_1 (JR.lexicalField this 'f_active) _index))))
                    (setf _index (JR.i32 (- _index 1))))))
            (if (jm_containsKey_1 (JR.lexicalField this 'f_completed) (slot-value (slot-value _next 'f_layer) 'f_gdObject))
                (progn
                (jm_remove_1 (jm_get_1 (JR.lexicalField this 'f_completed) (slot-value (slot-value _next 'f_layer) 'f_gdObject)) (slot-value _next 'f_name))))
            (if (jm_update_1 _next (slot-value _next 'f_start))
                (progn
                (jm_complete_1 this _next))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_active) _next)))))))

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GDPositionTweens) _now)
  (declare (ignorable this _now))
  (let (_index _transition)
  (declare (ignorable _index _transition))
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (progn
                (setf _index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_cameraTransitions)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (if (jm_update_1 (jm_get_1 (JR.lexicalField this 'f_cameraTransitions) _index) _now)
                    (progn
                    (jm_remove_1 (JR.lexicalField this 'f_cameraTransitions) _index))))
                    (setf _index (JR.i32 (- _index 1))))))
            (progn
                (setf _index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_sceneTransitions)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (if (jm_update_1 (jm_get_1 (JR.lexicalField this 'f_sceneTransitions) _index) _now)
                    (progn
                    (jm_remove_1 (JR.lexicalField this 'f_sceneTransitions) _index))))
                    (setf _index (JR.i32 (- _index 1))))))
            (progn
                (setf _index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_active)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _transition (jm_get_1 (JR.lexicalField this 'f_active) _index))
                (if (jm_update_1 _transition _now)
                    (progn
                    (jm_remove_1 (JR.lexicalField this 'f_active) _index)
                    (jm_complete_1 this _transition))))
                    (setf _index (JR.i32 (- _index 1))))))))))


(JR.classPackage "GDPositionTweens" "org.allbinary.game.canvas")

