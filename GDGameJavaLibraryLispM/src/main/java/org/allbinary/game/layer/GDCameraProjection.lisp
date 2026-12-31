;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDCameraProjection (JObject)
  ())

(defvar GDCameraProjection.jcell_instance :jnone)
(defun GDCameraProjection.jstatic_instance ()
  (when (eq GDCameraProjection.jcell_instance :jnone) (setf GDCameraProjection.jcell_instance (GDCameraProjection.jnew_0)))
  GDCameraProjection.jcell_instance)
(defun (setf GDCameraProjection.jstatic_instance) (value) (setf GDCameraProjection.jcell_instance value))

(defun GDCameraProjection.jnew_0 ()
  (let ((this (make-instance 'GDCameraProjection)))
    (GDCameraProjection.jinit_0 this)
    this))

(defun GDCameraProjection.jinit_0 (this)
  this)

    
(defun GDCameraProjection.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDCameraProjection.jstatic_instance)))))

    
(defun GDCameraProjection.jm_install_1 (_projection)
  (declare (ignorable _projection))
  (let ()
    (block jreturn
        (setf (GDCameraProjection.jstatic_instance) _projection))))

    
(unless (fboundp 'jm_prepareSprite_1) (defgeneric jm_prepareSprite_1 (this p1)))
(defmethod jm_prepareSprite_1 ((this GDCameraProjection) _animation)
  (declare (ignorable this _animation))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_beginOpacity_2) (defgeneric jm_beginOpacity_2 (this p1 p2)))
(defmethod jm_beginOpacity_2 ((this GDCameraProjection) _graphics _fraction)
  (declare (ignorable this _graphics _fraction))
  (let ()
    (block jreturn
        (return-from jreturn 1.0f0))))

    
(unless (fboundp 'jm_endOpacity_2) (defgeneric jm_endOpacity_2 (this p1 p2)))
(defmethod jm_endOpacity_2 ((this GDCameraProjection) _graphics _previous)
  (declare (ignorable this _graphics _previous))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_textBackdrop_2) (defgeneric jm_textBackdrop_2 (this p1 p2)))
(defmethod jm_textBackdrop_2 ((this GDCameraProjection) _layer _resource)
  (declare (ignorable this _layer _resource))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_labelButtons_1) (defgeneric jm_labelButtons_1 (this p1)))
(defmethod jm_labelButtons_1 ((this GDCameraProjection) _buttons)
  (declare (ignorable this _buttons))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_beginLighting_1) (defgeneric jm_beginLighting_1 (this p1)))
(defmethod jm_beginLighting_1 ((this GDCameraProjection) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (return-from jreturn _graphics))))

    
(unless (fboundp 'jm_finishLighting_2) (defgeneric jm_finishLighting_2 (this p1 p2)))
(defmethod jm_finishLighting_2 ((this GDCameraProjection) _screen _scene)
  (declare (ignorable this _screen _scene))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_publishFrame_1) (defgeneric jm_publishFrame_1 (this p1)))
(defmethod jm_publishFrame_1 ((this GDCameraProjection) _scene)
  (declare (ignorable this _scene))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_readFrame_4) (defgeneric jm_readFrame_4 (this p1 p2 p3 p4)))
(defmethod jm_readFrame_4 ((this GDCameraProjection) _graphics _pixels _width _height)
  (declare (ignorable this _graphics _pixels _width _height))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_clipViewport_5) (defgeneric jm_clipViewport_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_clipViewport_5 ((this GDCameraProjection) _graphics _x _y _width _height)
  (declare (ignorable this _graphics _x _y _width _height))
  (let ()
    (block jreturn
        (jm_clipRect_4 _graphics _x _y _width _height)
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_restoreViewport_6) (defgeneric jm_restoreViewport_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_restoreViewport_6 ((this GDCameraProjection) _graphics _saved _x _y _width _height)
  (declare (ignorable this _graphics _saved _x _y _width _height))
  (let ()
    (block jreturn
        (jm_setClip_4 _graphics _x _y _width _height))))

    
(unless (fboundp 'jm_viewport_5) (defgeneric jm_viewport_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_viewport_5 ((this GDCameraProjection) _graphics _x _y _scaleX _scaleY)
  (declare (ignorable this _graphics _x _y _scaleX _scaleY))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_supportsSliderRotation_0) (defgeneric jm_supportsSliderRotation_0 (this)))
(defmethod jm_supportsSliderRotation_0 ((this GDCameraProjection))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_rotateSlider_5) (defgeneric jm_rotateSlider_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_rotateSlider_5 ((this GDCameraProjection) _graphics _zoom _angle _centerX _centerY)
  (declare (ignorable this _graphics _zoom _angle _centerX _centerY))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_supportsWidthScale_0) (defgeneric jm_supportsWidthScale_0 (this)))
(defmethod jm_supportsWidthScale_0 ((this GDCameraProjection))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_scaleWidth_3) (defgeneric jm_scaleWidth_3 (this p1 p2 p3)))
(defmethod jm_scaleWidth_3 ((this GDCameraProjection) _graphics _widthScale _originX)
  (declare (ignorable this _graphics _widthScale _originX))
  (let ()
    (block jreturn
        (return-from jreturn _graphics))))

    
(unless (fboundp 'jm_reflect_4) (defgeneric jm_reflect_4 (this p1 p2 p3 p4)))
(defmethod jm_reflect_4 ((this GDCameraProjection) _graphics _zoom _y _height)
  (declare (ignorable this _graphics _zoom _y _height))
  (let ()
    (block jreturn
        (jm_transform_2 this _graphics _zoom))))

    
(unless (fboundp 'jm_transform_2) (defgeneric jm_transform_2 (this p1 p2)))
(defmethod jm_transform_2 ((this GDCameraProjection) _graphics _zoom)
  (declare (ignorable this _graphics _zoom))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDCameraProjection" "org.allbinary.game.layer")

