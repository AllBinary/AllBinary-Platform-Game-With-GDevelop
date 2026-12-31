;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Native implementation of the supplied Absorbus event functions. 
(defclass GDAbsorbus (JObject)
  ())

(defvar GDAbsorbus.jcell_REFERENCE_DIAMETER :jnone)
(defun GDAbsorbus.jstatic_REFERENCE_DIAMETER ()
  (when (eq GDAbsorbus.jcell_REFERENCE_DIAMETER :jnone) (setf GDAbsorbus.jcell_REFERENCE_DIAMETER 124f0))
  GDAbsorbus.jcell_REFERENCE_DIAMETER)
(defun (setf GDAbsorbus.jstatic_REFERENCE_DIAMETER) (value) (setf GDAbsorbus.jcell_REFERENCE_DIAMETER value))

    
(defun GDAbsorbus.jnew_0 ()
  (let ((this (make-instance 'GDAbsorbus)))
    (GDAbsorbus.jinit_0 this)
    this))

(defun GDAbsorbus.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun GDAbsorbus.jm_selected_4 (_candidates _picked _slot _newest)
  (declare (ignorable _candidates _picked _slot _newest))
  (let (_candidate)
  (declare (ignorable _candidate))
    (block jreturn
        (if (and (and (>= _slot 0) (< _slot (length _picked))) (jm_contains_1 _candidates (aref _picked _slot)))
            (progn
            (return-from jreturn (aref _picked _slot))))
        (let* ((jitems _picked) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (not (null _candidate)) (jm_contains_1 _candidates _candidate))
                (progn
                (return-from jreturn _candidate))))))))
        (return-from jreturn (jm_get_1 _candidates (if _newest (JR.i32 (- (jm_size_0 _candidates) 1)) 0))))))

    
