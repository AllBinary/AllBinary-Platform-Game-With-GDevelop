;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
(defclass GDObjectSpawner (JObject)
  ((f_children :initform nil)
   (f_maximum :initform 0)
   (f_offsetX :initform 0)
   (f_offsetY :initform 0)
   (f_last :initform 0)
   (f_full :initform nil)
   (f_unlimited :initform nil)
   (f_capacity :initform 0)
   (f_period :initform 0.0d0)
   (f_spawned :initform nil)))

(defun GDObjectSpawner.jnew_0 ()
  (let ((this (make-instance 'GDObjectSpawner)))
    (GDObjectSpawner.jinit_0 this)
    this))

(defun GDObjectSpawner.jinit_0 (this)
    (setf (slot-value this 'f_children) (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    
  this)

    
(unless (fboundp 'jm_configure_6) (defgeneric jm_configure_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_configure_6 ((this GDObjectSpawner) _period _capacity _maximum _offsetX _offsetY _unlimited)
  (declare (ignorable this _period _capacity _maximum _offsetX _offsetY _unlimited))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_period) _period)
        (setf (JR.lexicalField this 'f_capacity) _capacity)
        (setf (JR.lexicalField this 'f_maximum) _maximum)
        (setf (JR.lexicalField this 'f_offsetX) _offsetX)
        (setf (JR.lexicalField this 'f_offsetY) _offsetY)
        (setf (JR.lexicalField this 'f_unlimited) _unlimited))))

    
(unless (fboundp 'jm_capacity_0) (defgeneric jm_capacity_0 (this)))
(defmethod jm_capacity_0 ((this GDObjectSpawner))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_capacity)))))

    
(unless (fboundp 'jm_period_0) (defgeneric jm_period_0 (this)))
(defmethod jm_period_0 ((this GDObjectSpawner))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_period)))))

    
(unless (fboundp 'jm_active_0) (defgeneric jm_active_0 (this)))
(defmethod jm_active_0 ((this GDObjectSpawner))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_children))))))

    
(unless (fboundp 'jm_spawn_3) (defgeneric jm_spawn_3 (this p1 p2 p3)))
(defmethod jm_spawn_3 ((this GDObjectSpawner) _state _owner _target)
  (declare (ignorable this _state _owner _target))
  (let (_now _child _i)
  (declare (ignorable _now _child _i))
    (block jreturn
        (setf (JR.lexicalField this 'f_spawned) nil)
        (setf _now (jm_sceneTime_0 _state))
        (progn
            (setf _i (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_children)) 1)))
            (block jbreak (loop while (>= _i 0) do
                (block jcontinue
            (setf _child (jm_get_1 (JR.lexicalField this 'f_children) _i))
            (if (or (jm_isDestroyed_0 _child) (not (jm_contains_1 (slot-value _target 'f_instances) _child)))
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_children) _i))))
                (setf _i (JR.i32 (- _i 1))))))
        (if (and (> (JR.lexicalField this 'f_maximum) 0) (>= (jm_size_0 (JR.lexicalField this 'f_children)) (JR.lexicalField this 'f_maximum)))
            (progn
            (setf (JR.lexicalField this 'f_full) t)
            (return-from jreturn)))
        (if (or (JR.lexicalField this 'f_full) (< _now (JR.lexicalField this 'f_last)))
            (progn
            (setf (JR.lexicalField this 'f_last) _now)
            (setf (JR.lexicalField this 'f_full) nil)))
        (if (or (and (not (JR.lexicalField this 'f_unlimited)) (<= (JR.lexicalField this 'f_capacity) 0)) (<= (coerce (JR.i64 (- _now (JR.lexicalField this 'f_last))) 'double-float) (* 1000.0d0 (JR.lexicalField this 'f_period))))
            (progn
            (return-from jreturn)))
        (setf _child (jm_create_4 _target _state (JR.i32 (+ (jm_BoundingBoxCenterX_0 (slot-value _owner 'f_gdObject)) (JR.lexicalField this 'f_offsetX))) (JR.i32 (+ (jm_BoundingBoxCenterY_0 (slot-value _owner 'f_gdObject)) (JR.lexicalField this 'f_offsetY))) (slot-value (slot-value _owner 'f_gdObject) 'f_gdLayerName)))
        (jm_add_1 (slot-value _child 'f_linkedGDGameLayerList) _owner)
        (jm_add_1 (slot-value _owner 'f_linkedGDGameLayerList) _child)
        (jm_add_1 (JR.lexicalField this 'f_children) _child)
        (if (not (JR.lexicalField this 'f_unlimited))
            (progn
            (setf (JR.lexicalField this 'f_capacity) (JR.i32 (- (JR.lexicalField this 'f_capacity) 1)))))
        (setf (JR.lexicalField this 'f_last) _now)
        (setf (JR.lexicalField this 'f_spawned) t))))


(JR.classPackage "GDObjectSpawner" "org.allbinary.game.canvas")

