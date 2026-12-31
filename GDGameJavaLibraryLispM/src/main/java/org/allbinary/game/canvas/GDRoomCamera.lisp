;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; State for the RoomBasedCameraMovement extension in one scene. 
(defclass GDRoomCamera (JObject)
  ((f_active :initform nil)
   (f_centerX :initform 0.0d0)
   (f_centerY :initform 0.0d0)
   (f_changed :initform nil)
   (f_moving :initform nil)
   (f_zooming :initform nil)))

(defun GDRoomCamera.jnew_0 ()
  (let ((this (make-instance 'GDRoomCamera)))
    (GDRoomCamera.jinit_0 this)
    this))

(defun GDRoomCamera.jinit_0 (this)
    (setf (slot-value this 'f_active) (ArrayList.jnew_0))
    
    
    
    
    
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDRoomCamera))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_active))
        (setf (JR.lexicalField this 'f_changed) nil)
        (setf (JR.lexicalField this 'f_moving) nil)
        (setf (JR.lexicalField this 'f_zooming) nil))))

    
(defun GDRoomCamera.jm_target_5 (_position _start _size _view _margin)
  (declare (ignorable _position _start _size _view _margin))
  (let ()
    (block jreturn
        (if (<= (+ (coerce _size 'double-float) (* 2.0d0 _margin)) (coerce _view 'double-float))
            (progn
            (return-from jreturn (+ (coerce _start 'double-float) (* (coerce _size 'double-float) 0.5d0)))))
        (return-from jreturn (max (+ (- (coerce _start 'double-float) _margin) (* (coerce _view 'double-float) 0.5d0)) (min _position (- (+ (coerce (JR.i32 (+ _start _size)) 'double-float) _margin) (* (coerce _view 'double-float) 0.5d0))))))))

    
(unless (fboundp 'jm_follow_10) (defgeneric jm_follow_10 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10)))
(defmethod jm_follow_10 ((this GDRoomCamera) _state _rooms _trigger _camera _speed _maxZoom _minZoom _margin _width _height)
  (declare (ignorable this _state _rooms _trigger _camera _speed _maxZoom _minZoom _margin _width _height))
  (let (_x _y _room _goalX _goalY _fit _goalZoom _ratio _zoom _nextZoom _nextX _nextY _layer)
  (declare (ignorable _x _y _room _goalX _goalY _fit _goalZoom _ratio _zoom _nextZoom _nextX _nextY _layer))
    (block jreturn
        (setf (JR.lexicalField this 'f_changed) nil)
        (setf (JR.lexicalField this 'f_moving) nil)
        (setf (JR.lexicalField this 'f_zooming) nil)
        (setf _x (jm_CenterX_0 _trigger))
        (setf _y (jm_CenterY_0 _trigger))
        (let* ((jitems _rooms) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _room (slot-value _layer 'f_gdObject))
            (if (or (or (or (or (jm_isDestroyed_0 _layer) (< _x (jm_X_0 _room))) (>= _x (JR.i32 (+ (jm_X_0 _room) (slot-value _room 'f_width))))) (< _y (jm_Y_0 _room))) (>= _y (JR.i32 (+ (jm_Y_0 _room) (slot-value _room 'f_height)))))
                (progn
                (return-from jcontinue)))
            (if (jm_isEmpty_0 (JR.lexicalField this 'f_active))
                (progn
                (setf (JR.lexicalField this 'f_centerX) (+ (coerce (jm_cameraLeft_1 _state _camera) 'double-float) (* (coerce _width 'double-float) 0.5d0)))
                (setf (JR.lexicalField this 'f_centerY) (+ (coerce (jm_cameraTop_1 _state _camera) 'double-float) (* (coerce _height 'double-float) 0.5d0))))
                (if (not (eq (jm_get_1 (JR.lexicalField this 'f_active) 0) _layer))
                (progn
                (setf (JR.lexicalField this 'f_changed) t))))
            (jm_clear_0 (JR.lexicalField this 'f_active))
            (jm_add_1 (JR.lexicalField this 'f_active) _layer)
            (setf _goalX (GDRoomCamera.jm_target_5 _x (jm_X_0 _room) (slot-value _room 'f_width) _width _margin))
            (setf _goalY (GDRoomCamera.jm_target_5 _y (jm_Y_0 _room) (slot-value _room 'f_height) _height _margin))
            (setf _fit (min (/ (coerce _width 'double-float) (+ (coerce (slot-value _room 'f_width) 'double-float) (* 2.0d0 _margin))) (/ (coerce _height 'double-float) (+ (coerce (slot-value _room 'f_height) 'double-float) (* 2.0d0 _margin)))))
            (setf _goalZoom (max _minZoom (min (if (> _maxZoom 0.0d0) _maxZoom 1) _fit)))
            (setf _ratio (if (> _speed 0.0d0) _speed 0.1d0))
            (setf _zoom (jm_cameraZoom_1 _state _camera))
            (setf _nextZoom (/ (fceiling (* (+ _zoom (* (- _goalZoom _zoom) _ratio)) 1000.0d0)) 1000.0d0))
            (setf _nextX (/ (fceiling (* (+ (JR.lexicalField this 'f_centerX) (* (- _goalX (JR.lexicalField this 'f_centerX)) _ratio)) 100.0d0)) 100.0d0))
            (setf _nextY (/ (fceiling (* (+ (JR.lexicalField this 'f_centerY) (* (- _goalY (JR.lexicalField this 'f_centerY)) _ratio)) 100.0d0)) 100.0d0))
            (setf (JR.lexicalField this 'f_moving) (or (/= _nextX (JR.lexicalField this 'f_centerX)) (/= _nextY (JR.lexicalField this 'f_centerY))))
            (setf (JR.lexicalField this 'f_zooming) (/= _nextZoom _zoom))
            (setf (JR.lexicalField this 'f_centerX) _nextX)
            (setf (JR.lexicalField this 'f_centerY) _nextY)
            (jm_easeView_5 _state _camera (- _nextX (* (coerce _width 'double-float) 0.5d0)) (- _nextY (* (coerce _height 'double-float) 0.5d0)) _nextZoom 1)
            (return-from jreturn)))))))))


(JR.classPackage "GDRoomCamera" "org.allbinary.game.canvas")

