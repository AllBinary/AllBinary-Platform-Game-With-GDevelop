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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDObject (JObject)
  ((f_logUtil :initform nil)
   (f_noDecimalTrigTable :initform nil)
   (f_initialVariables :initform nil)
   (f_name :initform nil)
   (f_type :initform nil)
   (f_behaviorArray :initform nil)
   (f_isBehaviorEnabledArray :initform nil)
   (f_hasBehaviorArray :initform nil)
   (f_offsetBehavior :initform nil)
   (f_xP :initform 0)
   (f_yP :initform 0)
   (f_zOrder :initform 0)
   (f_placementDepthBase :initform 0)
   (f_gdLayerName :initform nil)
   (f_sharedFrame :initform nil)
   (f_rotationP :initform 0.0f0)
   (f_rotationZP :initform 0.0f0)
   (f_angleP :initform 0)
   (f_movement_angle :initform 0)
   (f_scaleX :initform 0.0f0)
   (f_scaleY :initform 0.0f0)
   (f_initScaleX :initform 0.0f0)
   (f_initScaleY :initform 0.0f0)
   (f_customScale :initform 0.0f0)
   (f_maskAnchorX :initform 0.0d0)
   (f_maskAnchorY :initform 0.0d0)
   (f_animation :initform 0)
   (f_video :initform nil)
   (f_turrets :initform nil)
   (f_timeScale :initform 0.0f0)
   (f_animationMixingDuration :initform 0.0f0)
   (f_opacity :initform 0.0f0)
   (f_basicColor :initform nil)
   (f_widthAtInitialScale :initform 0)
   (f_heightAtInitialScale :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_halfWidth :initform 0)
   (f_halfHeight :initform 0)
   (f_updateSinceSetAngle :initform nil)
   (f_forceAngle :initform 0)
   (f_remainderX :initform 0.0d0)
   (f_remainderY :initform 0.0d0)
   (f_centeredParts :initform nil)
   (f_animationParts :initform nil)
   (f_orbitSurface :initform nil)
   (f_boxOriginX :initform 0.0d0)
   (f_boxOriginY :initform 0.0d0)
   (f_centerAtOrigin :initform nil)
   (f_offsetX :initform 0.0f0)
   (f_offsetY :initform 0.0f0)))

(defvar GDObject.jcell_NO_SHARED_FRAME :jnone)
(defun GDObject.jstatic_NO_SHARED_FRAME ()
  (when (eq GDObject.jcell_NO_SHARED_FRAME :jnone) (setf GDObject.jcell_NO_SHARED_FRAME (JR.newArray nil 0)))
  GDObject.jcell_NO_SHARED_FRAME)
(defun (setf GDObject.jstatic_NO_SHARED_FRAME) (value) (setf GDObject.jcell_NO_SHARED_FRAME value))

(defvar GDObject.jcell_NO_TURRETS :jnone)
(defun GDObject.jstatic_NO_TURRETS ()
  (when (eq GDObject.jcell_NO_TURRETS :jnone) (setf GDObject.jcell_NO_TURRETS (JR.newArray nil 0)))
  GDObject.jcell_NO_TURRETS)
(defun (setf GDObject.jstatic_NO_TURRETS) (value) (setf GDObject.jcell_NO_TURRETS value))

(defvar GDObject.jcell_NO_PARTS :jnone)
(defun GDObject.jstatic_NO_PARTS ()
  (when (eq GDObject.jcell_NO_PARTS :jnone) (setf GDObject.jcell_NO_PARTS (JR.newArray nil 0)))
  GDObject.jcell_NO_PARTS)
(defun (setf GDObject.jstatic_NO_PARTS) (value) (setf GDObject.jcell_NO_PARTS value))

(defvar GDObject.jcell_NO_ANIMATION_PARTS :jnone)
(defun GDObject.jstatic_NO_ANIMATION_PARTS ()
  (when (eq GDObject.jcell_NO_ANIMATION_PARTS :jnone) (setf GDObject.jcell_NO_ANIMATION_PARTS (JR.newArray nil 0)))
  GDObject.jcell_NO_ANIMATION_PARTS)