(defun GDAbsorbus.jm_execute_5 (_data _action _picked _sourceSlot _targetSlot)
  (declare (ignorable _data _action _picked _sourceSlot _targetSlot))
  (let (_place _remove _sources _targets _first _attached _image _second _scale _physics _dx _dy _vx _vy _otherX _otherY _diameter _other _reduced _original _transferred _total)
  (declare (ignorable _place _remove _sources _targets _first _attached _image _second _scale _physics _dx _dy _vx _vy _otherX _otherY _diameter _other _reduced _original _transferred _total))
    (block jreturn
        (setf _place (equal _action "Absorbus::PlaceImage"))
        (setf _remove (equal _action "Absorbus::RemoveWithImage"))
        (setf _sources (ArrayList.jnew_0))
        (setf _targets (ArrayList.jnew_0))
        (jm_collect_2 _data (jm_p_1 _data 1) _sources)
        (jm_collect_2 _data (jm_p_1 _data (if (or _place _remove) 2 3)) _targets)
        (if (or (jm_isEmpty_0 _sources) (jm_isEmpty_0 _targets))
            (progn
            (return-from jreturn nil)))
        (setf _first (GDAbsorbus.jm_selected_4 _sources _picked _sourceSlot _place))
        (if (jm_isDestroyed_0 _first)
            (progn
            (return-from jreturn nil)))
        (if _remove
            (progn
            (setf _attached nil)
            (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_image (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (not (jm_isDestroyed_0 _image)) (jm_attached_2 (slot-value _data 'f_state) _image _first))
                    (progn
                    (jm_setDestroyed_1 _image t)
                    (setf _attached t))))))))
            (if _attached
                (progn
                (jm_setDestroyed_1 _first t)))
            (return-from jreturn _attached)))
        (setf _second (GDAbsorbus.jm_selected_4 _targets _picked _targetSlot _place))
        (if (or (eq _second _first) (jm_isDestroyed_0 _second))
            (progn
            (return-from jreturn nil)))
        (if _place
            (progn
            (setf _scale (/ (slot-value (slot-value _first 'f_gdObject) 'f_width) (GDAbsorbus.jstatic_REFERENCE_DIAMETER)))
            (setf (slot-value (slot-value _second 'f_gdObject) 'f_scaleX) _scale)
            (setf (slot-value (slot-value _second 'f_gdObject) 'f_scaleY) _scale)
            (jm_setScalable_0 _second)
            (GDAbsorbus.jm_center_3 _second (jm_CenterX_0 (slot-value _first 'f_gdObject)) (jm_CenterY_0 (slot-value _first 'f_gdObject)))
            (return-from jreturn t)))
        (setf _physics (jm_physics_0 (slot-value _data 'f_state)))
        (if (not (jm_ready_0 _physics))
            (progn
            (return-from jreturn nil)))
        (setf _dx (coerce (JR.i32 (- (jm_CenterX_0 (slot-value _second 'f_gdObject)) (jm_CenterX_0 (slot-value _first 'f_gdObject)))) 'double-float))
        (setf _dy (coerce (JR.i32 (- (jm_CenterY_0 (slot-value _second 'f_gdObject)) (jm_CenterY_0 (slot-value _first 'f_gdObject)))) 'double-float))
        (setf _vx (jm_velocity_2 _physics _first t))
        (setf _vy (jm_velocity_2 _physics _first nil))
        (setf _otherX (jm_velocity_2 _physics _second t))
        (setf _otherY (jm_velocity_2 _physics _second nil))
        (if (equal _action "Absorbus::AreGoingNearer")
            (progn
            (return-from jreturn (> (+ (* _dx (- _vx _otherX)) (* _dy (- _vy _otherY))) 0.0d0))))
        (setf _diameter (slot-value (slot-value _first 'f_gdObject) 'f_width))
        (setf _other (slot-value (slot-value _second 'f_gdObject) 'f_width))
        (setf _reduced (max 0 (- (* 2.0d0 (JR.hypot _dx _dy)) _diameter)))
        (if (or (>= _reduced _other) (<= _diameter 0.0d0))
            (progn
            (return-from jreturn nil)))
        (setf _original (* _diameter _diameter))
        (setf _transferred (- (* _other _other) (* _reduced _reduced)))
        (setf _total (+ _original _transferred))
        (GDAbsorbus.jm_resize_3 _physics _first (JR.i32 (JR.round (sqrt _total))))
        (GDAbsorbus.jm_resize_3 _physics _second (JR.i32 (JR.round _reduced)))
        (jm_velocity_3 _physics _first (/ (+ (* _vx _original) (* _otherX _transferred)) _total) (/ (+ (* _vy _original) (* _otherY _transferred)) _total))
        (return-from jreturn t))))

    
(defun GDAbsorbus.jm_center_3 (_layer _x _y)
  (declare (ignorable _layer _x _y))
  (let ()
    (block jreturn
        (jm_setPosition_3 _layer (JR.i32 (- (JR.i32 (+ (jm_getXP_0 _layer) _x)) (jm_CenterX_0 (slot-value _layer 'f_gdObject)))) (JR.i32 (- (JR.i32 (+ (jm_getYP_0 _layer) _y)) (jm_CenterY_0 (slot-value _layer 'f_gdObject)))) (jm_getZP_0 _layer))
        (jm_updateGDObject_1 _layer 0))))

    
(defun GDAbsorbus.jm_resize_3 (_physics _layer _size)
  (declare (ignorable _physics _layer _size))
  (let (_anyType _x _y)
  (declare (ignorable _anyType _x _y))
    (block jreturn
        (setf _anyType (slot-value _layer 'f_gdObject))
        (setf _x (jm_CenterX_0 _anyType))
        (setf _y (jm_CenterY_0 _anyType))
        (setf (slot-value _anyType 'f_scaleX) (* (slot-value _anyType 'f_scaleX) (/ (coerce _size 'single-float) (max 1 (slot-value _anyType 'f_width)))))
        (setf (slot-value _anyType 'f_scaleY) (* (slot-value _anyType 'f_scaleY) (/ (coerce _size 'single-float) (max 1 (slot-value _anyType 'f_height)))))
        (jm_updateSize_2 _anyType _size _size)
        (jm_updateSize_0 _layer)
        (jm_setScalable_0 _layer)
        (GDAbsorbus.jm_center_3 _layer _x _y)
        (jm_resizeCircle_2 _physics _layer _size))))


(JR.classPackage "GDAbsorbus" "org.allbinary.game.canvas")

