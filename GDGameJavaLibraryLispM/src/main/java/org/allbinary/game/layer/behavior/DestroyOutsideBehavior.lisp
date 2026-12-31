;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.behavior

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass DestroyOutsideBehavior (GDBehavior)
  ((f_gdUtil :initform nil)))

(defun DestroyOutsideBehavior.jnew_0 ()
  (let ((this (make-instance 'DestroyOutsideBehavior)))
    (DestroyOutsideBehavior.jinit_0 this)
    this))

(defun DestroyOutsideBehavior.jinit_0 (this)
  (JR.superInit "GDBehavior" 0 this)
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_process_3) (defgeneric jm_process_3 (this p1 p2 p3)))
(defmethod jm_process_3 ((this DestroyOutsideBehavior) _gameLayerList _index _graphics)
  (declare (ignorable this _gameLayerList _index _graphics))
  (when (and _gameLayerList (next-method-p) (find-class 'BasicArrayList nil) (not (typep _gameLayerList 'BasicArrayList))) (return-from jm_process_3 (call-next-method)))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_process_3 (call-next-method)))
  (let ()
    (block jreturn
        (return-from jreturn (jm_process_4 this _gameLayerList _index _graphics 0)))))

    
(unless (fboundp 'jm_process_4) (defgeneric jm_process_4 (this p1 p2 p3 p4)))
(defmethod jm_process_4 ((this DestroyOutsideBehavior) _gameLayerList _index _graphics _border)
  (declare (ignorable this _gameLayerList _index _graphics _border))
  (let ()
    (block jreturn
        (return-from jreturn (jm_process_6 this _gameLayerList _index _graphics _border (jm_SceneWindowWidth_0 this) (jm_SceneWindowHeight_0 this))))))

    
(unless (fboundp 'jm_process_6) (defgeneric jm_process_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_process_6 ((this DestroyOutsideBehavior) _gameLayerList _index _graphics _border _sceneWidth _sceneHeight)
  (declare (ignorable this _gameLayerList _index _graphics _border _sceneWidth _sceneHeight))
  (let (_gameLayer _gdObject)
  (declare (ignorable _gameLayer _gdObject))
    (block jreturn
        (setf _gameLayer (jm_get_1 _gameLayerList _index))
        (setf _gdObject (slot-value _gameLayer 'f_gdObject))
        (if (null _gdObject)
            (progn
            (return-from jreturn nil)))
        (if (> (coerce (slot-value _gdObject 'f_xP) 'double-float) (+ (coerce (JR.i32 (+ _sceneWidth (jm_Width_1 _gdObject _graphics))) 'double-float) _border))
            (progn
            (return-from jreturn t)))
        (if (> (coerce (slot-value _gdObject 'f_yP) 'double-float) (+ (coerce (JR.i32 (+ _sceneHeight (jm_Height_1 _gdObject _graphics))) 'double-float) _border))
            (progn
            (return-from jreturn t)))
        (if (< (coerce (JR.i32 (+ (slot-value _gdObject 'f_yP) (jm_Height_1 _gdObject _graphics))) 'double-float) (- _border))
            (progn
            (return-from jreturn t)))
        (if (< (coerce (JR.i32 (+ (slot-value _gdObject 'f_xP) (jm_Width_1 _gdObject _graphics))) 'double-float) (- _border))
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_SceneWindowWidth_0) (defgeneric jm_SceneWindowWidth_0 (this)))
(defmethod jm_SceneWindowWidth_0 ((this DestroyOutsideBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_gdUtil))))))

    
(unless (fboundp 'jm_SceneWindowHeight_0) (defgeneric jm_SceneWindowHeight_0 (this)))
(defmethod jm_SceneWindowHeight_0 ((this DestroyOutsideBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_gdUtil))))))
(JR.inheritStatics "DestroyOutsideBehavior" "GDBehavior")


(JR.classPackage "DestroyOutsideBehavior" "org.allbinary.game.layer.behavior")