(defun (setf GDObject.jstatic_NO_ANIMATION_PARTS) (value) (setf GDObject.jcell_NO_ANIMATION_PARTS value))

    
(unless (fboundp 'jm_configureTurret_7) (defgeneric jm_configureTurret_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_configureTurret_7 ((this GDObject) _name _minimum _maximum _speedMax _acceleration _deceleration _rotate)
  (declare (ignorable this _name _minimum _maximum _speedMax _acceleration _deceleration _rotate))
  (let (_configured)
  (declare (ignorable _configured))
    (block jreturn
        (setf _configured (JR.newArray nil (JR.i32 (+ (length (JR.lexicalField this 'f_turrets)) 1))))
        (JR.arraycopy (JR.lexicalField this 'f_turrets) 0 _configured 0 (length (JR.lexicalField this 'f_turrets)))
        (setf (aref _configured (length (JR.lexicalField this 'f_turrets))) (GDTurret.jnew_7 _name _minimum _maximum _speedMax _acceleration _deceleration _rotate))
        (setf (JR.lexicalField this 'f_turrets) _configured))))

    
(unless (fboundp 'jm_turret_1) (defgeneric jm_turret_1 (this p1)))
(defmethod jm_turret_1 ((this GDObject) _name)
  (declare (ignorable this _name))
  (let (_turret)
  (declare (ignorable _turret))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_turrets)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_turret (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_equals_1 (slot-value _turret 'f_name) _name)
                (progn
                (return-from jreturn _turret))))))))
        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unknown turret " _name))))))

    
(unless (fboundp 'jm_configureClip_5) (defgeneric jm_configureClip_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_configureClip_5 ((this GDObject) _frames _strip _rate _loop _volume)
  (declare (ignorable this _frames _strip _rate _loop _volume))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_video) (GDVideoTimeline.jnew_5 _frames _strip _rate _loop _volume)))))

    
(defun GDObject.jnew_4 (_width _height _name _type)
  (declare (ignorable _width _height _name _type))
  (let ((this (make-instance 'GDObject)))
    (GDObject.jinit_4 this _width _height _name _type)
    this))

(defun GDObject.jinit_4 (this _width _height _name _type)
  (declare (ignorable this _width _height _name _type))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_noDecimalTrigTable) (NoDecimalTrigTable.jm_getInstance_0))
    (setf (slot-value this 'f_initialVariables) (GDInitialVariables.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_behaviorArray) (JR.newArray nil (slot-value (GDBehaviorUtil.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_isBehaviorEnabledArray) (JR.tagArray "Z" (JR.newArray nil 10)))
    (setf (slot-value this 'f_hasBehaviorArray) (JR.tagArray "Z" (JR.newArray nil 10)))
    
    
    
    
    
    (setf (slot-value this 'f_gdLayerName) "")
    (setf (slot-value this 'f_sharedFrame) (GDObject.jstatic_NO_SHARED_FRAME))
    
    
    
    
    (setf (slot-value this 'f_scaleX) 1.0f0)
    (setf (slot-value this 'f_scaleY) 1.0f0)
    (setf (slot-value this 'f_initScaleX) 1.0f0)
    (setf (slot-value this 'f_initScaleY) 1.0f0)
    (setf (slot-value this 'f_customScale) 1.0f0)
    
    
    
    (setf (slot-value this 'f_video) (GDVideoTimeline.jstatic_EMPTY))
    (setf (slot-value this 'f_turrets) (GDObject.jstatic_NO_TURRETS))
    (setf (slot-value this 'f_timeScale) 1.0f0)
    
    (setf (slot-value this 'f_opacity) 255.0f0)
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_forceAngle) 0)
    
    
    (setf (slot-value this 'f_centeredParts) (GDObject.jstatic_NO_PARTS))
    (setf (slot-value this 'f_animationParts) (GDObject.jstatic_NO_ANIMATION_PARTS))
    
    
    
    
    (setf (slot-value this 'f_offsetX) (jm_getInverseScale_0 (GDConfig.jm_getInstance_0)))
    (setf (slot-value this 'f_offsetY) 1.00f0)
  (let (_features _openGLFeatureFactory)
  (declare (ignorable _features _openGLFeatureFactory))
    (block jreturn
        (setf (JR.lexicalField this 'f_name) _name)
        (setf (JR.lexicalField this 'f_type) _type)
        (jm_updateSize_2 this _width _height)
        (setf _features (Features.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D)))
            (progn
            (setf (JR.lexicalField this 'f_offsetBehavior) (BaseOffsetBehavior.jm_getInstance_0)))
            (progn
            (setf (JR.lexicalField this 'f_offsetBehavior) (OffsetBehavior.jm_getInstance_0))))))
  this)

    
(JR.defmethod jm_set_4 ((this GDObject) _unknown _x _y _zOrder)
  (JR.overload (list
    (list (lambda ( _unknown _x _y _zOrder) 
  (let ()
    (block jreturn
        (jm_set_4 this _unknown (JR.i32 _x) (JR.i32 _y) _zOrder)))) (list "S" "D" "D" "I"))
    (list (lambda ( _unknown _x _y _zOrder) 
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_xP) _x)
        (setf (JR.lexicalField this 'f_yP) _y)
        (setf (JR.lexicalField this 'f_remainderX) 0.0d0)
        (setf (JR.lexicalField this 'f_remainderY) 0.0d0)
        (setf (JR.lexicalField this 'f_zOrder) _zOrder)
        (setf (JR.lexicalField this 'f_placementDepthBase) 0)))) (list "S" "I" "I" "I"))) _unknown _x _y _zOrder))

    
    
(unless (fboundp 'jm_updateScale_2) (defgeneric jm_updateScale_2 (this p1 p2)))
(defmethod jm_updateScale_2 ((this GDObject) _scaleX _scaleY)
  (declare (ignorable this _scaleX _scaleY))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_initScaleX) _scaleX)
        (setf (JR.lexicalField this 'f_initScaleY) _scaleY)
        (jm_updateSize_2 this (JR.i32 (* (coerce (JR.lexicalField this 'f_width) 'single-float) _scaleX)) (JR.i32 (* (coerce (JR.lexicalField this 'f_height) 'single-float) _scaleY))))))

    
(unless (fboundp 'jm_updateSize_2) (defgeneric jm_updateSize_2 (this p1 p2)))
(defmethod jm_updateSize_2 ((this GDObject) _width _height)
  (declare (ignorable this _width _height))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_halfWidth) (JR.idiv _width 2))
        (setf (JR.lexicalField this 'f_halfHeight) (JR.idiv _height 2)))))

    
(unless (fboundp 'jm_hasEffect_1) (defgeneric jm_hasEffect_1 (this p1)))
(defmethod jm_hasEffect_1 ((this GDObject) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_usesMultipleDirections_0) (defgeneric jm_usesMultipleDirections_0 (this)))
(defmethod jm_usesMultipleDirections_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_Direction_0) (defgeneric jm_Direction_0 (this)))
(defmethod jm_Direction_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_directionOrAngle_0 this)))))

    
(unless (fboundp 'jm_Animation_0) (defgeneric jm_Animation_0 (this)))
(defmethod jm_Animation_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_animation)))))

    
(unless (fboundp 'jm_directionOrAngle_0) (defgeneric jm_directionOrAngle_0 (this)))
(defmethod jm_directionOrAngle_0 ((this GDObject))
  (declare (ignorable this))
  (let (_angle _normalized)
  (declare (ignorable _angle _normalized))
    (block jreturn
        (setf _angle (JR.i32 (jm_Angle_0 this)))
        (if (jm_usesMultipleDirections_0 this)
            (progn
            (setf _normalized (rem (JR.i32 (+ (rem _angle 360) 360)) 360))
            (return-from jreturn (rem (JR.idiv (JR.i32 (+ _normalized 22)) 45) 8))))
        (return-from jreturn _angle))))

    
(unless (fboundp 'jm_ForceAngle_0) (defgeneric jm_ForceAngle_0 (this)))
(defmethod jm_ForceAngle_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_forceAngle)))))

    
(unless (fboundp 'jm_animationFrameCount_0) (defgeneric jm_animationFrameCount_0 (this)))
(defmethod jm_animationFrameCount_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_setAnimationByIndex_1) (defgeneric jm_setAnimationByIndex_1 (this p1)))
(defmethod jm_setAnimationByIndex_1 ((this GDObject) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_setAnimation_1 this (jm_getAnimationFromIndex_1 this _index))))))

    
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GDObject) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GDObject) _animationName)
  (declare (ignorable this _animationName))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GDObject) _animationName)
  (declare (ignorable this _animationName))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_Width_1) (defgeneric jm_Width_1 (this p1)))
(defmethod jm_Width_1 ((this GDObject) _graphicsCanBeNull)
  (declare (ignorable this _graphicsCanBeNull))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_Height_1) (defgeneric jm_Height_1 (this p1)))
(defmethod jm_Height_1 ((this GDObject) _graphicsCanBeNull)
  (declare (ignorable this _graphicsCanBeNull))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_addX_1) (defgeneric jm_addX_1 (this p1)))
(defmethod jm_addX_1 ((this GDObject) _change)
  (declare (ignorable this _change))
  (let (_delta)
  (declare (ignorable _delta))
    (block jreturn
        (setf (JR.lexicalField this 'f_remainderX) (+ (JR.lexicalField this 'f_remainderX) _change))
        (setf _delta (JR.i32 (JR.round (JR.lexicalField this 'f_remainderX))))
        (setf (JR.lexicalField this 'f_remainderX) (- (JR.lexicalField this 'f_remainderX) (coerce _delta 'double-float)))
        (setf (JR.lexicalField this 'f_xP) (JR.i32 (+ (JR.lexicalField this 'f_xP) _delta))))))

    
(JR.defmethod jm_setX_1 ((this GDObject) _x)
  (JR.overload (list
    (list (lambda ( _x) 
  (let ()
    (block jreturn
        (jm_setX_1 this (JR.i32 _x))))) (list "D"))
    (list (lambda ( _x) 
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_xP) _x)))) (list "I"))) _x))

    
    
(unless (fboundp 'jm_addY_1) (defgeneric jm_addY_1 (this p1)))
(defmethod jm_addY_1 ((this GDObject) _change)
  (declare (ignorable this _change))
  (let (_delta)
  (declare (ignorable _delta))
    (block jreturn
        (setf (JR.lexicalField this 'f_remainderY) (+ (JR.lexicalField this 'f_remainderY) _change))
        (setf _delta (JR.i32 (JR.round (JR.lexicalField this 'f_remainderY))))
        (setf (JR.lexicalField this 'f_remainderY) (- (JR.lexicalField this 'f_remainderY) (coerce _delta 'double-float)))
        (setf (JR.lexicalField this 'f_yP) (JR.i32 (+ (JR.lexicalField this 'f_yP) _delta))))))

    
(JR.defmethod jm_setY_1 ((this GDObject) _y)
  (JR.overload (list
    (list (lambda ( _y) 
  (let ()
    (block jreturn
        (jm_setY_1 this (JR.i32 _y))))) (list "D"))
    (list (lambda ( _y) 
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_yP) _y)))) (list "I"))) _y))

    
    
(unless (fboundp 'jm_X_0) (defgeneric jm_X_0 (this)))
(defmethod jm_X_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_xP)))))

    
(unless (fboundp 'jm_Y_0) (defgeneric jm_Y_0 (this)))
(defmethod jm_Y_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_yP)))))

    
(unless (fboundp 'jm_AngleToObject_1) (defgeneric jm_AngleToObject_1 (this p1)))
(defmethod jm_AngleToObject_1 ((this GDObject) _other)
  (declare (ignorable this _other))
  (let ()
    (block jreturn
        (return-from jreturn (jm_AngleToPosition_2 this (jm_CenterX_0 _other) (jm_CenterY_0 _other))))))

    
(unless (fboundp 'jm_AngleToPosition_2) (defgeneric jm_AngleToPosition_2 (this p1 p2)))
(defmethod jm_AngleToPosition_2 ((this GDObject) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (JR.round (JR.toDegrees (atan (JR.i32 (- _y (jm_CenterY_0 this))) (JR.i32 (- _x (jm_CenterX_0 this)))))))))))

    
(unless (fboundp 'jm_BoundingBoxLeft_0) (defgeneric jm_BoundingBoxLeft_0 (this)))
(defmethod jm_BoundingBoxLeft_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_X_0 this)))))

    
(unless (fboundp 'jm_BoundingBoxBottom_0) (defgeneric jm_BoundingBoxBottom_0 (this)))
(defmethod jm_BoundingBoxBottom_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_Y2_0 this)))))

    
(unless (fboundp 'jm_BoundingBoxTop_0) (defgeneric jm_BoundingBoxTop_0 (this)))
(defmethod jm_BoundingBoxTop_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_Y_0 this)))))

    
(unless (fboundp 'jm_XFromAngleAndDistance_2) (defgeneric jm_XFromAngleAndDistance_2 (this p1 p2)))
(defmethod jm_XFromAngleAndDistance_2 ((this GDObject) _degrees _distance)
  (declare (ignorable this _degrees _distance))
  (let ()
    (block jreturn
        (return-from jreturn (+ (coerce (jm_CenterX_0 this) 'double-float) (* _distance (cos (JR.toRadians _degrees))))))))

    
(unless (fboundp 'jm_YFromAngleAndDistance_2) (defgeneric jm_YFromAngleAndDistance_2 (this p1 p2)))
(defmethod jm_YFromAngleAndDistance_2 ((this GDObject) _degrees _distance)
  (declare (ignorable this _degrees _distance))
  (let ()
    (block jreturn
        (return-from jreturn (+ (coerce (jm_CenterY_0 this) 'double-float) (* _distance (sin (JR.toRadians _degrees))))))))

    
(unless (fboundp 'jm_BoundingBoxCenterX_0) (defgeneric jm_BoundingBoxCenterX_0 (this)))
(defmethod jm_BoundingBoxCenterX_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CenterX_0 this)))))

    
(unless (fboundp 'jm_BoundingBoxCenterY_0) (defgeneric jm_BoundingBoxCenterY_0 (this)))
(defmethod jm_BoundingBoxCenterY_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CenterY_0 this)))))

    
(unless (fboundp 'jm_BoundingBoxRight_0) (defgeneric jm_BoundingBoxRight_0 (this)))
(defmethod jm_BoundingBoxRight_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_X2_0 this)))))

    
(unless (fboundp 'jm_ScaleX_0) (defgeneric jm_ScaleX_0 (this)))
(defmethod jm_ScaleX_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_scaleX)))))

    
(unless (fboundp 'jm_ScaleY_0) (defgeneric jm_ScaleY_0 (this)))
(defmethod jm_ScaleY_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_scaleY)))))

    
(unless (fboundp 'jm_collisionParts_0) (defgeneric jm_collisionParts_0 (this)))
(defmethod jm_collisionParts_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (if (and (>= (JR.lexicalField this 'f_animation) 0) (< (JR.lexicalField this 'f_animation) (length (JR.lexicalField this 'f_animationParts)))) (aref (JR.lexicalField this 'f_animationParts) (JR.lexicalField this 'f_animation)) (JR.lexicalField this 'f_centeredParts))))))

    
(unless (fboundp 'jm_intersectsCenteredParts_1) (defgeneric jm_intersectsCenteredParts_1 (this p1)))
(defmethod jm_intersectsCenteredParts_1 ((this GDObject) _box)
  (declare (ignorable this _box))
  (let (_cx _cy _halfWidth _halfHeight _separated _next _nx _ny _radius _min _max _distance _point _edge _vertices)
  (declare (ignorable _cx _cy _halfWidth _halfHeight _separated _next _nx _ny _radius _min _max _distance _point _edge _vertices))
    (block jreturn
        (if (or (= (JR.lexicalField this 'f_scaleX) 0.0f0) (= (JR.lexicalField this 'f_scaleY) 0.0f0))
            (progn
            (return-from jreturn nil)))
        (setf _cx (/ (JR.i32 (- (JR.i32 (- (JR.i32 (+ (jm_X_0 _box) (* (slot-value _box 'f_width) 0.5d0))) (JR.i32 (* (slot-value _box 'f_boxOriginX) (abs (slot-value _box 'f_scaleX)))))) (jm_X_0 this))) (JR.lexicalField this 'f_scaleX)))
        (setf _cy (/ (JR.i32 (- (JR.i32 (- (JR.i32 (+ (jm_Y_0 _box) (* (slot-value _box 'f_height) 0.5d0))) (JR.i32 (* (slot-value _box 'f_boxOriginY) (abs (slot-value _box 'f_scaleY)))))) (jm_Y_0 this))) (JR.lexicalField this 'f_scaleY)))
        (setf _halfWidth (coerce (abs (/ (* (slot-value _box 'f_width) 0.5d0) (JR.lexicalField this 'f_scaleX))) 'double-float))
        (setf _halfHeight (coerce (abs (/ (* (slot-value _box 'f_height) 0.5d0) (JR.lexicalField this 'f_scaleY))) 'double-float))
        (let* ((jitems (jm_collisionParts_0 this)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_vertices (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _separated nil)
            (progn
                (setf _edge (JR.i32 (- 4)))
                (block jbreak (loop while (< _edge (length _vertices)) do
                    (block jcontinue
                (setf _next (if (= (JR.i32 (+ _edge 2)) (length _vertices)) 0 (JR.i32 (+ _edge 2))))
                (setf _nx (if (< _edge 0) (if (= _edge (JR.i32 (- 4))) 1 0) (- (aref _vertices (JR.i32 (+ _next 1))) (aref _vertices (JR.i32 (+ _edge 1))))))
                (setf _ny (if (< _edge 0) (if (= _edge (JR.i32 (- 2))) 1 0) (- (aref _vertices _edge) (aref _vertices _next))))
                (if (and (= _nx 0.0d0) (= _ny 0.0d0))
                    (progn
                    (return-from jcontinue)))
                (setf _radius (+ (* _halfWidth (coerce (abs _nx) 'double-float)) (* _halfHeight (coerce (abs _ny) 'double-float))))
                (setf _min (Double.jstatic_POSITIVE_INFINITY))
                (setf _max (Double.jstatic_NEGATIVE_INFINITY))
                (progn
                    (setf _point 0)
                    (block jbreak (loop while (< _point (length _vertices)) do
                        (block jcontinue
                    (setf _distance (+ (* (- (aref _vertices _point) _cx) _nx) (* (- (aref _vertices (JR.i32 (+ _point 1))) _cy) _ny)))
                    (setf _min (coerce (min _min _distance) 'double-float))
                    (setf _max (coerce (max _max _distance) 'double-float)))
                        (setf _point (JR.i32 (+ _point 2))))))
                (if (or (> _min _radius) (< _max (- _radius)))
                    (progn
                    (setf _separated t)
                    (return-from jbreak))))
                    (setf _edge (JR.i32 (+ _edge 2))))))
            (if (not _separated)
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_rotateAboutOrigin_2) (defgeneric jm_rotateAboutOrigin_2 (this p1 p2)))
(defmethod jm_rotateAboutOrigin_2 ((this GDObject) _originX _originY)
  (declare (ignorable this _originX _originY))
  (let (_radians _cosine _sine _x _y)
  (declare (ignorable _radians _cosine _sine _x _y))
    (block jreturn
        (setf (JR.lexicalField this 'f_centerAtOrigin) t)
        (setf _radians (JR.toRadians (jm_Angle_0 this)))
        (setf _cosine (cos _radians))
        (setf _sine (sin _radians))
        (setf _x (- (* (coerce (JR.lexicalField this 'f_width) 'double-float) 0.5d0) _originX))
        (setf _y (- (* (coerce (JR.lexicalField this 'f_height) 'double-float) 0.5d0) _originY))
        (setf (JR.lexicalField this 'f_boxOriginX) (- (* (coerce (JR.lexicalField this 'f_width) 'double-float) 0.5d0) (- (* _x _cosine) (* _y _sine))))
        (setf (JR.lexicalField this 'f_boxOriginY) (- (* (coerce (JR.lexicalField this 'f_height) 'double-float) 0.5d0) (+ (* _x _sine) (* _y _cosine)))))))

    
(unless (fboundp 'jm_CenterX_0) (defgeneric jm_CenterX_0 (this)))
(defmethod jm_CenterX_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (if (JR.lexicalField this 'f_centerAtOrigin) (jm_X_0 this) (JR.i32 (- (JR.i32 (+ (jm_X_0 this) (JR.idiv (JR.lexicalField this 'f_width) 2))) (JR.i32 (* (coerce (JR.lexicalField this 'f_width) 'double-float) (JR.lexicalField this 'f_maskAnchorX))))))))))

    
(unless (fboundp 'jm_CenterY_0) (defgeneric jm_CenterY_0 (this)))
(defmethod jm_CenterY_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (if (JR.lexicalField this 'f_centerAtOrigin) (jm_Y_0 this) (JR.i32 (- (JR.i32 (+ (jm_Y_0 this) (JR.idiv (JR.lexicalField this 'f_height) 2))) (JR.i32 (* (coerce (JR.lexicalField this 'f_height) 'double-float) (JR.lexicalField this 'f_maskAnchorY))))))))))

    
(unless (fboundp 'jm_X2_0) (defgeneric jm_X2_0 (this)))
(defmethod jm_X2_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (JR.lexicalField this 'f_xP) (JR.lexicalField this 'f_width)))))))

    
(unless (fboundp 'jm_Y2_0) (defgeneric jm_Y2_0 (this)))
(defmethod jm_Y2_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (JR.lexicalField this 'f_yP) (JR.lexicalField this 'f_height)))))))

    
(unless (fboundp 'jm_PointX_1) (defgeneric jm_PointX_1 (this p1)))
(defmethod jm_PointX_1 ((this GDObject) _point)
  (declare (ignorable this _point))
  (let (_adjustedAngle _x)
  (declare (ignorable _adjustedAngle _x))
    (block jreturn
        (setf _adjustedAngle (JR.i32 (JR.lexicalField this 'f_angleP)))
        (block jbreak (loop while (> _adjustedAngle 359) do
                (block jcontinue
            (setf _adjustedAngle (JR.i32 (- _adjustedAngle 360))))))
        (block jbreak (loop while (< _adjustedAngle 0) do
                (block jcontinue
            (setf _adjustedAngle (JR.i32 (+ _adjustedAngle 360))))))
        (setf _x (JR.idiv (JR.i32 (JR.i64 (* (jm_cos_1 (JR.lexicalField this 'f_noDecimalTrigTable) _adjustedAngle) (JR.i64 (JR.i32 (- (JR.i32 (- (jm_getX_0 _point) (JR.lexicalField this 'f_halfWidth))) (JR.idiv (JR.lexicalField this 'f_halfWidth) 2))))))) (slot-value (JR.lexicalField this 'f_noDecimalTrigTable) 'f_SCALE)))
        (return-from jreturn (JR.i32 (+ (+ (coerce (JR.lexicalField this 'f_xP) 'single-float) (* (coerce _x 'single-float) (JR.lexicalField this 'f_offsetX))) (jm_PointX_1 (JR.lexicalField this 'f_offsetBehavior) (JR.lexicalField this 'f_halfWidth))))))))

    
(unless (fboundp 'jm_PointY_1) (defgeneric jm_PointY_1 (this p1)))
(defmethod jm_PointY_1 ((this GDObject) _point)
  (declare (ignorable this _point))
  (let (_adjustedAngle _y)
  (declare (ignorable _adjustedAngle _y))
    (block jreturn
        (setf _adjustedAngle (JR.i32 (JR.lexicalField this 'f_angleP)))
        (block jbreak (loop while (> _adjustedAngle 359) do
                (block jcontinue
            (setf _adjustedAngle (JR.i32 (- _adjustedAngle 360))))))
        (block jbreak (loop while (< _adjustedAngle 0) do
                (block jcontinue
            (setf _adjustedAngle (JR.i32 (+ _adjustedAngle 360))))))
        (if (> (jm_getX_0 _point) (JR.lexicalField this 'f_halfWidth))
            (progn
            (setf _y (JR.idiv (JR.i32 (JR.i64 (* (jm_sin_1 (JR.lexicalField this 'f_noDecimalTrigTable) _adjustedAngle) (JR.i64 (JR.i32 (- (jm_getY_0 _point) (JR.idiv (JR.lexicalField this 'f_halfHeight) 2))))))) (slot-value (JR.lexicalField this 'f_noDecimalTrigTable) 'f_SCALE)))
            (return-from jreturn (JR.i32 (+ (+ (coerce (JR.lexicalField this 'f_yP) 'single-float) (* (coerce _y 'single-float) (JR.lexicalField this 'f_offsetY))) (jm_PointY_1 (JR.lexicalField this 'f_offsetBehavior) (JR.lexicalField this 'f_halfHeight))))))
            (progn
            (setf _y (JR.idiv (JR.i32 (JR.i64 (* (jm_sin_1 (JR.lexicalField this 'f_noDecimalTrigTable) _adjustedAngle) (JR.i64 (JR.i32 (- (JR.i32 (- (jm_getY_0 _point) (JR.idiv (JR.lexicalField this 'f_halfHeight) 2))))))))) (slot-value (JR.lexicalField this 'f_noDecimalTrigTable) 'f_SCALE)))
            (return-from jreturn (JR.i32 (+ (+ (coerce (JR.lexicalField this 'f_yP) 'single-float) (* (coerce _y 'single-float) (JR.lexicalField this 'f_offsetY))) (jm_PointY_1 (JR.lexicalField this 'f_offsetBehavior) (JR.lexicalField this 'f_halfHeight))))))))))

    
(unless (fboundp 'jm_setAngle_1) (defgeneric jm_setAngle_1 (this p1)))
(defmethod jm_setAngle_1 ((this GDObject) _angle)
  (declare (ignorable this _angle))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_angleP) _angle))))

    
(unless (fboundp 'jm_setAngle_2) (defgeneric jm_setAngle_2 (this p1 p2)))
(defmethod jm_setAngle_2 ((this GDObject) _angle _gameLayer)
  (declare (ignorable this _angle _gameLayer))
  (let (_adjustedAngle _change)
  (declare (ignorable _adjustedAngle _change))
    (block jreturn
        (setf (JR.lexicalField this 'f_updateSinceSetAngle) nil)
        (setf _adjustedAngle _angle)
        (block jbreak (loop while (> (JR.i32 _adjustedAngle) 359) do
                (block jcontinue
            (setf _adjustedAngle (JR.i16 (JR.i32 (- _adjustedAngle 360)))))))
        (block jbreak (loop while (< (JR.i32 _adjustedAngle) 0) do
                (block jcontinue
            (setf _adjustedAngle (JR.i16 (JR.i32 (+ _adjustedAngle 360)))))))
        (setf _change (JR.i16 (JR.i32 (- _adjustedAngle (JR.lexicalField this 'f_angleP)))))
        (setf (JR.lexicalField this 'f_angleP) _adjustedAngle)
        (jm_setRotation_1 _gameLayer _change))))

    
(unless (fboundp 'jm_Angle_1) (defgeneric jm_Angle_1 (this p1)))
(defmethod jm_Angle_1 ((this GDObject) _gameLayer)
  (declare (ignorable this _gameLayer))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_angleP)))))

    
(unless (fboundp 'jm_Angle_0) (defgeneric jm_Angle_0 (this)))
(defmethod jm_Angle_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_angleP)))))

    
(JR.defmethod jm_Variable_1 ((this GDObject) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "F"))) _value))

    
    
(JR.defmethod jm_VariableChildCount_1 ((this GDObject) _array)
  (JR.overload (list
    (list (lambda ( _array) 
  (let ()
    (block jreturn
        (return-from jreturn (length _array))))) (list "[I"))
    (list (lambda ( _array) 
  (let ()
    (block jreturn
        (return-from jreturn (length _array))))) (list "[L"))) _array))

    
    
(unless (fboundp 'jm_ObjectName_0) (defgeneric jm_ObjectName_0 (this)))
(defmethod jm_ObjectName_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDObject))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getBehavior_1) (defgeneric jm_getBehavior_1 (this p1)))
(defmethod jm_getBehavior_1 ((this GDObject) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (aref (JR.lexicalField this 'f_behaviorArray) _index)))))

    
(unless (fboundp 'jm_toShortString_0) (defgeneric jm_toShortString_0 (this)))
(defmethod jm_toShortString_0 ((this GDObject))
  (declare (ignorable this))
  (let (_commonSeps _gdObjectStrings _positionStrings _commonLabels _stringBuilder)
  (declare (ignorable _commonSeps _gdObjectStrings _positionStrings _commonLabels _stringBuilder))
    (block jreturn
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (setf _gdObjectStrings (GDObjectStrings.jm_getInstance_0))
        (setf _positionStrings (PositionStrings.jm_getInstance_0))
        (setf _commonLabels (CommonLabels.jm_getInstance_0))
        (setf _stringBuilder (StringMaker.jnew_0))
        (return-from jreturn (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value _gdObjectStrings 'f_GDOBJECT)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)) (JR.lexicalField this 'f_name)) (slot-value _commonSeps 'f_SPACE)) (slot-value _positionStrings 'f_X_LABEL)) (JR.lexicalField this 'f_xP)) (slot-value _positionStrings 'f_Y_LABEL)) (JR.lexicalField this 'f_yP)) (slot-value _commonLabels 'f_WIDTH_LABEL)) (JR.lexicalField this 'f_width)) (slot-value _commonLabels 'f_HEIGHT_LABEL)) (JR.lexicalField this 'f_height)))))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this GDObject))
  (declare (ignorable this))
  (let (_commonSeps _graphicsStrings _positionStrings _commonLabels _gdObjectStrings _stringBuilder)
  (declare (ignorable _commonSeps _graphicsStrings _positionStrings _commonLabels _gdObjectStrings _stringBuilder))
    (block jreturn
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (setf _graphicsStrings (GraphicsStrings.jm_getInstance_0))
        (setf _positionStrings (PositionStrings.jm_getInstance_0))
        (setf _commonLabels (CommonLabels.jm_getInstance_0))
        (setf _gdObjectStrings (GDObjectStrings.jm_getInstance_0))
        (setf _stringBuilder (StringMaker.jnew_0))
        (return-from jreturn (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value _gdObjectStrings 'f_GDOBJECT)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)) (JR.lexicalField this 'f_name)) (jm_hashCode_0 this)) (slot-value _commonSeps 'f_SPACE)) (slot-value _positionStrings 'f_X_LABEL)) (JR.lexicalField this 'f_xP)) (slot-value _positionStrings 'f_Y_LABEL)) (JR.lexicalField this 'f_yP)) (slot-value _commonSeps 'f_SPACE)) (slot-value _positionStrings 'f_Z_LABEL)) (JR.lexicalField this 'f_zOrder)) (slot-value _commonSeps 'f_SPACE)) (slot-value _commonLabels 'f_WIDTH_LABEL)) (JR.lexicalField this 'f_width)) (slot-value _commonSeps 'f_SPACE)) (slot-value _commonLabels 'f_HEIGHT_LABEL)) (JR.lexicalField this 'f_height)) (slot-value _commonSeps 'f_SPACE)) (slot-value _commonLabels 'f_WIDTH_LABEL)) (JR.lexicalField this 'f_halfWidth)) (slot-value _commonSeps 'f_SPACE)) (slot-value _commonLabels 'f_HEIGHT_LABEL)) (JR.lexicalField this 'f_halfHeight)) (slot-value _commonSeps 'f_SPACE)) (slot-value _graphicsStrings 'f_ANIMATION)) (JR.lexicalField this 'f_animation)) (slot-value _commonSeps 'f_SPACE)) (slot-value _graphicsStrings 'f_ANGLE)) (slot-value _commonSeps 'f_COLON)) (JR.i32 (JR.lexicalField this 'f_angleP))) (slot-value _commonSeps 'f_SPACE)) (slot-value _graphicsStrings 'f_MOVEMENT_ANGLE)) (slot-value _commonSeps 'f_COLON)) (JR.lexicalField this 'f_movement_angle)) (slot-value _commonSeps 'f_SPACE)) (slot-value _graphicsStrings 'f_ROTATION)) (slot-value _commonSeps 'f_COLON)) (JR.lexicalField this 'f_rotationP)) (slot-value _commonSeps 'f_SPACE)) (slot-value _graphicsStrings 'f_OPACITY)) (slot-value _commonSeps 'f_COLON)) (JR.lexicalField this 'f_opacity)))))))


(JR.classPackage "GDObject" "org.allbinary.game.layout")

